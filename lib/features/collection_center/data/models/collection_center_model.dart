import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';

import '../../domain/entities/collection_center.dart';

part 'collection_center_model.freezed.dart';
part 'collection_center_model.g.dart';

@freezed
abstract class CollectionCenterModel with _$CollectionCenterModel {
  const CollectionCenterModel._();

  const factory CollectionCenterModel({
    required String id,
    required String name,
    required String location,
    required String contact,
    required double latitude,
    required double longitude,
    @JsonKey(name: 'is_active') @Default(true) bool isActive,
    @JsonKey(name: 'opens_at') String? opensAt,
    @JsonKey(name: 'closes_at') String? closesAt,
  }) = _CollectionCenterModel;

  factory CollectionCenterModel.fromJson(Map<String, dynamic> json) =>
      _$CollectionCenterModelFromJson(json);

  CollectionCenter toEntity() {
    return CollectionCenter(
      id: id,
      name: name,
      location: location,
      contact: contact,
      latitude: latitude,
      longitude: longitude,
      isActive: isActive,
      opensAt: opensAt,
      closesAt: closesAt,
    );
  }

  factory CollectionCenterModel.fromEntity(CollectionCenter entity) {
    return CollectionCenterModel(
      id: entity.id,
      name: entity.name,
      location: entity.location,
      contact: entity.contact,
      latitude: entity.latitude,
      longitude: entity.longitude,
      isActive: entity.isActive,
      opensAt: entity.opensAt,
      closesAt: entity.closesAt,
    );
  }
}
