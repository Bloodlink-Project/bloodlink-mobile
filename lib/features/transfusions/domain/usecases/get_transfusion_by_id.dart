import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/usecase.dart';
import '../entities/transfusion.dart';
import '../repositories/transfusion_repository.dart';

class GetTransfusionById implements UseCase<Transfusion, GetTransfusionParams> {
  final TransfusionRepository repository;

  const GetTransfusionById(this.repository);

  @override
  Future<Either<Failure, Transfusion>> call(GetTransfusionParams params) async {
    return await repository.getById(params.id);
  }
}

class GetTransfusionParams {
  final String id;

  const GetTransfusionParams(this.id);
}
