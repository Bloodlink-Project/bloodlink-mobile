import 'package:equatable/equatable.dart';

import '../../domain/entities/appointment.dart';

sealed class AppointmentEvent extends Equatable {
  const AppointmentEvent();

  @override
  List<Object?> get props => [];
}

final class LoadAllAppointmentsEvent extends AppointmentEvent {}

final class GetSingleAppointmentEvent extends AppointmentEvent {
  final String id;

  const GetSingleAppointmentEvent(this.id);

  @override
  List<Object> get props => [id];
}

final class AddAppointmentEvent extends AppointmentEvent {
  final Appointment appointment;

  const AddAppointmentEvent({
    required this.appointment,
  });

  @override
  List<Object?> get props => [];
}

final class UpdateAppointmentEvent extends AppointmentEvent {
  final Appointment appointment;

  const UpdateAppointmentEvent({
    required this.appointment,
  });

  @override
  List<Object?> get props => [];
}

final class DeleteAppointmentEvent extends AppointmentEvent {
  final String id;

  const DeleteAppointmentEvent(this.id);

  @override
  List<Object> get props => [id];
}
