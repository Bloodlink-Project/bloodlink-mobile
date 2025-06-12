import 'package:dartz/dartz.dart';

import '../../../../core/error/exception.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/network/http.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/transfusion.dart';
import '../../domain/repositories/transfusion_repository.dart';
import '../datasources/local/transfusion_local_datasource.dart';
import '../datasources/remote/transfusion_remote_datasource.dart';

class TransfusionRepositoryImpl implements TransfusionRepository {
  final TransfusionRemoteDatasource remoteDataSource;
  final TransfusionLocalDatasource localDataSource;
  final NetworkInfo networkInfo;
  final HttpClient client;

  TransfusionRepositoryImpl({
    required this.client,
    required this.networkInfo,
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, List<Transfusion>>> getAll(String donorId) async {
    try {
      final transfusionModels = await remoteDataSource.getAll(donorId);
      final transfusions = transfusionModels
          .map<Transfusion>((model) => model.toEntity())
          .toList();

      return Right(transfusions);
    } on ServerException {
      return Left(ServerFailure('Server failure'));
    }
  }

  @override
  Future<Either<Failure, Transfusion>> getById(String id) async {
    try {
      final transfusion = await remoteDataSource.getById(id);
      return Right(transfusion.toEntity());
    } on ServerException {
      return Left(ServerFailure('Server failure'));
    }
  }
}
