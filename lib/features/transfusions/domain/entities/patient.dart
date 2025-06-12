import 'package:equatable/equatable.dart';

import '../../../auth/domain/entities/gender.dart';

class Patient extends Equatable {
  final String id;
  final DateTime? dateOfBirth;
  final Gender? gender;

  const Patient({
    required this.id,
    this.dateOfBirth,
    this.gender,
  });

  @override
  List<Object?> get props => [id, dateOfBirth];
}
