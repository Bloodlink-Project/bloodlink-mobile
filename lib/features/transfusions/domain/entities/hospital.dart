import 'package:equatable/equatable.dart';

class Hospital extends Equatable {
  final String id;
  final String name;
  final String location;

  const Hospital({
    required this.id,
    required this.name,
    required this.location,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        location,
      ];
}
