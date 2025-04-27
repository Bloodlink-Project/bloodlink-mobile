import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/usecase.dart';
import '../entities/user.dart';
import '../repositories/auth_repository.dart';

class Register implements UseCase<User, RegisterParams> {
  final AuthRepository repository;

  const Register(this.repository);

  @override
  Future<Either<Failure, User>> call(RegisterParams params) async {
    if (params.password.length < 6) {
      return Left(AuthFailure.passwordTooShort());
    }

    return await repository.register(
        firstName: params.firstName,
        lastName: params.lastName,
        dateOfBirth: params.dateOfBirth,
        email: params.email,
        password: params.password);
  }
}

class RegisterParams extends Equatable {
  final String firstName;
  final String lastName;
  final String email;
  final String password;
  final DateTime dateOfBirth;

  const RegisterParams(
      {required this.firstName,
      required this.lastName,
      required this.dateOfBirth,
      required this.email,
      required this.password});

  @override
  List<Object?> get props =>
      [firstName, lastName, dateOfBirth, email, password];
}
