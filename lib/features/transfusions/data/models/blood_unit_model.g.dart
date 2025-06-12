// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'blood_unit_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BloodUnitModel _$BloodUnitModelFromJson(Map<String, dynamic> json) =>
    _BloodUnitModel(
      id: json['id'] as String,
      componentType: ComponentType.fromJson(json['component_type'] as String?),
      quantity: (json['quantity'] as num).toInt(),
      status: BloodUnitStatus.fromJson(json['status'] as String?),
      expiryDate: DateTime.parse(json['expiry_date'] as String),
    );

Map<String, dynamic> _$BloodUnitModelToJson(_BloodUnitModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'component_type': _$ComponentTypeEnumMap[instance.componentType]!,
      'quantity': instance.quantity,
      'status': _$BloodUnitStatusEnumMap[instance.status]!,
      'expiry_date': instance.expiryDate.toIso8601String(),
    };

const _$ComponentTypeEnumMap = {
  ComponentType.wholeBlood: 'wholeBlood',
  ComponentType.rbc: 'rbc',
  ComponentType.ffp: 'ffp',
  ComponentType.platelets: 'platelets',
  ComponentType.cryoprecipitate: 'cryoprecipitate',
  ComponentType.wbc: 'wbc',
  ComponentType.unknown: 'unknown',
};

const _$BloodUnitStatusEnumMap = {
  BloodUnitStatus.available: 'available',
  BloodUnitStatus.used: 'used',
  BloodUnitStatus.expired: 'expired',
  BloodUnitStatus.unknown: 'unknown',
};
