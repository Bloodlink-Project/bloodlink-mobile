// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserModel {
  String get id;
  String get email;
  @JsonKey(name: 'first_name')
  String get firstName;
  @JsonKey(name: 'last_name')
  String get lastName;
  @JsonKey(fromJson: Gender.fromJson, toJson: Gender.toJson)
  Gender? get gender;
  @JsonKey(name: 'date_of_birth')
  DateTime? get dateOfBirth;
  @JsonKey(name: 'is_active')
  bool get isActive;
  @JsonKey(name: 'phone_number')
  String? get phoneNumber;
  @JsonKey(
      name: 'blood_group',
      fromJson: BloodGroup.fromJson,
      toJson: BloodGroup.toJson)
  BloodGroup? get bloodGroup;
  @JsonKey(name: 'last_donation_date')
  DateTime? get lastDonationDate;
  @JsonKey(name: 'is_eligible')
  bool? get isEligible;
  @JsonKey(name: 'max_streak')
  int? get maxStreak;
  @JsonKey(name: 'streak')
  int? get currentStreak;

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UserModelCopyWith<UserModel> get copyWith =>
      _$UserModelCopyWithImpl<UserModel>(this as UserModel, _$identity);

  /// Serializes this UserModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UserModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.firstName, firstName) ||
                other.firstName == firstName) &&
            (identical(other.lastName, lastName) ||
                other.lastName == lastName) &&
            (identical(other.gender, gender) || other.gender == gender) &&
            (identical(other.dateOfBirth, dateOfBirth) ||
                other.dateOfBirth == dateOfBirth) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.bloodGroup, bloodGroup) ||
                other.bloodGroup == bloodGroup) &&
            (identical(other.lastDonationDate, lastDonationDate) ||
                other.lastDonationDate == lastDonationDate) &&
            (identical(other.isEligible, isEligible) ||
                other.isEligible == isEligible) &&
            (identical(other.maxStreak, maxStreak) ||
                other.maxStreak == maxStreak) &&
            (identical(other.currentStreak, currentStreak) ||
                other.currentStreak == currentStreak));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      email,
      firstName,
      lastName,
      gender,
      dateOfBirth,
      isActive,
      phoneNumber,
      bloodGroup,
      lastDonationDate,
      isEligible,
      maxStreak,
      currentStreak);

  @override
  String toString() {
    return 'UserModel(id: $id, email: $email, firstName: $firstName, lastName: $lastName, gender: $gender, dateOfBirth: $dateOfBirth, isActive: $isActive, phoneNumber: $phoneNumber, bloodGroup: $bloodGroup, lastDonationDate: $lastDonationDate, isEligible: $isEligible, maxStreak: $maxStreak, currentStreak: $currentStreak)';
  }
}

/// @nodoc
abstract mixin class $UserModelCopyWith<$Res> {
  factory $UserModelCopyWith(UserModel value, $Res Function(UserModel) _then) =
      _$UserModelCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String email,
      @JsonKey(name: 'first_name') String firstName,
      @JsonKey(name: 'last_name') String lastName,
      @JsonKey(fromJson: Gender.fromJson, toJson: Gender.toJson) Gender? gender,
      @JsonKey(name: 'date_of_birth') DateTime? dateOfBirth,
      @JsonKey(name: 'is_active') bool isActive,
      @JsonKey(name: 'phone_number') String? phoneNumber,
      @JsonKey(
          name: 'blood_group',
          fromJson: BloodGroup.fromJson,
          toJson: BloodGroup.toJson)
      BloodGroup? bloodGroup,
      @JsonKey(name: 'last_donation_date') DateTime? lastDonationDate,
      @JsonKey(name: 'is_eligible') bool? isEligible,
      @JsonKey(name: 'max_streak') int? maxStreak,
      @JsonKey(name: 'streak') int? currentStreak});
}

/// @nodoc
class _$UserModelCopyWithImpl<$Res> implements $UserModelCopyWith<$Res> {
  _$UserModelCopyWithImpl(this._self, this._then);

