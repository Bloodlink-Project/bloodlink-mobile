import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../entities/collection_center.dart';

abstract class CollectionCenterRepository {
  Future<Either<Failure, List<CollectionCenter>>> getAll();
  Future<Either<Failure, CollectionCenter>> getById(String id);
}
