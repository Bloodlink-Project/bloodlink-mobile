import 'dart:convert';

import 'package:bloodlink/core/error/exception.dart';
import 'package:bloodlink/core/network/http.dart';
import 'package:bloodlink/features/auth/data/datasources/remote/auth_remote_datasource_impl.dart';
import 'package:bloodlink/features/auth/data/models/login_model.dart';
import 'package:bloodlink/features/auth/data/models/login_response.dart';
import 'package:bloodlink/features/auth/data/models/register_model.dart';
import 'package:bloodlink/features/auth/data/models/user_model.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import '../../../../../utils/fixture_reader.dart';
import 'auth_remote_datasource_impl_test.mocks.dart';

@GenerateMocks([HttpClient])
void main() {
  late MockHttpClient mockHttpClient;
  late AuthRemoteDataSourceImpl authRemoteDataSource;

  setUp(() {
    mockHttpClient = MockHttpClient();
    authRemoteDataSource = AuthRemoteDataSourceImpl(client: mockHttpClient);
  });

  group('login', () {
    final loginModel = LoginModel(email: 'test@test.com', password: 'password');
    final loginResponse = LoginSuccessResponse.fromJson(
        jsonDecode(fixture('auth/login_response.json')));

    test('should return LoginSuccessResponse when the call is successful',
        () async {
      when(mockHttpClient.post(any, any)).thenAnswer((_) async => HttpResponse(
          statusCode: 200, body: fixture('auth/login_response.json')));

      final result = await authRemoteDataSource.login(loginModel);

      expect(result, loginResponse);
    });

    test('should throw AuthenticationException on invalid credentials',
        () async {
      when(mockHttpClient.post(any, any)).thenAnswer((_) async =>
          HttpResponse(statusCode: 403, body: 'Invalid credentials'));

      expect(() => authRemoteDataSource.login(loginModel),
          throwsA(isA<AuthenticationException>()));
    });
  });

  group('register', () {
    final registerModel = RegisterModel(
      firstName: 'Abebe',
      lastName: 'Kebede',
      email: 'abebe@gmail.com',
      password: 'password',
    );
    final userModel = UserModel.fromJson(jsonDecode(fixture('auth/user.json')));

    test('should return UserModel when the call is successful', () async {
      when(mockHttpClient.post(any, any)).thenAnswer((_) async =>
          HttpResponse(statusCode: 200, body: fixture('auth/user.json')));

      final result = await authRemoteDataSource.register(registerModel);

      expect(result, userModel);
    });

    test('should throw AuthenticationException on email conflict', () async {
      when(mockHttpClient.post(any, any)).thenAnswer((_) async => HttpResponse(
          statusCode: 400, body: '{detail: "Email already in use"}'));

      expect(() => authRemoteDataSource.register(registerModel),
          throwsA(isA<AuthenticationException>()));
    });
  });

  group('getCurrentUser', () {
    final userModel = UserModel.fromJson(jsonDecode(fixture('auth/user.json')));

    test('should return UserModel when the call is successful', () async {
      when(mockHttpClient.get(any)).thenAnswer((_) async =>
          HttpResponse(statusCode: 200, body: fixture('auth/user.json')));

      final result = await authRemoteDataSource.getCurrentUser();

      expect(result, userModel);
    });

    test('should throw AuthenticationException on token expiration', () async {
      when(mockHttpClient.get(any)).thenAnswer(
          (_) async => HttpResponse(statusCode: 401, body: 'Token expired'));

      expect(() => authRemoteDataSource.getCurrentUser(),
          throwsA(isA<AuthenticationException>()));
    });
  });
}
