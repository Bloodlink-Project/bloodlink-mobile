import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/usecase.dart';
import '../entities/collection_center.dart';
import '../repositories/collection_center_repository.dart';

class GetCollectionCenters
    implements UseCase<List<CollectionCenter>, NoParams> {
  final CollectionCenterRepository repository;

  const GetCollectionCenters(this.repository);

  @override
  Future<Either<Failure, List<CollectionCenter>>> call(NoParams params) async {
    return repository.getAll();
  }
}
