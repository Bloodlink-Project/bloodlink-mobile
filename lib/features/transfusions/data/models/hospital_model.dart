import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/hospital.dart';

part 'hospital_model.freezed.dart';
part 'hospital_model.g.dart';

@freezed
abstract class HospitalModel with _$HospitalModel {
  const factory HospitalModel({
    required String id,
    required String name,
    String? location,
  }) = _HospitalModel;

  const HospitalModel._();

  factory HospitalModel.fromJson(Map<String, dynamic> json) =>
      _$HospitalModelFromJson(json);

  Hospital toEntity() {
    return Hospital(
      id: id,
      name: name,
      location: location ?? '',
    );
  }

  factory HospitalModel.fromEntity(Hospital hospital) {
    return HospitalModel(
      id: hospital.id,
      name: hospital.name,
      location: hospital.location,
    );
  }
}
