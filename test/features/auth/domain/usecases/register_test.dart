import 'package:bloodlink/features/auth/domain/entities/gender.dart';
import 'package:dartz/dartz.dart';
import 'package:bloodlink/core/error/failure.dart';
import 'package:bloodlink/features/auth/domain/entities/user.dart';
import 'package:bloodlink/features/auth/domain/repositories/auth_repository.dart';
import 'package:bloodlink/features/auth/domain/usecases/register.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'register_test.mocks.dart';

@GenerateMocks([AuthRepository])
void main() {
  late MockAuthRepository repository;
  late Register usecase;

  setUp(() {
    repository = MockAuthRepository();
    usecase = Register(repository);
  });

  const tFirstName = 'Aebeb';
  const tLastName = 'Kebede';
  const tEmail = 'email@gmail.com';
  const tPassword = 'password';
  var tDateOfBirth = DateTime(2000, 1, 1);
  var tUser = User(
      id: 'cab1e0c4-3f8d-4a2b-9f5e-6a7c8d9e1f2',
      firstName: tFirstName,
      lastName: tLastName,
      phoneNumber: '1234567890',
      dateOfBirth: tDateOfBirth,
      email: 'abebe@gmail.com',
      gender: Gender.male,
      isActive: true,
      userToken: '');

  test('should register user', () async {
    // arrange
    when(repository.register(
            firstName: tFirstName,
            lastName: tLastName,
            email: tEmail,
            password: tPassword,
            dateOfBirth: tDateOfBirth))
        .thenAnswer((_) async => Right(tUser));

    // act
    final result = await usecase(RegisterParams(
        firstName: tFirstName,
        lastName: tLastName,
        email: tEmail,
        password: tPassword,
        dateOfBirth: tDateOfBirth));

    // assert
    expect(result, Right(tUser));
    verify(repository.register(
        firstName: tFirstName,
        lastName: tLastName,
        email: tEmail,
        password: tPassword,
        dateOfBirth: tDateOfBirth));
    verifyNoMoreInteractions(repository);
  });

  test('should return a failure when password is too short', () async {
    // arrange
    const tShortPassword = '123';

    // act
    final result = await usecase(RegisterParams(
        firstName: tFirstName,
        lastName: tLastName,
        email: tEmail,
        password: tShortPassword,
        dateOfBirth: tDateOfBirth));

    // assert
    expect(result, Left(AuthFailure.passwordTooShort()));
    verifyNever(repository.register(
        firstName: tFirstName,
        lastName: tLastName,
        email: tEmail,
        password: tShortPassword,
        dateOfBirth: tDateOfBirth));
  });
}
