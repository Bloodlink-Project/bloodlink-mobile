import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/domain/entities/blood_unit_status.dart';
import '../../../../core/domain/entities/component_type.dart';
import '../../domain/entities/blood_unit.dart';

part 'blood_unit_model.freezed.dart';
part 'blood_unit_model.g.dart';

@freezed
abstract class BloodUnitModel with _$BloodUnitModel {
  const factory BloodUnitModel({
    required String id,
    @JsonKey(
        name: 'component_type',
        fromJson: ComponentType.fromJson,
        toJson: ComponentType.toJson)
    required ComponentType componentType,
    required int quantity,
    @JsonKey(
        name: 'status',
        fromJson: BloodUnitStatus.fromJson,
        toJson: BloodUnitStatus.toJson)
    required BloodUnitStatus status,
    @JsonKey(name: 'expiry_date') required DateTime expiryDate,
  }) = _BloodUnitModel;

  const BloodUnitModel._();

  factory BloodUnitModel.fromJson(Map<String, dynamic> json) =>
      _$BloodUnitModelFromJson(json);

  BloodUnit toEntity() {
    return BloodUnit(
      id: id,
      componentType: componentType,
      quantity: quantity,
      status: status,
      expiryDate: expiryDate,
    );
  }

  factory BloodUnitModel.fromEntity(BloodUnit unit) {
    return BloodUnitModel(
      id: unit.id,
      componentType: unit.componentType,
      quantity: unit.quantity,
      status: unit.status,
      expiryDate: unit.expiryDate,
    );
  }
}
