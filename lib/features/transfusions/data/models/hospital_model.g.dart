// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hospital_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_HospitalModel _$HospitalModelFromJson(Map<String, dynamic> json) =>
    _HospitalModel(
      id: json['id'] as String,
      name: json['name'] as String,
      location: json['location'] as String?,
    );

Map<String, dynamic> _$HospitalModelToJson(_HospitalModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'location': instance.location,
    };
