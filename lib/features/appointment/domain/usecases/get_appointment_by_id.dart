import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/usecase.dart';
import '../entities/appointment.dart';
import '../repositories/appointment_repository.dart';

class GetAppointmentById implements UseCase<Appointment, GetAppointmentParams> {
  final AppointmentRepository repository;

  const GetAppointmentById(this.repository);

  @override
  Future<Either<Failure, Appointment>> call(GetAppointmentParams params) async {
    return await repository.getAppointmentById(params.id);
  }
}

class GetAppointmentParams {
  final String id;

  const GetAppointmentParams(this.id);
}
