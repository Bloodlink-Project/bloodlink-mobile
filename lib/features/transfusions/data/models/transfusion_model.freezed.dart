// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transfusion_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TransfusionModel {
  String get id;
  @JsonKey(
      name: 'blood_group',
      fromJson: BloodGroup.fromJson,
      toJson: BloodGroup.toJson)
  BloodGroup? get bloodGroup;
  @JsonKey(name: 'usage_date')
  DateTime? get dateOfBirth;
  PatientModel get patient;
  HospitalModel get hospital;
  List<BloodUnitModel> get units;
  String? get notes;

  /// Create a copy of TransfusionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TransfusionModelCopyWith<TransfusionModel> get copyWith =>
      _$TransfusionModelCopyWithImpl<TransfusionModel>(
          this as TransfusionModel, _$identity);

  /// Serializes this TransfusionModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TransfusionModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.bloodGroup, bloodGroup) ||
                other.bloodGroup == bloodGroup) &&
            (identical(other.dateOfBirth, dateOfBirth) ||
                other.dateOfBirth == dateOfBirth) &&
            (identical(other.patient, patient) || other.patient == patient) &&
            (identical(other.hospital, hospital) ||
                other.hospital == hospital) &&
            const DeepCollectionEquality().equals(other.units, units) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, bloodGroup, dateOfBirth,
      patient, hospital, const DeepCollectionEquality().hash(units), notes);

  @override
  String toString() {
    return 'TransfusionModel(id: $id, bloodGroup: $bloodGroup, dateOfBirth: $dateOfBirth, patient: $patient, hospital: $hospital, units: $units, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class $TransfusionModelCopyWith<$Res> {
  factory $TransfusionModelCopyWith(
          TransfusionModel value, $Res Function(TransfusionModel) _then) =
      _$TransfusionModelCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      @JsonKey(
          name: 'blood_group',
          fromJson: BloodGroup.fromJson,
          toJson: BloodGroup.toJson)
      BloodGroup? bloodGroup,
      @JsonKey(name: 'usage_date') DateTime? dateOfBirth,
      PatientModel patient,
      HospitalModel hospital,
      List<BloodUnitModel> units,
      String? notes});

  $PatientModelCopyWith<$Res> get patient;
  $HospitalModelCopyWith<$Res> get hospital;
}

/// @nodoc
class _$TransfusionModelCopyWithImpl<$Res>
    implements $TransfusionModelCopyWith<$Res> {
  _$TransfusionModelCopyWithImpl(this._self, this._then);

  final TransfusionModel _self;
  final $Res Function(TransfusionModel) _then;

  /// Create a copy of TransfusionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? bloodGroup = freezed,
    Object? dateOfBirth = freezed,
    Object? patient = null,
    Object? hospital = null,
    Object? units = null,
    Object? notes = freezed,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      bloodGroup: freezed == bloodGroup
          ? _self.bloodGroup
          : bloodGroup // ignore: cast_nullable_to_non_nullable
              as BloodGroup?,
      dateOfBirth: freezed == dateOfBirth
          ? _self.dateOfBirth
          : dateOfBirth // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      patient: null == patient
          ? _self.patient
          : patient // ignore: cast_nullable_to_non_nullable
              as PatientModel,
      hospital: null == hospital
          ? _self.hospital
          : hospital // ignore: cast_nullable_to_non_nullable
              as HospitalModel,
      units: null == units
          ? _self.units
          : units // ignore: cast_nullable_to_non_nullable
              as List<BloodUnitModel>,
      notes: freezed == notes
          ? _self.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }

  /// Create a copy of TransfusionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PatientModelCopyWith<$Res> get patient {
    return $PatientModelCopyWith<$Res>(_self.patient, (value) {
      return _then(_self.copyWith(patient: value));
    });
  }

  /// Create a copy of TransfusionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $HospitalModelCopyWith<$Res> get hospital {
    return $HospitalModelCopyWith<$Res>(_self.hospital, (value) {
      return _then(_self.copyWith(hospital: value));
    });
  }
}

