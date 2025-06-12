import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../entities/appointment.dart';

abstract class AppointmentRepository {
  Future<Either<Failure, List<Appointment>>> getAppointments(String donorId);
  Future<Either<Failure, Appointment>> getAppointmentById(String id);
  Future<Either<Failure, Unit>> createAppointment(Appointment appointment);
  Future<Either<Failure, Unit>> updateAppointment(Appointment appointment);
  Future<Either<Failure, Unit>> deleteAppointment(String id);
}
