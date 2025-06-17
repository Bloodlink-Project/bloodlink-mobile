import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/domain/entities/blood_group.dart';
import '../../domain/entities/gender.dart';
import '../../domain/entities/user.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

@freezed
abstract class UserModel with _$UserModel {
  const UserModel._();

  const factory UserModel({
    required String id,
    required String email,
    @JsonKey(name: 'first_name') required String firstName,
    @JsonKey(name: 'last_name') required String lastName,
    @JsonKey(fromJson: Gender.fromJson, toJson: Gender.toJson) Gender? gender,
    @JsonKey(name: 'date_of_birth') DateTime? dateOfBirth,
    @JsonKey(name: 'is_active') required bool isActive,
    @JsonKey(name: 'phone_number') String? phoneNumber,
    @JsonKey(
        name: 'blood_group',
        fromJson: BloodGroup.fromJson,
        toJson: BloodGroup.toJson)
    BloodGroup? bloodGroup,
    @JsonKey(name: 'last_donation_date') DateTime? lastDonationDate,
    @JsonKey(name: 'is_eligible') bool? isEligible,
    @JsonKey(name: 'max_streak') int? maxStreak,
    @JsonKey(name: 'streak') int? currentStreak,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  toEntity() {
    return User(
      id: id,
      email: email,
      firstName: firstName,
      lastName: lastName,
      gender: gender,
      dateOfBirth: dateOfBirth,
      isActive: isActive,
      phoneNumber: phoneNumber,
      bloodGroup: bloodGroup,
      lastDonationDate: lastDonationDate,
      isEligible: isEligible,
      maxStreak: maxStreak,
      currentStreak: currentStreak,
    );
  }
}
