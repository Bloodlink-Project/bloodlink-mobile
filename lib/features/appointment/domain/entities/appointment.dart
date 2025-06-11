import 'package:equatable/equatable.dart';

class Appointment extends Equatable {
  final String id;
  final String donorId;
  final String collectionCenterId;
  final DateTime scheduledTime;
  final String? notes;

  const Appointment({
    required this.id,
    required this.donorId,
    required this.collectionCenterId,
    required this.scheduledTime,
    this.notes,
  });

  @override
  List<Object?> get props => [
        id,
        donorId,
        collectionCenterId,
        scheduledTime,
        notes,
      ];

  factory Appointment.fromJson(Map<String, dynamic> json) {
    return Appointment(
      id: json['id'] as String,
      donorId: json['donor_id'] as String,
      collectionCenterId: json['collection_center_id'] as String,
      scheduledTime: DateTime.parse(json['scheduled_time'] as String),
      notes: json['notes'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'donor_id': donorId,
      'collection_center_id': collectionCenterId,
      'scheduled_time': scheduledTime.toIso8601String(),
      'notes': notes,
    };
  }
}