/// @nodoc
@JsonSerializable()
class _TransfusionModel extends TransfusionModel {
  const _TransfusionModel(
      {required this.id,
      @JsonKey(
          name: 'blood_group',
          fromJson: BloodGroup.fromJson,
          toJson: BloodGroup.toJson)
      this.bloodGroup,
      @JsonKey(name: 'usage_date') this.dateOfBirth,
      required this.patient,
      required this.hospital,
      required final List<BloodUnitModel> units,
      this.notes})
      : _units = units,
        super._();
  factory _TransfusionModel.fromJson(Map<String, dynamic> json) =>
      _$TransfusionModelFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(
      name: 'blood_group',
      fromJson: BloodGroup.fromJson,
      toJson: BloodGroup.toJson)
  final BloodGroup? bloodGroup;
  @override
  @JsonKey(name: 'usage_date')
  final DateTime? dateOfBirth;
  @override
  final PatientModel patient;
  @override
  final HospitalModel hospital;
  final List<BloodUnitModel> _units;
  @override
  List<BloodUnitModel> get units {
    if (_units is EqualUnmodifiableListView) return _units;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_units);
  }

  @override
  final String? notes;

  /// Create a copy of TransfusionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$TransfusionModelCopyWith<_TransfusionModel> get copyWith =>
      __$TransfusionModelCopyWithImpl<_TransfusionModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$TransfusionModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _TransfusionModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.bloodGroup, bloodGroup) ||
                other.bloodGroup == bloodGroup) &&
            (identical(other.dateOfBirth, dateOfBirth) ||
                other.dateOfBirth == dateOfBirth) &&
            (identical(other.patient, patient) || other.patient == patient) &&
            (identical(other.hospital, hospital) ||
                other.hospital == hospital) &&
            const DeepCollectionEquality().equals(other._units, _units) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, bloodGroup, dateOfBirth,
      patient, hospital, const DeepCollectionEquality().hash(_units), notes);

  @override
  String toString() {
    return 'TransfusionModel(id: $id, bloodGroup: $bloodGroup, dateOfBirth: $dateOfBirth, patient: $patient, hospital: $hospital, units: $units, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class _$TransfusionModelCopyWith<$Res>
    implements $TransfusionModelCopyWith<$Res> {
  factory _$TransfusionModelCopyWith(
          _TransfusionModel value, $Res Function(_TransfusionModel) _then) =
      __$TransfusionModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(
          name: 'blood_group',
          fromJson: BloodGroup.fromJson,
          toJson: BloodGroup.toJson)
      BloodGroup? bloodGroup,
      @JsonKey(name: 'usage_date') DateTime? dateOfBirth,
      PatientModel patient,
      HospitalModel hospital,
      List<BloodUnitModel> units,
      String? notes});

  @override
  $PatientModelCopyWith<$Res> get patient;
  @override
  $HospitalModelCopyWith<$Res> get hospital;
}

/// @nodoc
class __$TransfusionModelCopyWithImpl<$Res>
    implements _$TransfusionModelCopyWith<$Res> {
  __$TransfusionModelCopyWithImpl(this._self, this._then);

  final _TransfusionModel _self;
  final $Res Function(_TransfusionModel) _then;

  /// Create a copy of TransfusionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? bloodGroup = freezed,
    Object? dateOfBirth = freezed,
    Object? patient = null,
    Object? hospital = null,
    Object? units = null,
    Object? notes = freezed,
  }) {
    return _then(_TransfusionModel(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      bloodGroup: freezed == bloodGroup
          ? _self.bloodGroup
          : bloodGroup // ignore: cast_nullable_to_non_nullable
              as BloodGroup?,
      dateOfBirth: freezed == dateOfBirth
          ? _self.dateOfBirth
          : dateOfBirth // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      patient: null == patient
          ? _self.patient
          : patient // ignore: cast_nullable_to_non_nullable
              as PatientModel,
      hospital: null == hospital
          ? _self.hospital
          : hospital // ignore: cast_nullable_to_non_nullable
              as HospitalModel,
      units: null == units
          ? _self._units
          : units // ignore: cast_nullable_to_non_nullable
              as List<BloodUnitModel>,
      notes: freezed == notes
          ? _self.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }

  /// Create a copy of TransfusionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PatientModelCopyWith<$Res> get patient {
    return $PatientModelCopyWith<$Res>(_self.patient, (value) {
      return _then(_self.copyWith(patient: value));
    });
  }

  /// Create a copy of TransfusionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $HospitalModelCopyWith<$Res> get hospital {
    return $HospitalModelCopyWith<$Res>(_self.hospital, (value) {
      return _then(_self.copyWith(hospital: value));
    });
  }
}

// dart format on
