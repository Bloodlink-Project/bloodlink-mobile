enum BloodGroup {
  aPositive,
  aNegative,
  bPositive,
  bNegative,
  abPositive,
  abNegative,
  oPositive,
  oNegative,
  unknown;

  String get name {
    switch (this) {
      case aPositive:
        return 'A+';
      case aNegative:
        return 'A-';
      case bPositive:
        return 'B+';
      case bNegative:
        return 'B-';
      case abPositive:
        return 'AB+';
      case abNegative:
        return 'AB-';
      case oPositive:
        return 'O+';
      case oNegative:
        return 'O-';
      default:
        return '';
    }
  }
}
