import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/usecase.dart';
import '../../../auth/domain/domain.dart';
import '../../domain/domain.dart';

import 'appointment_event.dart';
import 'appointment_state.dart';

export 'appointment_event.dart';
export 'appointment_state.dart';

class AppointmentBloc extends Bloc<AppointmentEvent, AppointmentState> {
  final GetAppointmentById getAppointment;
  final GetAppointments getAllAppointments;
  final CreateAppointment createAppointment;
  final UpdateAppointment updateAppointment;
  final DeleteAppointment deleteAppointment;
  final GetCurrentUser getCurrentUser;

  AppointmentBloc({
    required this.getAppointment,
    required this.getAllAppointments,
    required this.createAppointment,
    required this.updateAppointment,
    required this.deleteAppointment,
    required this.getCurrentUser,
  }) : super(AppointmentInitialState()) {
    on<GetSingleAppointmentEvent>(_getAppointment);
    on<LoadAllAppointmentsEvent>(_getAllAppointments);
    on<AddAppointmentEvent>(_addAppointment);
    on<UpdateAppointmentEvent>(_updateAppointment);
    on<DeleteAppointmentEvent>(_deleteAppointment);
  }

  Future<void> _getAppointment(
      GetSingleAppointmentEvent event, Emitter<AppointmentState> emit) async {
    emit(AppointmentLoadingState());

    final result = await getAppointment(GetAppointmentParams(event.id));
    result.fold(
      (failure) => emit(AppointmentErrorState(failure.toString())),
      (appointment) => emit(SingleAppointmentLoadedState(appointment)),
    );
  }

  Future<void> _getAllAppointments(
      LoadAllAppointmentsEvent event, Emitter<AppointmentState> emit) async {
    emit(AppointmentLoadingState());

    final userResult = await getCurrentUser(NoParams());
    if (userResult.isLeft()) {
      emit(AppointmentErrorState('User not found'));
      return;
    }

    final user = userResult.getOrElse(() => throw Exception('User not found'));

    final result =
        await getAllAppointments(GetAppointmentsParams(donorId: user.id));

    result.fold(
      (failure) => emit(AppointmentErrorState(failure.toString())),
      (appointments) => emit(AllAppointmentsLoadedState(appointments)),
    );
  }

  Future<void> _addAppointment(
      AddAppointmentEvent event, Emitter<AppointmentState> emit) async {
    emit(AppointmentLoadingState());

    final userResult = await getCurrentUser(NoParams());
    if (userResult.isLeft()) {
      emit(AppointmentErrorState('User not found'));
      return;
    }

    final user = userResult.getOrElse(() => throw Exception('User not found'));

    final result = await createAppointment(
      CreateAppointmentParams(
        Appointment(
            id: '',
            scheduledTime: event.appointment.scheduledTime,
            notes: event.appointment.notes,
            collectionCenterId: event.appointment.collectionCenterId,
            donorId: user.id),
      ),
    );

    result.fold(
      (failure) => emit(AppointmentErrorState(failure.toString())),
      (appointment) => emit(AppointmentAddedState(appointment)),
    );
  }

  Future<void> _updateAppointment(
      UpdateAppointmentEvent event, Emitter<AppointmentState> emit) async {
    emit(AppointmentLoadingState());

    final userResult = await getCurrentUser(NoParams());
    if (userResult.isLeft()) {
      emit(AppointmentErrorState('User not found'));
      return;
    }

    final user = userResult.getOrElse(() => throw Exception('User not found'));

    final result = await updateAppointment(
      UpdateAppointmentParams(
        Appointment(
            donorId: user.id,
            collectionCenterId: event.appointment.collectionCenterId,
            scheduledTime: event.appointment.scheduledTime,
            notes: event.appointment.notes,
            id: event.appointment.id),
      ),
    );

    result.fold(
      (failure) => emit(AppointmentErrorState(failure.toString())),
      (appointment) => emit(AppointmentUpdatedState(appointment)),
    );
  }

  Future<void> _deleteAppointment(
      DeleteAppointmentEvent event, Emitter<AppointmentState> emit) async {
    emit(AppointmentLoadingState());

    final result = await deleteAppointment(DeleteAppointmentParams(event.id));

    result.fold(
      (failure) => emit(AppointmentErrorState(failure.toString())),
      (_) => emit(AppointmentDeletedState(event.id)),
    );
  }
}
