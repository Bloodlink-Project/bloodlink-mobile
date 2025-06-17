import 'package:equatable/equatable.dart';

import '../../../../core/domain/entities/blood_group.dart';
import 'gender.dart';

class User extends Equatable {
  final String id;
  final String email;
  final String firstName;
  final String lastName;
  final Gender? gender;
  final DateTime? dateOfBirth;
  final String? phoneNumber;
  final BloodGroup? bloodGroup;
  final DateTime? lastDonationDate;
  final bool? isEligible;
  final int? maxStreak;
  final int? currentStreak;
  final bool isActive;

  const User({
    required this.id,
    required this.email,
    required this.firstName,
    required this.lastName,
    this.gender,
    this.dateOfBirth,
    this.phoneNumber,
    this.bloodGroup,
    this.lastDonationDate,
    this.isEligible,
    this.maxStreak,
    this.currentStreak,
    required this.isActive,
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
      ];
}
