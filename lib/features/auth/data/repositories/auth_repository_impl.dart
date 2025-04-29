import 'package:dartz/dartz.dart';

import '../../../../core/error/exception.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/network/http.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/local/auth_local_datasource.dart';
import '../datasources/remote/auth_remote_datasource.dart';
import '../models/login_model.dart';
import '../models/register_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;
  final NetworkInfo networkInfo;
  final HttpClient client;

  AuthRepositoryImpl({
    required this.client,
    required this.remoteDataSource,
    required this.localDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, User>> login({
    required String email,
    required String password,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        final response = await remoteDataSource
            .login(LoginModel(email: email, password: password));

        client.authToken = response.accessToken;

        await localDataSource.cacheUser(response.user);
        await localDataSource.cacheToken(response.accessToken);

        return Right(response.user.toEntity());
      } on ServerException {
        return const Left(ServerFailure('Unable to login'));
      }
    } else {
      return const Left(NetworkFailure());
    }
  }

  @override
  Future<Either<Failure, Unit>> logout() async {
    try {
      await localDataSource.clear();
      client.authToken = '';
      return const Right(unit);
    } on CacheException {
      return const Left(CacheFailure('Unable to logout'));
    }
  }

  @override
  Future<Either<Failure, User>> getCurrentUser() async {
    try {
      final user = await localDataSource.getUser();
      client.authToken = await localDataSource.getToken();

      return Right(user.toEntity());
    } on CacheException {
      return Left(AuthFailure.tokenExpired());
    }
  }

  @override
  Future<Either<Failure, User>> register({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        final user = await remoteDataSource.register(
          RegisterModel(
              firstName: firstName,
              lastName: lastName,
              email: email,
              password: password),
        );

        return Right(user.toEntity());
      } on ServerException {
        return const Left(ServerFailure('Unable to register'));
      }
    } else {
      return const Left(NetworkFailure());
    }
  }
}
