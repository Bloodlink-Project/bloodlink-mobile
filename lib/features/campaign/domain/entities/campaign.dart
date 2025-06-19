import 'package:equatable/equatable.dart';

class Campaign extends Equatable {
  final String id;
  final String name;
  final String slogan;
  final DateTime startDate;
  final DateTime endDate;
  final String? collectionCenterId;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Campaign({
    required this.id,
    required this.name,
    required this.slogan,
    required this.startDate,
    required this.endDate,
    this.collectionCenterId,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        slogan,
        startDate,
        endDate,
        collectionCenterId,
        isActive,
        createdAt,
        updatedAt,
      ];
}
