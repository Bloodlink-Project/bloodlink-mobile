import 'package:equatable/equatable.dart';

import '../../../auth/domain/domain.dart';
import 'blood_unit.dart';
import 'hospital.dart';
import 'patient.dart';

class Transfusion extends Equatable {
  final String id;
  final BloodGroup? bloodGroup;
  final DateTime usageDate;
  final Patient patient;
  final Hospital hospital;
  final List<BloodUnit> units;
  final String? notes;

  const Transfusion({
    required this.id,
    required this.bloodGroup,
    required this.usageDate,
    this.notes,
    required this.patient,
    required this.hospital,
    required this.units,
  });

  @override
  List<Object?> get props => [
        id,
        bloodGroup,
        usageDate,
        patient,
        hospital,
        units,
        notes,
      ];
}
