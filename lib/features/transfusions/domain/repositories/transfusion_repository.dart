import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../entities/transfusion.dart';

abstract class TransfusionRepository {
  Future<Either<Failure, List<Transfusion>>> getAll(String donorId);
  Future<Either<Failure, Transfusion>> getById(String id);
}
