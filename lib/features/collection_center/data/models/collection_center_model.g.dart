// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'collection_center_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CollectionCenterModel _$CollectionCenterModelFromJson(
        Map<String, dynamic> json) =>
    _CollectionCenterModel(
      id: json['id'] as String,
      name: json['name'] as String,
      location: json['location'] as String,
      contact: json['contact'] as String,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      isActive: json['is_active'] as bool? ?? true,
      opensAt: json['opens_at'] as String?,
      closesAt: json['closes_at'] as String?,
    );

Map<String, dynamic> _$CollectionCenterModelToJson(
        _CollectionCenterModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'location': instance.location,
      'contact': instance.contact,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'is_active': instance.isActive,
      'opens_at': instance.opensAt,
      'closes_at': instance.closesAt,
    };
