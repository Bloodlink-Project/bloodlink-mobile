// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'blood_unit_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BloodUnitModel {
  String get id;
  @JsonKey(
      name: 'component_type',
      fromJson: ComponentType.fromJson,
      toJson: ComponentType.toJson)
  ComponentType get componentType;
  int get quantity;
  @JsonKey(
      name: 'status',
      fromJson: BloodUnitStatus.fromJson,
      toJson: BloodUnitStatus.toJson)
  BloodUnitStatus get status;
  @JsonKey(name: 'expiry_date')
  DateTime get expiryDate;

  /// Create a copy of BloodUnitModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BloodUnitModelCopyWith<BloodUnitModel> get copyWith =>
      _$BloodUnitModelCopyWithImpl<BloodUnitModel>(
          this as BloodUnitModel, _$identity);

  /// Serializes this BloodUnitModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BloodUnitModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.componentType, componentType) ||
                other.componentType == componentType) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.expiryDate, expiryDate) ||
                other.expiryDate == expiryDate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, componentType, quantity, status, expiryDate);

  @override
  String toString() {
    return 'BloodUnitModel(id: $id, componentType: $componentType, quantity: $quantity, status: $status, expiryDate: $expiryDate)';
  }
}

/// @nodoc
abstract mixin class $BloodUnitModelCopyWith<$Res> {
  factory $BloodUnitModelCopyWith(
          BloodUnitModel value, $Res Function(BloodUnitModel) _then) =
      _$BloodUnitModelCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      @JsonKey(
          name: 'component_type',
          fromJson: ComponentType.fromJson,
          toJson: ComponentType.toJson)
      ComponentType componentType,
      int quantity,
      @JsonKey(
          name: 'status',
          fromJson: BloodUnitStatus.fromJson,
          toJson: BloodUnitStatus.toJson)
      BloodUnitStatus status,
      @JsonKey(name: 'expiry_date') DateTime expiryDate});
}

/// @nodoc
class _$BloodUnitModelCopyWithImpl<$Res>
    implements $BloodUnitModelCopyWith<$Res> {
  _$BloodUnitModelCopyWithImpl(this._self, this._then);

  final BloodUnitModel _self;
  final $Res Function(BloodUnitModel) _then;

  /// Create a copy of BloodUnitModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? componentType = null,
    Object? quantity = null,
    Object? status = null,
    Object? expiryDate = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      componentType: null == componentType
          ? _self.componentType
          : componentType // ignore: cast_nullable_to_non_nullable
              as ComponentType,
      quantity: null == quantity
          ? _self.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as int,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as BloodUnitStatus,
      expiryDate: null == expiryDate
          ? _self.expiryDate
          : expiryDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _BloodUnitModel extends BloodUnitModel {
  const _BloodUnitModel(
      {required this.id,
      @JsonKey(
          name: 'component_type',
          fromJson: ComponentType.fromJson,
          toJson: ComponentType.toJson)
      required this.componentType,
      required this.quantity,
      @JsonKey(
          name: 'status',
          fromJson: BloodUnitStatus.fromJson,
          toJson: BloodUnitStatus.toJson)
      required this.status,
      @JsonKey(name: 'expiry_date') required this.expiryDate})
      : super._();
  factory _BloodUnitModel.fromJson(Map<String, dynamic> json) =>
      _$BloodUnitModelFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(
      name: 'component_type',
      fromJson: ComponentType.fromJson,
      toJson: ComponentType.toJson)
  final ComponentType componentType;
  @override
  final int quantity;
  @override
  @JsonKey(
      name: 'status',
      fromJson: BloodUnitStatus.fromJson,
      toJson: BloodUnitStatus.toJson)
  final BloodUnitStatus status;
  @override
  @JsonKey(name: 'expiry_date')
  final DateTime expiryDate;

  /// Create a copy of BloodUnitModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$BloodUnitModelCopyWith<_BloodUnitModel> get copyWith =>
      __$BloodUnitModelCopyWithImpl<_BloodUnitModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$BloodUnitModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _BloodUnitModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.componentType, componentType) ||
                other.componentType == componentType) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.expiryDate, expiryDate) ||
                other.expiryDate == expiryDate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, componentType, quantity, status, expiryDate);

  @override
  String toString() {
    return 'BloodUnitModel(id: $id, componentType: $componentType, quantity: $quantity, status: $status, expiryDate: $expiryDate)';
  }
}

/// @nodoc
abstract mixin class _$BloodUnitModelCopyWith<$Res>
    implements $BloodUnitModelCopyWith<$Res> {
  factory _$BloodUnitModelCopyWith(
          _BloodUnitModel value, $Res Function(_BloodUnitModel) _then) =
      __$BloodUnitModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(
          name: 'component_type',
          fromJson: ComponentType.fromJson,
          toJson: ComponentType.toJson)
      ComponentType componentType,
      int quantity,
      @JsonKey(
          name: 'status',
          fromJson: BloodUnitStatus.fromJson,
          toJson: BloodUnitStatus.toJson)
      BloodUnitStatus status,
      @JsonKey(name: 'expiry_date') DateTime expiryDate});
}

/// @nodoc
class __$BloodUnitModelCopyWithImpl<$Res>
    implements _$BloodUnitModelCopyWith<$Res> {
  __$BloodUnitModelCopyWithImpl(this._self, this._then);

  final _BloodUnitModel _self;
  final $Res Function(_BloodUnitModel) _then;

  /// Create a copy of BloodUnitModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? componentType = null,
    Object? quantity = null,
    Object? status = null,
    Object? expiryDate = null,
  }) {
    return _then(_BloodUnitModel(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      componentType: null == componentType
          ? _self.componentType
          : componentType // ignore: cast_nullable_to_non_nullable
              as ComponentType,
      quantity: null == quantity
          ? _self.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as int,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as BloodUnitStatus,
      expiryDate: null == expiryDate
          ? _self.expiryDate
          : expiryDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

// dart format on
