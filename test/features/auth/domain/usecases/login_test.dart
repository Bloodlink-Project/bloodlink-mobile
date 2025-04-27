import 'package:bloodlink/features/auth/domain/entities/gender.dart';
import 'package:dartz/dartz.dart';
import 'package:bloodlink/features/auth/domain/entities/user.dart';
import 'package:bloodlink/features/auth/domain/repositories/auth_repository.dart';
import 'package:bloodlink/features/auth/domain/usecases/login.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'login_test.mocks.dart';

@GenerateMocks([AuthRepository])
void main() {
  late MockAuthRepository repository;
  late Login usecase;

  setUp(() {
    repository = MockAuthRepository();
    usecase = Login(repository);
  });

  const tEmail = 'email@gmail.com';
  const tPassword = 'password';
  var tUser = User(
      id: 'cab1e0c4-3f8d-4a2b-9f5e-6a7c8d9e1f2',
      firstName: 'Abebe',
      lastName: 'Kebede',
      phoneNumber: '1234567890',
      dateOfBirth: DateTime(2000, 1, 1),
      email: 'abebe@gmail.com',
      gender: Gender.male,
      isActive: true,
      userToken: '');

  test('should login using the repository', () async {
    when(repository.login(email: tEmail, password: tPassword))
        .thenAnswer((_) async => Right(tUser));

    final result = await usecase(const LoginParams(tEmail, tPassword));

    expect(result, Right(tUser));
    verify(repository.login(email: tEmail, password: tPassword));
    verifyNoMoreInteractions(repository);
  });
}
