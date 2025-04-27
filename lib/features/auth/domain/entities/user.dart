import 'package:equatable/equatable.dart';

import 'blood_group.dart';
import 'gender.dart';

class User extends Equatable {
  final String id;
  final String email;
  final String firstName;
  final String lastName;
  final Gender gender;
  final DateTime dateOfBirth;
  final String? phoneNumber;
  final BloodGroup? bloodGroup;
  final DateTime? lastDonationDate;
  final bool? isEligible;
  final bool isActive;
  final String userToken;

  const User({
    required this.id,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.gender,
    required this.dateOfBirth,
    this.phoneNumber,
    this.bloodGroup,
    this.lastDonationDate,
    this.isEligible,
    required this.isActive,
    required this.userToken,
  });

  @override
  List<Object?> get props => [
        id,
        email,
        firstName,
        lastName,
        gender,
        dateOfBirth,
        phoneNumber,
        bloodGroup,
        lastDonationDate,
        isEligible,
        isActive,
        userToken,
      ];
}