  final UserModel _self;
  final $Res Function(UserModel) _then;

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? email = null,
    Object? firstName = null,
    Object? lastName = null,
    Object? gender = freezed,
    Object? dateOfBirth = freezed,
    Object? isActive = null,
    Object? phoneNumber = freezed,
    Object? bloodGroup = freezed,
    Object? lastDonationDate = freezed,
    Object? isEligible = freezed,
    Object? maxStreak = freezed,
    Object? currentStreak = freezed,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      firstName: null == firstName
          ? _self.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String,
      lastName: null == lastName
          ? _self.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String,
      gender: freezed == gender
          ? _self.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as Gender?,
      dateOfBirth: freezed == dateOfBirth
          ? _self.dateOfBirth
          : dateOfBirth // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      isActive: null == isActive
          ? _self.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      phoneNumber: freezed == phoneNumber
          ? _self.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      bloodGroup: freezed == bloodGroup
          ? _self.bloodGroup
          : bloodGroup // ignore: cast_nullable_to_non_nullable
              as BloodGroup?,
      lastDonationDate: freezed == lastDonationDate
          ? _self.lastDonationDate
          : lastDonationDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      isEligible: freezed == isEligible
          ? _self.isEligible
          : isEligible // ignore: cast_nullable_to_non_nullable
              as bool?,
      maxStreak: freezed == maxStreak
          ? _self.maxStreak
          : maxStreak // ignore: cast_nullable_to_non_nullable
              as int?,
      currentStreak: freezed == currentStreak
          ? _self.currentStreak
          : currentStreak // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _UserModel extends UserModel {
  const _UserModel(
      {required this.id,
      required this.email,
      @JsonKey(name: 'first_name') required this.firstName,
      @JsonKey(name: 'last_name') required this.lastName,
      @JsonKey(fromJson: Gender.fromJson, toJson: Gender.toJson) this.gender,
      @JsonKey(name: 'date_of_birth') this.dateOfBirth,
      @JsonKey(name: 'is_active') required this.isActive,
      @JsonKey(name: 'phone_number') this.phoneNumber,
      @JsonKey(
          name: 'blood_group',
          fromJson: BloodGroup.fromJson,
          toJson: BloodGroup.toJson)
      this.bloodGroup,
      @JsonKey(name: 'last_donation_date') this.lastDonationDate,
      @JsonKey(name: 'is_eligible') this.isEligible,
      @JsonKey(name: 'max_streak') this.maxStreak,
      @JsonKey(name: 'streak') this.currentStreak})
      : super._();
  factory _UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  @override
  final String id;
  @override
  final String email;
  @override
  @JsonKey(name: 'first_name')
  final String firstName;
  @override
  @JsonKey(name: 'last_name')
  final String lastName;
  @override
  @JsonKey(fromJson: Gender.fromJson, toJson: Gender.toJson)
  final Gender? gender;
  @override
  @JsonKey(name: 'date_of_birth')
  final DateTime? dateOfBirth;
  @override
  @JsonKey(name: 'is_active')
  final bool isActive;
  @override
  @JsonKey(name: 'phone_number')
  final String? phoneNumber;
  @override
  @JsonKey(
      name: 'blood_group',
      fromJson: BloodGroup.fromJson,
      toJson: BloodGroup.toJson)
  final BloodGroup? bloodGroup;
  @override
  @JsonKey(name: 'last_donation_date')
  final DateTime? lastDonationDate;
  @override
  @JsonKey(name: 'is_eligible')
  final bool? isEligible;
  @override
  @JsonKey(name: 'max_streak')
  final int? maxStreak;
  @override
  @JsonKey(name: 'streak')
  final int? currentStreak;

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$UserModelCopyWith<_UserModel> get copyWith =>
      __$UserModelCopyWithImpl<_UserModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$UserModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _UserModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.firstName, firstName) ||
                other.firstName == firstName) &&
            (identical(other.lastName, lastName) ||
                other.lastName == lastName) &&
            (identical(other.gender, gender) || other.gender == gender) &&
            (identical(other.dateOfBirth, dateOfBirth) ||
                other.dateOfBirth == dateOfBirth) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.bloodGroup, bloodGroup) ||
                other.bloodGroup == bloodGroup) &&
            (identical(other.lastDonationDate, lastDonationDate) ||
                other.lastDonationDate == lastDonationDate) &&
            (identical(other.isEligible, isEligible) ||
                other.isEligible == isEligible) &&
            (identical(other.maxStreak, maxStreak) ||
                other.maxStreak == maxStreak) &&
            (identical(other.currentStreak, currentStreak) ||
                other.currentStreak == currentStreak));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      email,
      firstName,
      lastName,
      gender,
      dateOfBirth,
      isActive,
      phoneNumber,
      bloodGroup,
      lastDonationDate,
      isEligible,
      maxStreak,
      currentStreak);

  @override
  String toString() {
    return 'UserModel(id: $id, email: $email, firstName: $firstName, lastName: $lastName, gender: $gender, dateOfBirth: $dateOfBirth, isActive: $isActive, phoneNumber: $phoneNumber, bloodGroup: $bloodGroup, lastDonationDate: $lastDonationDate, isEligible: $isEligible, maxStreak: $maxStreak, currentStreak: $currentStreak)';
  }
}

