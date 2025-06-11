// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'appointment_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AppointmentModel {
  String get id;
  @JsonKey(name: 'donor_id')
  String get donorId;
  @JsonKey(name: 'collection_center_id')
  String get collectionCenterId;
  @JsonKey(name: 'scheduled_time')
  DateTime get scheduledTime;
  String? get notes;

  /// Create a copy of AppointmentModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AppointmentModelCopyWith<AppointmentModel> get copyWith =>
      _$AppointmentModelCopyWithImpl<AppointmentModel>(
          this as AppointmentModel, _$identity);

  /// Serializes this AppointmentModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AppointmentModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.donorId, donorId) || other.donorId == donorId) &&
            (identical(other.collectionCenterId, collectionCenterId) ||
                other.collectionCenterId == collectionCenterId) &&
            (identical(other.scheduledTime, scheduledTime) ||
                other.scheduledTime == scheduledTime) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, donorId, collectionCenterId, scheduledTime, notes);

  @override
  String toString() {
    return 'AppointmentModel(id: $id, donorId: $donorId, collectionCenterId: $collectionCenterId, scheduledTime: $scheduledTime, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class $AppointmentModelCopyWith<$Res> {
  factory $AppointmentModelCopyWith(
          AppointmentModel value, $Res Function(AppointmentModel) _then) =
      _$AppointmentModelCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'donor_id') String donorId,
      @JsonKey(name: 'collection_center_id') String collectionCenterId,
      @JsonKey(name: 'scheduled_time') DateTime scheduledTime,
      String? notes});
}

/// @nodoc
class _$AppointmentModelCopyWithImpl<$Res>
    implements $AppointmentModelCopyWith<$Res> {
  _$AppointmentModelCopyWithImpl(this._self, this._then);

  final AppointmentModel _self;
  final $Res Function(AppointmentModel) _then;

  /// Create a copy of AppointmentModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? donorId = null,
    Object? collectionCenterId = null,
    Object? scheduledTime = null,
    Object? notes = freezed,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      donorId: null == donorId
          ? _self.donorId
          : donorId // ignore: cast_nullable_to_non_nullable
              as String,
      collectionCenterId: null == collectionCenterId
          ? _self.collectionCenterId
          : collectionCenterId // ignore: cast_nullable_to_non_nullable
              as String,
      scheduledTime: null == scheduledTime
          ? _self.scheduledTime
          : scheduledTime // ignore: cast_nullable_to_non_nullable
              as DateTime,
      notes: freezed == notes
          ? _self.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _AppointmentModel extends AppointmentModel {
  const _AppointmentModel(
      {required this.id,
      @JsonKey(name: 'donor_id') required this.donorId,
      @JsonKey(name: 'collection_center_id') required this.collectionCenterId,
      @JsonKey(name: 'scheduled_time') required this.scheduledTime,
      this.notes})
      : super._();
  factory _AppointmentModel.fromJson(Map<String, dynamic> json) =>
      _$AppointmentModelFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'donor_id')
  final String donorId;
  @override
  @JsonKey(name: 'collection_center_id')
  final String collectionCenterId;
  @override
  @JsonKey(name: 'scheduled_time')
  final DateTime scheduledTime;
  @override
  final String? notes;

  /// Create a copy of AppointmentModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AppointmentModelCopyWith<_AppointmentModel> get copyWith =>
      __$AppointmentModelCopyWithImpl<_AppointmentModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$AppointmentModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AppointmentModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.donorId, donorId) || other.donorId == donorId) &&
            (identical(other.collectionCenterId, collectionCenterId) ||
                other.collectionCenterId == collectionCenterId) &&
            (identical(other.scheduledTime, scheduledTime) ||
                other.scheduledTime == scheduledTime) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, donorId, collectionCenterId, scheduledTime, notes);

  @override
  String toString() {
    return 'AppointmentModel(id: $id, donorId: $donorId, collectionCenterId: $collectionCenterId, scheduledTime: $scheduledTime, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class _$AppointmentModelCopyWith<$Res>
    implements $AppointmentModelCopyWith<$Res> {
  factory _$AppointmentModelCopyWith(
          _AppointmentModel value, $Res Function(_AppointmentModel) _then) =
      __$AppointmentModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'donor_id') String donorId,
      @JsonKey(name: 'collection_center_id') String collectionCenterId,
      @JsonKey(name: 'scheduled_time') DateTime scheduledTime,
      String? notes});
}

/// @nodoc
class __$AppointmentModelCopyWithImpl<$Res>
    implements _$AppointmentModelCopyWith<$Res> {
  __$AppointmentModelCopyWithImpl(this._self, this._then);

  final _AppointmentModel _self;
  final $Res Function(_AppointmentModel) _then;

  /// Create a copy of AppointmentModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? donorId = null,
    Object? collectionCenterId = null,
    Object? scheduledTime = null,
    Object? notes = freezed,
  }) {
    return _then(_AppointmentModel(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      donorId: null == donorId
          ? _self.donorId
          : donorId // ignore: cast_nullable_to_non_nullable
              as String,
      collectionCenterId: null == collectionCenterId
          ? _self.collectionCenterId
          : collectionCenterId // ignore: cast_nullable_to_non_nullable
              as String,
      scheduledTime: null == scheduledTime
          ? _self.scheduledTime
          : scheduledTime // ignore: cast_nullable_to_non_nullable
              as DateTime,
      notes: freezed == notes
          ? _self.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
