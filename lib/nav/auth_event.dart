part of 'auth_bloc.dart';

abstract class AuthEvent extends Equatable {}

class AuthInitializeEvent extends AuthEvent {
  @override
  List<Object?> get props => [];
}

class AuthLoginRequested extends AuthEvent {
  @override
  List<Object?> get props => [];
}

class AuthAuthenticated extends AuthEvent {
  @override
  List<Object?> get props => [];
}

class AuthBlocked extends AuthEvent {
  @override
  List<Object?> get props => [];
}

class AuthUnauthenticated extends AuthEvent {
  @override
  List<Object?> get props => [];
}