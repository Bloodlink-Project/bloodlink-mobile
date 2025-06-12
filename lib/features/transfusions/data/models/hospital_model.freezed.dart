// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'hospital_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HospitalModel {
  String get id;
  String get name;
  String? get location;

  /// Create a copy of HospitalModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $HospitalModelCopyWith<HospitalModel> get copyWith =>
      _$HospitalModelCopyWithImpl<HospitalModel>(
          this as HospitalModel, _$identity);

  /// Serializes this HospitalModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is HospitalModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.location, location) ||
                other.location == location));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, location);

  @override
  String toString() {
    return 'HospitalModel(id: $id, name: $name, location: $location)';
  }
}

/// @nodoc
abstract mixin class $HospitalModelCopyWith<$Res> {
  factory $HospitalModelCopyWith(
          HospitalModel value, $Res Function(HospitalModel) _then) =
      _$HospitalModelCopyWithImpl;
  @useResult
  $Res call({String id, String name, String? location});
}

/// @nodoc
class _$HospitalModelCopyWithImpl<$Res>
    implements $HospitalModelCopyWith<$Res> {
  _$HospitalModelCopyWithImpl(this._self, this._then);

  final HospitalModel _self;
  final $Res Function(HospitalModel) _then;

  /// Create a copy of HospitalModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? location = freezed,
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
      location: freezed == location
          ? _self.location
          : location // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _HospitalModel extends HospitalModel {
  const _HospitalModel({required this.id, required this.name, this.location})
      : super._();
  factory _HospitalModel.fromJson(Map<String, dynamic> json) =>
      _$HospitalModelFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String? location;

  /// Create a copy of HospitalModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$HospitalModelCopyWith<_HospitalModel> get copyWith =>
      __$HospitalModelCopyWithImpl<_HospitalModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$HospitalModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _HospitalModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.location, location) ||
                other.location == location));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, location);

  @override
  String toString() {
    return 'HospitalModel(id: $id, name: $name, location: $location)';
  }
}

/// @nodoc
abstract mixin class _$HospitalModelCopyWith<$Res>
    implements $HospitalModelCopyWith<$Res> {
  factory _$HospitalModelCopyWith(
          _HospitalModel value, $Res Function(_HospitalModel) _then) =
      __$HospitalModelCopyWithImpl;
  @override
  @useResult
  $Res call({String id, String name, String? location});
}

/// @nodoc
class __$HospitalModelCopyWithImpl<$Res>
    implements _$HospitalModelCopyWith<$Res> {
  __$HospitalModelCopyWithImpl(this._self, this._then);

  final _HospitalModel _self;
  final $Res Function(_HospitalModel) _then;

  /// Create a copy of HospitalModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? location = freezed,
  }) {
    return _then(_HospitalModel(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      location: freezed == location
          ? _self.location
          : location // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
