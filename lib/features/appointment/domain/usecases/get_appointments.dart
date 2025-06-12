import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/usecase.dart';
import '../entities/appointment.dart';
import '../repositories/appointment_repository.dart';

class GetAppointments
    implements UseCase<List<Appointment>, GetAppointmentsParams> {
  final AppointmentRepository repository;

  const GetAppointments(this.repository);

  @override
  Future<Either<Failure, List<Appointment>>> call(
      GetAppointmentsParams params) async {
    return await repository.getAppointments(params.donorId);
  }
}

class GetAppointmentsParams {
  final String donorId;

  const GetAppointmentsParams({required this.donorId});
}
