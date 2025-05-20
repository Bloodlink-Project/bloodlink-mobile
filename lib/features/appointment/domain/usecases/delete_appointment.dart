import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/usecase.dart';
import '../repositories/appointment_repository.dart';

class DeleteAppointment implements UseCase<Unit, DeleteAppointmentParams> {
  final AppointmentRepository repository;

  const DeleteAppointment(this.repository);

  @override
  Future<Either<Failure, Unit>> call(DeleteAppointmentParams params) async {
    return await repository.deleteAppointment(params.id);
  }
}

class DeleteAppointmentParams {
  final String id;

  const DeleteAppointmentParams(this.id);
}
