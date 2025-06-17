import 'package:equatable/equatable.dart';

class CollectionCenter extends Equatable {
  final String id;
  final String name;
  final String location;
  final String contact;
  final double latitude;
  final double longitude;
  final bool isActive;
  final String? opensAt;
  final String? closesAt;

  const CollectionCenter({
    required this.id,
    required this.name,
    required this.location,
    required this.contact,
    required this.latitude,
    required this.longitude,
    this.isActive = true,
    this.opensAt,
    this.closesAt,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        location,
        contact,
        latitude,
        longitude,
        isActive,
        opensAt,
        closesAt,
      ];
}
