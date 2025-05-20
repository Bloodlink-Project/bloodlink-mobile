import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/usecase.dart';
import '../entities/appointment.dart';
import '../repositories/appointment_repository.dart';

class UpdateAppointment
    implements UseCase<Appointment, UpdateAppointmentParams> {
  final AppointmentRepository repository;

  const UpdateAppointment(this.repository);

  @override
  Future<Either<Failure, Appointment>> call(
      UpdateAppointmentParams params) async {
    final result = await repository.updateAppointment(params.appointment);
    return result.fold(
      (failure) => Left(failure),
      (_) => Right(params.appointment),
    );
  }
}

class UpdateAppointmentParams {
  final Appointment appointment;

  const UpdateAppointmentParams(this.appointment);
}
