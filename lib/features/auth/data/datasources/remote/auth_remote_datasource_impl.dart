import 'dart:convert';
import 'dart:developer';

import '../../../../../core/config.dart';
import '../../../../../core/error/exception.dart';
import '../../../../../core/network/http.dart';
import '../../models/login_model.dart';
import '../../models/login_response.dart';
import '../../models/register_model.dart';
import '../../models/user_model.dart';
import 'auth_remote_datasource.dart';

class AuthRemoteDataSourceImpl extends AuthRemoteDataSource {
  final HttpClient client;
  final String _baseUrl;

  AuthRemoteDataSourceImpl({required this.client})
      : _baseUrl = '$apiBaseUrl/auth';

  @override
  Future<LoginSuccessResponse> login(LoginModel loginModel) async {
    log('Attempting to login with email: ${loginModel.email} and password: ******');

    final response = await client.post(
      '$_baseUrl/donor/sign-in',
      loginModel.toJson(),
    );

    log('Login response: ${response.statusCode}');
    if (response.statusCode == 200) {
      log('Login successful: ${jsonDecode(response.body)} LoginSuccessResponse.fromJson(jsonDecode(response.body))');
      return LoginSuccessResponse.fromJson(jsonDecode(response.body));
    } else if (response.statusCode == 403) {
      log('Login failed: ${response.body}');
      throw AuthenticationException.invalidEmailAndPasswordCombination();
    } else {
      throw ServerException(message: response.body);
    }
  }

  @override
  Future<UserModel> register(RegisterModel registerModel) async {
    log('Attempting to register with email: ${registerModel.email} and password: ******');
    final response = await client.post(
      '$_baseUrl/donor/sign-up',
      registerModel.toJson(),
    );

    log('Register response: ${response.statusCode} ${response.body}');
    if (response.statusCode == 200) {
      log('Register successful: ${jsonDecode(response.body)}');
      return UserModel.fromJson(jsonDecode(response.body));
    } else if (response.statusCode == 400) {
      throw AuthenticationException.emailAlreadyInUse();
    } else {
      throw ServerException(message: response.body);
    }
  }

  @override
  Future<UserModel> getCurrentUser() async {
    final response = await client.get(
      '$apiBaseUrl/me',
    );

    if (response.statusCode == 200) {
      return UserModel.fromJson(jsonDecode(response.body));
    } else if (response.statusCode == 401) {
      throw AuthenticationException.tokenExpired();
    } else {
      throw ServerException(message: response.body);
    }
  }
}
