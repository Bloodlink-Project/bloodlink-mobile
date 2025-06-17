import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/usecase.dart';
import '../entities/collection_center.dart';
import '../repositories/collection_center_repository.dart';

class GetCollectionCenterById
    implements UseCase<CollectionCenter, GetCollectionCenterParams> {
  final CollectionCenterRepository repository;

  const GetCollectionCenterById(this.repository);

  @override
  Future<Either<Failure, CollectionCenter>> call(
      GetCollectionCenterParams params) async {
    return await repository.getById(params.id);
  }
}

class GetCollectionCenterParams {
  final String id;

  const GetCollectionCenterParams(this.id);
}
