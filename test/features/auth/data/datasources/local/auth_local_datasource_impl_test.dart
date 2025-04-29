import 'dart:convert';

import 'package:bloodlink/core/error/exception.dart';
import 'package:bloodlink/features/auth/data/datasources/local/auth_local_datasource.dart';
import 'package:bloodlink/features/auth/data/datasources/local/auth_local_datasource_impl.dart';
import 'package:bloodlink/features/auth/data/models/user_model.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../utils/fixture_reader.dart';
import 'auth_local_datasource_impl_test.mocks.dart';

@GenerateMocks([SharedPreferences])
void main() {
  late MockSharedPreferences mockSharedPreferences;
  const authCacheKey = 'AUTH';

  group('AuthLocalDataSource', () {
    late AuthLocalDataSource authLocalDataSource;

    setUp(() {
      mockSharedPreferences = MockSharedPreferences();
      authLocalDataSource = AuthLocalDataSourceImpl(
        sharedPreferences: mockSharedPreferences,
      );
    });

    final userJson = fixture('auth/user.json');
    final user = UserModel.fromJson(jsonDecode(userJson));

    group('getUser', () {
      test('should return user from SharedPreferences', () async {
        when(mockSharedPreferences.getString(any)).thenReturn(userJson);

        final result = await authLocalDataSource.getUser();

        expect(result, user);
      });

      test('should throw CacheException when user not found in cache',
          () async {
        when(mockSharedPreferences.getString(any)).thenReturn(null);

        final call = authLocalDataSource.getUser;

        expect(() => call(), throwsA(isA<CacheException>()));
      });
    });

    group('cacheUser', () {
      test('should call SharedPreferences to cache the data', () async {
        when(mockSharedPreferences.setString(any, any))
            .thenAnswer((_) async => true);

        await authLocalDataSource.cacheUser(user);

        verify(mockSharedPreferences.setString(
          '$authCacheKey/user',
          jsonEncode(user.toJson()),
        ));
      });
    });

    group('clear', () {
      test('should call SharedPreferences to clear the cache', () async {
        when(mockSharedPreferences.remove(any)).thenAnswer((_) async => true);

        await authLocalDataSource.clear();

        verify(mockSharedPreferences.remove('$authCacheKey/token'));
      });
    });
  });
}
