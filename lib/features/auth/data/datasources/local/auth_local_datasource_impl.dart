import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../core/error/exception.dart';
import '../../models/user_model.dart';
import 'auth_local_datasource.dart';

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final authCacheKey = 'AUTH';

  final SharedPreferences _sharedPreferences;

  AuthLocalDataSourceImpl({required SharedPreferences sharedPreferences})
      : _sharedPreferences = sharedPreferences;

  @override
  Future<void> cacheUser(UserModel user) {
    return _sharedPreferences.setString(
      '$authCacheKey/user',
      jsonEncode(user.toJson()),
    );
  }

  @override
  Future<void> cacheToken(String token) {
    return _sharedPreferences.setString(
      '$authCacheKey/token',
      token,
    );
  }

  @override
  Future<void> clear() {
    _sharedPreferences.remove('$authCacheKey/token');
    _sharedPreferences.remove('$authCacheKey/user');
    return Future.value();
  }

  @override
  Future<UserModel> getUser() {
    final userJson = _sharedPreferences.getString('$authCacheKey/user');
    if (userJson != null) {
      return Future.value(UserModel.fromJson(jsonDecode(userJson)));
    } else {
      throw const CacheException(message: 'User not found in cache');
    }
  }

  @override
  Future<String> getToken() {
    final token = _sharedPreferences.getString('$authCacheKey/token');
    if (token != null) {
      return Future.value(token);
    } else {
      throw const CacheException(message: 'Token not found in cache');
    }
  }
}
