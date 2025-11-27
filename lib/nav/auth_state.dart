part of 'auth_bloc.dart';

sealed class AuthState extends Equatable {}

class AuthInitial extends AuthState {
  @override
  List<Object?> get props => [];
}

class AuthLoading extends AuthState {
  @override
  List<Object?> get props => [];
}

class AuthAuthenticatedState extends AuthState {
  @override
  List<Object?> get props => [];
}

class AuthBlockedState extends AuthState {
  @override
  List<Object?> get props => [];
}

class AuthUnauthenticatedState extends AuthState {
  @override
  List<Object?> get props => [];
}

// enum Status {
//   unauth,
//   auth,
//   blocked
// }

// final class AuthState extends Equatable {
//   final Status? status;

//   const AuthState({this.status});
  
//   @override
//   List<Object?> get props => [status];
// }