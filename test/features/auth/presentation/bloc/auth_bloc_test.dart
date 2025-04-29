import 'package:bloc_test/bloc_test.dart';
import 'package:bloodlink/core/error/failure.dart';
import 'package:bloodlink/core/usecase.dart';
import 'package:bloodlink/features/auth/domain/entities/user.dart';
import 'package:bloodlink/features/auth/domain/usecases/get_current_user.dart';
import 'package:bloodlink/features/auth/domain/usecases/login.dart';
import 'package:bloodlink/features/auth/domain/usecases/logout.dart';
import 'package:bloodlink/features/auth/domain/usecases/register.dart';
import 'package:bloodlink/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'auth_bloc_test.mocks.dart';

@GenerateMocks([Login, Logout, Register, GetCurrentUser])
void main() {
  late Login login;
  late Logout logout;
  late Register register;
  late GetCurrentUser getCurrentUser;
  late AuthBloc authBloc;

  setUp(() {
    login = MockLogin();
    logout = MockLogout();
    register = MockRegister();
    getCurrentUser = MockGetCurrentUser();
    authBloc = AuthBloc(
      login: login,
      logout: logout,
      register: register,
      getCurrentUser: getCurrentUser,
    );
  });

  test('initial state should be AuthInitial', () {
    expect(authBloc.state, const AuthInitial());
  });

  group('AuthBloc', () {
    const tEmail = 'test@test.com';
    const tPassword = 'password';
    const tFirstName = 'John';
    const tLastName = 'Doe';
    const tUser = User(
        id: '1',
        email: tEmail,
        firstName: tFirstName,
        lastName: tLastName,
        isActive: true);

    group('login', () {
      blocTest<AuthBloc, AuthState>(
        'emits [AuthLoginInProgress, AuthLoginSuccess, AuthLoadSuccess] when login is successful',
        build: () => authBloc,
        setUp: () => when(login(LoginParams(tEmail, tPassword)))
            .thenAnswer((_) async => const Right(tUser)),
        act: (bloc) => bloc
            .add(const AuthLoginRequested(email: tEmail, password: tPassword)),
        expect: () => [
          const AuthLoginInProgress(),
          const AuthLoginSuccess(tUser),
          const AuthLoadSuccess(tUser),
        ],
      );

      blocTest<AuthBloc, AuthState>(
        'emits [AuthLoginInProgress, AuthLoginFailure] when login fails',
        build: () => authBloc,
        setUp: () => when(login(LoginParams(tEmail, tPassword)))
            .thenAnswer((_) async => const Left(ServerFailure('Login failed'))),
        act: (bloc) => bloc
            .add(const AuthLoginRequested(email: tEmail, password: tPassword)),
        expect: () => [
          const AuthLoginInProgress(),
          const AuthLoginFailure('Login failed'),
        ],
      );
    });

    group('logout', () {
      blocTest<AuthBloc, AuthState>(
        'emits [AuthLogoutInProgress, AuthLogoutSuccess] when logout is successful',
        build: () => authBloc,
        setUp: () =>
            when(logout(NoParams())).thenAnswer((_) async => const Right(unit)),
        act: (bloc) => bloc.add(AuthLogoutRequested()),
        expect: () => [
          const AuthLogoutInProgress(),
          const AuthLogoutSuccess(),
        ],
      );

      blocTest<AuthBloc, AuthState>(
        'emits [AuthLogoutInProgress, AuthLogoutFailure] when logout fails',
        build: () => authBloc,
        setUp: () => when(logout(NoParams())).thenAnswer(
            (_) async => const Left(ServerFailure('Logout failed'))),
        act: (bloc) => bloc.add(AuthLogoutRequested()),
        expect: () => [
          const AuthLogoutInProgress(),
          const AuthLogoutFailure('Logout failed'),
        ],
      );
    });

    group('register', () {
      blocTest<AuthBloc, AuthState>(
        'emits [AuthRegisterInProgress, AuthRegisterSuccess, AuthLoadSuccess] when registration is successful',
        build: () => authBloc,
        setUp: () => when(register(RegisterParams(
          firstName: tFirstName,
          lastName: tLastName,
          email: tEmail,
          password: tPassword,
        ))).thenAnswer((_) async => const Right(tUser)),
        act: (bloc) => bloc.add(const AuthRegisterRequested(
          firstName: tFirstName,
          lastName: tLastName,
          email: tEmail,
          password: tPassword,
        )),
        expect: () => [
          const AuthRegisterInProgress(),
          const AuthRegisterSuccess(tUser),
          const AuthLoadSuccess(tUser),
        ],
      );

      blocTest<AuthBloc, AuthState>(
        'emits [AuthRegisterInProgress, AuthRegisterFailure] when registration fails',
        build: () => authBloc,
        setUp: () => when(register(RegisterParams(
          firstName: tFirstName,
          lastName: tLastName,
          email: tEmail,
          password: tPassword,
        ))).thenAnswer(
            (_) async => const Left(ServerFailure('Registration failed'))),
        act: (bloc) => bloc.add(const AuthRegisterRequested(
          firstName: tFirstName,
          lastName: tLastName,
          email: tEmail,
          password: tPassword,
        )),
        expect: () => [
          const AuthRegisterInProgress(),
          const AuthRegisterFailure('Registration failed'),
        ],
      );
    });

    group('getCurrentUser', () {
      blocTest<AuthBloc, AuthState>(
        'emits [AuthLoadInProgress, AuthLoadSuccess] when getCurrentUser is successful',
        build: () => authBloc,
        setUp: () => when(getCurrentUser(NoParams()))
            .thenAnswer((_) async => const Right(tUser)),
        act: (bloc) => bloc.add(const AuthLoadRequested()),
        expect: () => [
          const AuthLoadInProgress(),
          const AuthLoadSuccess(tUser),
        ],
      );

      blocTest<AuthBloc, AuthState>(
        'emits [AuthLoadInProgress, AuthLoadFailure] when getCurrentUser fails',
        build: () => authBloc,
        setUp: () => when(getCurrentUser(NoParams())).thenAnswer(
            (_) async => const Left(ServerFailure('Failed to load user'))),
        act: (bloc) => bloc.add(const AuthLoadRequested()),
        expect: () => [
          const AuthLoadInProgress(),
          const AuthLoadFailure('Failed to load user'),
        ],
      );
    });
  });
}
