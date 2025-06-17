import 'package:dartz/dartz.dart';

import '../../../../core/error/exception.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/network/http.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/collection_center.dart';
import '../../domain/repositories/collection_center_repository.dart';
import '../datasources/local/collection_center_local_datasource.dart';
import '../datasources/remote/collection_center_remote_datasource.dart';

class CollectionCenterRepositoryImpl implements CollectionCenterRepository {
  final CollectionCenterRemoteDatasource remoteDataSource;
  final CollectionCenterLocalDatasource localDataSource;
  final NetworkInfo networkInfo;
  final HttpClient client;

  CollectionCenterRepositoryImpl({
    required this.client,
    required this.networkInfo,
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, List<CollectionCenter>>> getAll() async {
    try {
      final collectionCenterModels = await remoteDataSource.getAll();
      final collectionCenters = collectionCenterModels
          .map<CollectionCenter>((model) => model.toEntity())
          .toList();

      return Right(collectionCenters);
    } on ServerException {
      return Left(ServerFailure('Server failure'));
    }
  }

  @override
  Future<Either<Failure, CollectionCenter>> getById(String id) async {
    try {
      final collectionCenter = await remoteDataSource.getById(id);
      return Right(collectionCenter.toEntity());
    } on ServerException {
      return Left(ServerFailure('Server failure'));
    }
  }
}
