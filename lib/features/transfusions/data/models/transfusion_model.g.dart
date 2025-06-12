// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transfusion_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TransfusionModel _$TransfusionModelFromJson(Map<String, dynamic> json) =>
    _TransfusionModel(
      id: json['id'] as String,
      bloodGroup: BloodGroup.fromJson(json['blood_group'] as String?),
      dateOfBirth: json['usage_date'] == null
          ? null
          : DateTime.parse(json['usage_date'] as String),
      patient: PatientModel.fromJson(json['patient'] as Map<String, dynamic>),
      hospital:
          HospitalModel.fromJson(json['hospital'] as Map<String, dynamic>),
      units: (json['units'] as List<dynamic>)
          .map((e) => BloodUnitModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$TransfusionModelToJson(_TransfusionModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'blood_group': _$BloodGroupEnumMap[instance.bloodGroup],
      'usage_date': instance.dateOfBirth?.toIso8601String(),
      'patient': instance.patient,
      'hospital': instance.hospital,
      'units': instance.units,
      'notes': instance.notes,
    };

const _$BloodGroupEnumMap = {
  BloodGroup.aPositive: 'aPositive',
  BloodGroup.aNegative: 'aNegative',
  BloodGroup.bPositive: 'bPositive',
  BloodGroup.bNegative: 'bNegative',
  BloodGroup.abPositive: 'abPositive',
  BloodGroup.abNegative: 'abNegative',
  BloodGroup.oPositive: 'oPositive',
  BloodGroup.oNegative: 'oNegative',
  BloodGroup.unknown: 'unknown',
};
