import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/appointment.dart';

part 'appointment_model.freezed.dart';
part 'appointment_model.g.dart';

@freezed
abstract class AppointmentModel with _$AppointmentModel {
  const factory AppointmentModel({
    required String id,
    @JsonKey(name: 'donor_id') required String donorId,
    @JsonKey(name: 'collection_center_id') required String collectionCenterId,
    @JsonKey(name: 'scheduled_time') required DateTime scheduledTime,
    String? notes,
  }) = _AppointmentModel;

  const AppointmentModel._();

  factory AppointmentModel.fromJson(Map<String, dynamic> json) =>
      _$AppointmentModelFromJson(json);

  Appointment toEntity() {
    return Appointment(
      id: id,
      donorId: donorId,
      collectionCenterId: collectionCenterId,
      scheduledTime: scheduledTime,
      notes: notes ?? '',
    );
  }

  factory AppointmentModel.fromEntity(Appointment appointment) {
    return AppointmentModel(
      id: appointment.id,
      donorId: appointment.donorId,
      collectionCenterId: appointment.collectionCenterId,
      scheduledTime: appointment.scheduledTime,
      notes: appointment.notes!.isEmpty ? null : appointment.notes,
    );
  }
}
