// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'appointment_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AppointmentModel _$AppointmentModelFromJson(Map<String, dynamic> json) =>
    _AppointmentModel(
      id: json['id'] as String,
      donorId: json['donor_id'] as String,
      collectionCenterId: json['collection_center_id'] as String,
      scheduledTime: DateTime.parse(json['scheduled_time'] as String),
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$AppointmentModelToJson(_AppointmentModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'donor_id': instance.donorId,
      'collection_center_id': instance.collectionCenterId,
      'scheduled_time': instance.scheduledTime.toIso8601String(),
      'notes': instance.notes,
    };
