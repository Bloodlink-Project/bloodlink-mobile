import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/appointment.dart';

part 'appointment_model.freezed.dart';
part 'appointment_model.g.dart';

@freezed
abstract class AppointmentModel with _$AppointmentModel {
  const factory AppointmentModel({
    required String id,
    required String donorId,
    required DateTime scheduledDate,
    @Default('') String notes,
  }) = _AppointmentModel;

  const AppointmentModel._();

  factory AppointmentModel.fromJson(Map<String, dynamic> json) =>
      _$AppointmentModelFromJson(json);

  toEntity() {
    return Appointment(
      id: id,
      donorId: donorId,
      scheduledDate: scheduledDate,
      notes: notes,
    );
  }

  factory AppointmentModel.fromEntity(Appointment appointment) {
    return AppointmentModel(
      id: appointment.id,
      donorId: appointment.donorId,
      scheduledDate: appointment.scheduledDate,
      notes: appointment.notes,
    );
  }
}
