// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'appointment_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AppointmentModel _$AppointmentModelFromJson(Map<String, dynamic> json) =>
    _AppointmentModel(
      id: json['id'] as String,
      donorId: json['donorId'] as String,
      scheduledDate: DateTime.parse(json['scheduledDate'] as String),
      notes: json['notes'] as String? ?? '',
    );

Map<String, dynamic> _$AppointmentModelToJson(_AppointmentModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'donorId': instance.donorId,
      'scheduledDate': instance.scheduledDate.toIso8601String(),
      'notes': instance.notes,
    };
