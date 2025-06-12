// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserModel _$UserModelFromJson(Map<String, dynamic> json) => _UserModel(
      id: json['id'] as String,
      email: json['email'] as String,
      firstName: json['first_name'] as String,
      lastName: json['last_name'] as String,
      gender: Gender.fromJson(json['gender'] as String?),
      dateOfBirth: json['date_of_birth'] == null
          ? null
          : DateTime.parse(json['date_of_birth'] as String),
      isActive: json['is_active'] as bool,
      phoneNumber: json['phone_number'] as String?,
      bloodGroup: BloodGroup.fromJson(json['blood_group'] as String?),
      lastDonationDate: json['last_donation_date'] == null
          ? null
          : DateTime.parse(json['last_donation_date'] as String),
      isEligible: json['is_eligible'] as bool?,
    );

Map<String, dynamic> _$UserModelToJson(_UserModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'email': instance.email,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'gender': _$GenderEnumMap[instance.gender],
      'date_of_birth': instance.dateOfBirth?.toIso8601String(),
      'is_active': instance.isActive,
      'phone_number': instance.phoneNumber,
      'blood_group': _$BloodGroupEnumMap[instance.bloodGroup],
      'last_donation_date': instance.lastDonationDate?.toIso8601String(),
      'is_eligible': instance.isEligible,
    };

const _$GenderEnumMap = {
  Gender.male: 'male',
  Gender.female: 'female',
  Gender.unknown: 'unknown',
};

const _$BloodGroupEnumMap = {
  BloodGroup.aPositive: 'aPositive',
  BloodGroup.aNegative: 'aNegative',
  BloodGroup.bPositive: 'bPositive',
  BloodGroup.bNegative: 'bNegative',
  BloodGroup.abPositive: 'abPositive',
  BloodGroup.abNegative: 'abNegative',
  BloodGroup.oPositive: 'oPositive',
  BloodGroup.oNegative: 'oNegative',
  BloodGroup.unknown: 'unknown',
};
