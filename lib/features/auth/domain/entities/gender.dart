enum Gender {
  male(name: 'Male'),
  female(name: 'Female');

  final String name;

  const Gender({required this.name});
}
