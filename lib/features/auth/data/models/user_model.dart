import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/blood_group.dart';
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
    required String firstName,
    required String lastName,
    required Gender gender,
    required DateTime dateOfBirth,
    required bool isActive,
    required String userToken,
    String? phoneNumber,
    BloodGroup? bloodGroup,
    DateTime? lastDonationDate,
    bool? isEligible,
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
        userToken: userToken,
        phoneNumber: phoneNumber,
        bloodGroup: bloodGroup,
        lastDonationDate: lastDonationDate,
        isEligible: isEligible);
  }
}
