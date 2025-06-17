// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'collection_center_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CollectionCenterModel implements DiagnosticableTreeMixin {
  String get id;
  String get name;
  String get location;
  String get contact;
  double get latitude;
  double get longitude;
  @JsonKey(name: 'is_active')
  bool get isActive;
  @JsonKey(name: 'opens_at')
  String? get opensAt;
  @JsonKey(name: 'closes_at')
  String? get closesAt;

  /// Create a copy of CollectionCenterModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CollectionCenterModelCopyWith<CollectionCenterModel> get copyWith =>
      _$CollectionCenterModelCopyWithImpl<CollectionCenterModel>(
          this as CollectionCenterModel, _$identity);

  /// Serializes this CollectionCenterModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
      ..add(DiagnosticsProperty('type', 'CollectionCenterModel'))
      ..add(DiagnosticsProperty('id', id))
      ..add(DiagnosticsProperty('name', name))
      ..add(DiagnosticsProperty('location', location))
      ..add(DiagnosticsProperty('contact', contact))
      ..add(DiagnosticsProperty('latitude', latitude))
      ..add(DiagnosticsProperty('longitude', longitude))
      ..add(DiagnosticsProperty('isActive', isActive))
      ..add(DiagnosticsProperty('opensAt', opensAt))
      ..add(DiagnosticsProperty('closesAt', closesAt));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CollectionCenterModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.contact, contact) || other.contact == contact) &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.opensAt, opensAt) || other.opensAt == opensAt) &&
            (identical(other.closesAt, closesAt) ||
                other.closesAt == closesAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, location, contact,
      latitude, longitude, isActive, opensAt, closesAt);

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'CollectionCenterModel(id: $id, name: $name, location: $location, contact: $contact, latitude: $latitude, longitude: $longitude, isActive: $isActive, opensAt: $opensAt, closesAt: $closesAt)';
  }
}

/// @nodoc
abstract mixin class $CollectionCenterModelCopyWith<$Res> {
  factory $CollectionCenterModelCopyWith(CollectionCenterModel value,
          $Res Function(CollectionCenterModel) _then) =
      _$CollectionCenterModelCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String name,
      String location,
      String contact,
      double latitude,
      double longitude,
      @JsonKey(name: 'is_active') bool isActive,
      @JsonKey(name: 'opens_at') String? opensAt,
      @JsonKey(name: 'closes_at') String? closesAt});
}

/// @nodoc
class _$CollectionCenterModelCopyWithImpl<$Res>
    implements $CollectionCenterModelCopyWith<$Res> {
  _$CollectionCenterModelCopyWithImpl(this._self, this._then);

  final CollectionCenterModel _self;
  final $Res Function(CollectionCenterModel) _then;

  /// Create a copy of CollectionCenterModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? location = null,
    Object? contact = null,
    Object? latitude = null,
    Object? longitude = null,
    Object? isActive = null,
    Object? opensAt = freezed,
    Object? closesAt = freezed,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      location: null == location
          ? _self.location
          : location // ignore: cast_nullable_to_non_nullable
              as String,
      contact: null == contact
          ? _self.contact
          : contact // ignore: cast_nullable_to_non_nullable
              as String,
      latitude: null == latitude
          ? _self.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _self.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
      isActive: null == isActive
          ? _self.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      opensAt: freezed == opensAt
          ? _self.opensAt
          : opensAt // ignore: cast_nullable_to_non_nullable
              as String?,
      closesAt: freezed == closesAt
          ? _self.closesAt
          : closesAt // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _CollectionCenterModel extends CollectionCenterModel
    with DiagnosticableTreeMixin {
  const _CollectionCenterModel(
      {required this.id,
      required this.name,
      required this.location,
      required this.contact,
      required this.latitude,
      required this.longitude,
      @JsonKey(name: 'is_active') this.isActive = true,
      @JsonKey(name: 'opens_at') this.opensAt,
      @JsonKey(name: 'closes_at') this.closesAt})
      : super._();
  factory _CollectionCenterModel.fromJson(Map<String, dynamic> json) =>
      _$CollectionCenterModelFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String location;
  @override
  final String contact;
  @override
  final double latitude;
  @override
  final double longitude;
  @override
  @JsonKey(name: 'is_active')
  final bool isActive;
  @override
  @JsonKey(name: 'opens_at')
  final String? opensAt;
  @override
  @JsonKey(name: 'closes_at')
  final String? closesAt;

  /// Create a copy of CollectionCenterModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CollectionCenterModelCopyWith<_CollectionCenterModel> get copyWith =>
      __$CollectionCenterModelCopyWithImpl<_CollectionCenterModel>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$CollectionCenterModelToJson(
      this,
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
      ..add(DiagnosticsProperty('type', 'CollectionCenterModel'))
      ..add(DiagnosticsProperty('id', id))
      ..add(DiagnosticsProperty('name', name))
      ..add(DiagnosticsProperty('location', location))
      ..add(DiagnosticsProperty('contact', contact))
      ..add(DiagnosticsProperty('latitude', latitude))
      ..add(DiagnosticsProperty('longitude', longitude))
      ..add(DiagnosticsProperty('isActive', isActive))
      ..add(DiagnosticsProperty('opensAt', opensAt))
      ..add(DiagnosticsProperty('closesAt', closesAt));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CollectionCenterModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.contact, contact) || other.contact == contact) &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.opensAt, opensAt) || other.opensAt == opensAt) &&
            (identical(other.closesAt, closesAt) ||
                other.closesAt == closesAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, location, contact,
      latitude, longitude, isActive, opensAt, closesAt);

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'CollectionCenterModel(id: $id, name: $name, location: $location, contact: $contact, latitude: $latitude, longitude: $longitude, isActive: $isActive, opensAt: $opensAt, closesAt: $closesAt)';
  }
}

/// @nodoc
abstract mixin class _$CollectionCenterModelCopyWith<$Res>
    implements $CollectionCenterModelCopyWith<$Res> {
  factory _$CollectionCenterModelCopyWith(_CollectionCenterModel value,
          $Res Function(_CollectionCenterModel) _then) =
      __$CollectionCenterModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      String location,
      String contact,
      double latitude,
      double longitude,
      @JsonKey(name: 'is_active') bool isActive,
      @JsonKey(name: 'opens_at') String? opensAt,
      @JsonKey(name: 'closes_at') String? closesAt});
}

/// @nodoc
class __$CollectionCenterModelCopyWithImpl<$Res>
    implements _$CollectionCenterModelCopyWith<$Res> {
  __$CollectionCenterModelCopyWithImpl(this._self, this._then);

  final _CollectionCenterModel _self;
  final $Res Function(_CollectionCenterModel) _then;

  /// Create a copy of CollectionCenterModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? location = null,
    Object? contact = null,
    Object? latitude = null,
    Object? longitude = null,
    Object? isActive = null,
    Object? opensAt = freezed,
    Object? closesAt = freezed,
  }) {
    return _then(_CollectionCenterModel(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      location: null == location
          ? _self.location
          : location // ignore: cast_nullable_to_non_nullable
              as String,
      contact: null == contact
          ? _self.contact
          : contact // ignore: cast_nullable_to_non_nullable
              as String,
      latitude: null == latitude
          ? _self.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _self.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
      isActive: null == isActive
          ? _self.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      opensAt: freezed == opensAt
          ? _self.opensAt
          : opensAt // ignore: cast_nullable_to_non_nullable
              as String?,
      closesAt: freezed == closesAt
          ? _self.closesAt
          : closesAt // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
