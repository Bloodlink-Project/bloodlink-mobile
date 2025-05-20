import 'package:equatable/equatable.dart';

class Appointment extends Equatable {
  final String id;
  final String donorId;
  final DateTime scheduledDate;
  final String notes;

  const Appointment({
    required this.id,
    required this.donorId,
    required this.scheduledDate,
    this.notes = '',
  });

  @override
  List<Object?> get props => [
        id,
        donorId,
        scheduledDate,
        notes,
      ];
}
