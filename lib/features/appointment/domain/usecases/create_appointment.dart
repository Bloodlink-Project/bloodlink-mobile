import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/usecase.dart';
import '../entities/appointment.dart';
import '../repositories/appointment_repository.dart';

class CreateAppointment
    implements UseCase<Appointment, CreateAppointmentParams> {
  final AppointmentRepository repository;

  const CreateAppointment(this.repository);

  @override
  Future<Either<Failure, Appointment>> call(
      CreateAppointmentParams params) async {
    final result = await repository.createAppointment(params.appointment);
    return result.fold(
      (failure) => Left(failure),
      (_) => Right(params.appointment),
    );
  }
}

class CreateAppointmentParams {
  final Appointment appointment;

  const CreateAppointmentParams(this.appointment);
}
