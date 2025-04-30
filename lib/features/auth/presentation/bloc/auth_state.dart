part of 'auth_bloc.dart';

sealed class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object> get props => [];
}

class AuthInitial extends AuthState {
  const AuthInitial();
}

class AuthLoadInProgress extends AuthState {
  const AuthLoadInProgress();
}

class AuthLoadSuccess extends AuthState {
  final User user;

  const AuthLoadSuccess(this.user);

  @override
  List<Object> get props => [user];
}

class AuthLoadFailure extends AuthState {
  final String message;

  const AuthLoadFailure(this.message);

  @override
  List<Object> get props => [message];
}

class AuthLogoutSuccess extends AuthState {
  const AuthLogoutSuccess();
}

class AuthLogoutFailure extends AuthState {
  final String message;

  const AuthLogoutFailure(
    this.message,
  );

  @override
  List<Object> get props => [message];
}

class AuthRegisterSuccess extends AuthState {
  final User user;

  const AuthRegisterSuccess(this.user);

  @override
  List<Object> get props => [user];
}

class AuthRegisterFailure extends AuthState {
  final String message;

  const AuthRegisterFailure(
    this.message,
  );

  @override
  List<Object> get props => [message];
}

class AuthLoginSuccess extends AuthState {
  final User user;
  const AuthLoginSuccess(this.user);

  @override
  List<Object> get props => [user];
}

class AuthLoginInProgress extends AuthState {
  const AuthLoginInProgress();
}

class AuthRegisterInProgress extends AuthState {
  const AuthRegisterInProgress();
}

class AuthLogoutInProgress extends AuthState {
  const AuthLogoutInProgress();
}

class AuthLoginFailure extends AuthState {
  final String message;

  const AuthLoginFailure(this.message);

  @override
  List<Object> get props => [message];
}
