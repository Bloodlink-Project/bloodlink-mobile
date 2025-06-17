import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/domain/entities/blood_group.dart';
import '../../domain/entities/transfusion.dart';
import 'blood_unit_model.dart';
import 'hospital_model.dart';
import 'patient_model.dart';

part 'transfusion_model.freezed.dart';
part 'transfusion_model.g.dart';

@freezed
abstract class TransfusionModel with _$TransfusionModel {
  const TransfusionModel._();

  const factory TransfusionModel({
    required String id,
    @JsonKey(
        name: 'blood_group',
        fromJson: BloodGroup.fromJson,
        toJson: BloodGroup.toJson)
    BloodGroup? bloodGroup,
    @JsonKey(name: 'usage_date') DateTime? dateOfBirth,
    required PatientModel patient,
    required HospitalModel hospital,
    required List<BloodUnitModel> units,
    String? notes,
  }) = _TransfusionModel;

  factory TransfusionModel.fromJson(Map<String, dynamic> json) =>
      _$TransfusionModelFromJson(json);

  Transfusion toEntity() {
    return Transfusion(
      id: id,
      bloodGroup: bloodGroup,
      usageDate: dateOfBirth ?? DateTime.now(),
      patient: patient.toEntity(),
      hospital: hospital.toEntity(),
      units: units.map((unit) => unit.toEntity()).toList(),
      notes: notes,
    );
  }

  factory TransfusionModel.fromEntity(Transfusion transfusion) {
    return TransfusionModel(
      id: transfusion.id,
      bloodGroup: transfusion.bloodGroup,
      dateOfBirth: transfusion.usageDate,
      patient: PatientModel.fromEntity(transfusion.patient),
      hospital: HospitalModel.fromEntity(transfusion.hospital),
      units: transfusion.units
          .map((unit) => BloodUnitModel.fromEntity(unit))
          .toList(),
      notes: transfusion.notes,
    );
  }
}
