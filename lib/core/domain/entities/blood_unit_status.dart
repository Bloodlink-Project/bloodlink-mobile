enum BloodUnitStatus {
  available(name: 'Available'),
  used(name: 'Used'),
  expired(name: 'Expired'),
  unknown(name: 'Unknown');

  final String name;
  const BloodUnitStatus({required this.name});

  static BloodUnitStatus fromJson(String? json) {
    switch (json) {
      case 'Available':
        return available;
      case 'Used':
        return used;
      case 'Expired':
        return expired;
      default:
        return unknown;
    }
  }

  static String toJson(BloodUnitStatus? status) {
    if (status == null) {
      return unknown.name;
    }
    return status.name;
  }
}
