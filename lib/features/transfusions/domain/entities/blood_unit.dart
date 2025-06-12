import 'package:equatable/equatable.dart';

import '../../../../core/domain/entities/blood_unit_status.dart';
import '../../../../core/domain/entities/component_type.dart';

class BloodUnit extends Equatable {
  final String id;
  final ComponentType componentType;
  final int quantity;
  final BloodUnitStatus status;
  final DateTime expiryDate;

  const BloodUnit({
    required this.id,
    required this.componentType,
    required this.quantity,
    required this.status,
    required this.expiryDate,
  });

  @override
  List<Object?> get props => [
        id,
        componentType,
        quantity,
        status,
        expiryDate,
      ];
}
