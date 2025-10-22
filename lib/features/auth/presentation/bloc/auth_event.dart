part of 'auth_bloc.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object> get props => [];
}

class AuthCheckRequested extends AuthEvent {}

class SignInEmailPasswordRequested extends AuthEvent {
  final String email;
  final String password;

  const SignInEmailPasswordRequested({
    required this.email,
    required this.password,
  });

  @override
  List<Object> get props => [email, password];
}

class SignUpEmailPasswordRequested extends AuthEvent {
  final String name;
  final String email;
  final String password;
  final String confirmPassword;

  const SignUpEmailPasswordRequested({
    required this.name,
    required this.email,
    required this.password,
    required this.confirmPassword,
  });

  @override
  List<Object> get props => [name, email, password, confirmPassword];
}

class SignOutRequested extends AuthEvent {}
