import 'package:dartz/dartz.dart';

import '../../../../core/error/exception.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/network/http.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/appointment.dart';
import '../../domain/repositories/appointment_repository.dart';
import '../datasources/local/appointment_local_datasource.dart';
import '../datasources/remote/appointment_remote_datasource.dart';
import '../models/appointment_model.dart';

class AppointmentRepositoryImpl implements AppointmentRepository {
  final AppointmentRemoteDatasource remoteDataSource;
  final AppointmentLocalDatasource localDataSource;
  final NetworkInfo networkInfo;
  final HttpClient client;

  AppointmentRepositoryImpl({
    required this.client,
    required this.networkInfo,
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, List<Appointment>>> getAppointments(
      String donorId) async {
    try {
      final appointmentModels = await remoteDataSource.getAppointments(donorId);
      final appointments = appointmentModels
          .map<Appointment>((model) => model.toEntity())
          .toList();

      return Right(appointments);
    } on ServerException {
      return Left(ServerFailure('Server failure'));
    }
  }

  @override
  Future<Either<Failure, Appointment>> getAppointmentById(String id) async {
    try {
      final appointment = await remoteDataSource.getAppointmentById(id);
      return Right(appointment.toEntity());
    } on ServerException {
      return Left(ServerFailure('Server failure'));
    }
  }

  @override
  Future<Either<Failure, Unit>> updateAppointment(
      Appointment appointment) async {
    try {
      await remoteDataSource
          .updateAppointment(AppointmentModel.fromEntity(appointment));
      return const Right(unit);
    } on ServerException {
      return Left(ServerFailure('Server failure'));
    }
  }

  @override
  Future<Either<Failure, Unit>> deleteAppointment(String id) async {
    try {
      await remoteDataSource.deleteAppointment(id);
      return const Right(unit);
    } on ServerException {
      return Left(ServerFailure('Server failure'));
    }
  }

  @override
  Future<Either<Failure, Unit>> createAppointment(
      Appointment appointment) async {
    try {
      await remoteDataSource
          .createAppointment(AppointmentModel.fromEntity(appointment));
      return const Right(unit);
    } on ServerException {
      return Left(ServerFailure('Server failure'));
    }
  }
}
