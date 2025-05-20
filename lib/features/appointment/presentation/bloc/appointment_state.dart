import 'package:equatable/equatable.dart';

import '../../domain/entities/appointment.dart';

sealed class AppointmentState extends Equatable {
  const AppointmentState();

  @override
  List<Object> get props => [];
}

final class AppointmentInitialState extends AppointmentState {}

final class AppointmentLoadingState extends AppointmentState {}

final class SingleAppointmentLoadedState extends AppointmentState {
  final Appointment appointment;

  const SingleAppointmentLoadedState(this.appointment);

  @override
  List<Object> get props => [appointment];
}

final class AllAppointmentsLoadedState extends AppointmentState {
  final List<Appointment> appointments;

  const AllAppointmentsLoadedState(this.appointments);

  @override
  List<Object> get props => [appointments];
}

final class AppointmentAddedState extends AppointmentState {
  final Appointment appointment;

  const AppointmentAddedState(this.appointment);

  @override
  List<Object> get props => [appointment];
}

final class AppointmentUpdatedState extends AppointmentState {
  final Appointment appointment;

  const AppointmentUpdatedState(this.appointment);

  @override
  List<Object> get props => [appointment];
}

final class AppointmentDeletedState extends AppointmentState {
  final String id;

  const AppointmentDeletedState(this.id);

  @override
  List<Object> get props => [id];
}

final class AppointmentErrorState extends AppointmentState {
  final String message;

  const AppointmentErrorState(this.message);

  @override
  List<Object> get props => [message];
}
