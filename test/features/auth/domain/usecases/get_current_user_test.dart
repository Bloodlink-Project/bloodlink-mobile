import 'package:bloodlink/features/auth/domain/entities/gender.dart';
import 'package:dartz/dartz.dart';
import 'package:bloodlink/core/usecase.dart';
import 'package:bloodlink/features/auth/domain/entities/user.dart';
import 'package:bloodlink/features/auth/domain/repositories/auth_repository.dart';
import 'package:bloodlink/features/auth/domain/usecases/get_current_user.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'get_current_user_test.mocks.dart';

@GenerateMocks([AuthRepository])
void main() {
  late GetCurrentUser useCase;
  late MockAuthRepository mockAuthRepository;

  setUp(() {
    mockAuthRepository = MockAuthRepository();
    useCase = GetCurrentUser(mockAuthRepository);
  });

  var user = User(
      id: 'cab1e0c4-3f8d-4a2b-9f5e-6a7c8d9e1f2',
      firstName: 'Abebe',
      lastName: 'Kebede',
      phoneNumber: '1234567890',
      dateOfBirth: DateTime(2000, 1, 1),
      email: 'abebe@gmail.com',
      gender: Gender.male,
      isActive: true,
      userToken: '');

  test('should get the current user from the repository', () async {
    // Arrange
    when(mockAuthRepository.getCurrentUser())
        .thenAnswer((_) async => Right(user));

    // Act
    final result = await useCase(NoParams());

    // Assert
    expect(result, Right(user));
    verify(mockAuthRepository.getCurrentUser());
    verifyNoMoreInteractions(mockAuthRepository);
  });
}
