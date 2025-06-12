import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/usecase.dart';
import '../entities/transfusion.dart';
import '../repositories/transfusion_repository.dart';

class GetTransfusions
    implements UseCase<List<Transfusion>, GetAllTransfusionParams> {
  final TransfusionRepository repository;

  const GetTransfusions(this.repository);

  @override
  Future<Either<Failure, List<Transfusion>>> call(
      GetAllTransfusionParams params) async {
    return await repository.getAll(params.donorId);
  }
}

class GetAllTransfusionParams {
  final String donorId;

  const GetAllTransfusionParams(this.donorId);
}
