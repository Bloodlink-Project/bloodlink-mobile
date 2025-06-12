enum Gender {
  male(name: 'Male'),
  female(name: 'Female'),
  unknown(name: 'Unknown');

  final String name;

  const Gender({required this.name});

  static Gender fromJson(String? json) {
    switch (json) {
      case 'Male':
        return Gender.male;
      case 'Female':
        return Gender.female;
      default:
        return Gender.unknown;
    }
  }
}
