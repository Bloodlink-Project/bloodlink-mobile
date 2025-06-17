import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../auth/domain/entities/gender.dart';
import '../../domain/entities/patient.dart';

part 'patient_model.freezed.dart';
part 'patient_model.g.dart';

@freezed
abstract class PatientModel with _$PatientModel {
  const PatientModel._();

  const factory PatientModel({
    required String id,
    @JsonKey(name: 'date_of_birth') DateTime? dateOfBirth,
    @JsonKey(fromJson: Gender.fromJson, toJson: Gender.toJson) Gender? gender,
  }) = _PatientModel;

  factory PatientModel.fromJson(Map<String, dynamic> json) =>
      _$PatientModelFromJson(json);

  Patient toEntity() {
    return Patient(
      id: id,
      dateOfBirth: dateOfBirth,
      gender: gender,
    );
  }

  factory PatientModel.fromEntity(Patient patient) {
    return PatientModel(
      id: patient.id,
      dateOfBirth: patient.dateOfBirth,
      gender: patient.gender,
    );
  }
}