/// @nodoc
abstract mixin class _$UserModelCopyWith<$Res>
    implements $UserModelCopyWith<$Res> {
  factory _$UserModelCopyWith(
          _UserModel value, $Res Function(_UserModel) _then) =
      __$UserModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String email,
      @JsonKey(name: 'first_name') String firstName,
      @JsonKey(name: 'last_name') String lastName,
      @JsonKey(fromJson: Gender.fromJson, toJson: Gender.toJson) Gender? gender,
      @JsonKey(name: 'date_of_birth') DateTime? dateOfBirth,
      @JsonKey(name: 'is_active') bool isActive,
      @JsonKey(name: 'phone_number') String? phoneNumber,
      @JsonKey(
          name: 'blood_group',
          fromJson: BloodGroup.fromJson,
          toJson: BloodGroup.toJson)
      BloodGroup? bloodGroup,
      @JsonKey(name: 'last_donation_date') DateTime? lastDonationDate,
      @JsonKey(name: 'is_eligible') bool? isEligible,
      @JsonKey(name: 'max_streak') int? maxStreak,
      @JsonKey(name: 'streak') int? currentStreak});
}

/// @nodoc
class __$UserModelCopyWithImpl<$Res> implements _$UserModelCopyWith<$Res> {
  __$UserModelCopyWithImpl(this._self, this._then);

  final _UserModel _self;
  final $Res Function(_UserModel) _then;

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? email = null,
    Object? firstName = null,
    Object? lastName = null,
    Object? gender = freezed,
    Object? dateOfBirth = freezed,
    Object? isActive = null,
    Object? phoneNumber = freezed,
    Object? bloodGroup = freezed,
    Object? lastDonationDate = freezed,
    Object? isEligible = freezed,
    Object? maxStreak = freezed,
    Object? currentStreak = freezed,
  }) {
    return _then(_UserModel(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      firstName: null == firstName
          ? _self.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String,
      lastName: null == lastName
          ? _self.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String,
      gender: freezed == gender
          ? _self.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as Gender?,
      dateOfBirth: freezed == dateOfBirth
          ? _self.dateOfBirth
          : dateOfBirth // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      isActive: null == isActive
          ? _self.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      phoneNumber: freezed == phoneNumber
          ? _self.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      bloodGroup: freezed == bloodGroup
          ? _self.bloodGroup
          : bloodGroup // ignore: cast_nullable_to_non_nullable
              as BloodGroup?,
      lastDonationDate: freezed == lastDonationDate
          ? _self.lastDonationDate
          : lastDonationDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      isEligible: freezed == isEligible
          ? _self.isEligible
          : isEligible // ignore: cast_nullable_to_non_nullable
              as bool?,
      maxStreak: freezed == maxStreak
          ? _self.maxStreak
          : maxStreak // ignore: cast_nullable_to_non_nullable
              as int?,
      currentStreak: freezed == currentStreak
          ? _self.currentStreak
          : currentStreak // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

// dart format on
