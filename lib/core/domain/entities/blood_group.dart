enum BloodGroup {
  aPositive(name: 'A+'),
  aNegative(name: 'A-'),
  bPositive(name: 'B+'),
  bNegative(name: 'B-'),
  abPositive(name: 'AB+'),
  abNegative(name: 'AB-'),
  oPositive(name: 'O+'),
  oNegative(name: 'O-'),
  unknown(name: 'Unknown');

  final String name;

  const BloodGroup({required this.name});

  static BloodGroup fromJson(String? json) {
    switch (json) {
      case 'A+':
        return BloodGroup.aPositive;
      case 'A-':
        return BloodGroup.aNegative;
      case 'B+':
        return BloodGroup.bPositive;
      case 'B-':
        return BloodGroup.bNegative;
      case 'AB+':
        return BloodGroup.abPositive;
      case 'AB-':
        return BloodGroup.abNegative;
      case 'O+':
        return BloodGroup.oPositive;
      case 'O-':
        return BloodGroup.oNegative;
      default:
        return BloodGroup.unknown;
    }
  }

  static String toJson(BloodGroup? bloodGroup) {
    if (bloodGroup == null) {
      return BloodGroup.unknown.name;
    }
    return bloodGroup.name;
  }
}
