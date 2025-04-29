import 'dart:convert';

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
    final response = await client.post(
      '$_baseUrl/login',
      loginModel.toJson(),
    );

    if (response.statusCode == 201) {
      return LoginSuccessResponse.fromJson(jsonDecode(response.body));
    } else if (response.statusCode == 401) {
      throw AuthenticationException.invalidEmailAndPasswordCombination();
    } else {
      throw ServerException(message: response.body);
    }
  }

  @override
  Future<UserModel> register(RegisterModel registerModel) async {
    final response = await client.post(
      '$_baseUrl/register',
      registerModel.toJson(),
    );

    if (response.statusCode == 200) {
      return UserModel.fromJson(jsonDecode(response.body));
    } else if (response.statusCode == 409) {
      throw AuthenticationException.emailAlreadyInUse();
    } else {
      throw ServerException(message: response.body);
    }
  }

  @override
  Future<UserModel> getCurrentUser() async {
    final response = await client.get(
      '$apiBaseUrl/users/me',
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
