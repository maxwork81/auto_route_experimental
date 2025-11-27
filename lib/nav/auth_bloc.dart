import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'auth_service.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthService authService;
  AuthBloc(this.authService) : super(AuthInitial()) {

    on<AuthInitializeEvent>((event, emit) async {
      emit(AuthLoading());
      await Future.delayed(Duration(milliseconds: 300));
      final isLogin = await authService.isLoggedIn;
      if (isLogin) {
        emit(AuthAuthenticatedState());
      } else {
        emit(AuthUnauthenticatedState());
      }
    });

    on<AuthLoginRequested>((event, emit) {
      emit(AuthLoading());
    });
    
    on<AuthAuthenticated>((event, emit) {
      emit(AuthAuthenticatedState());
    });
    
    on<AuthBlocked>((event, emit) {
      emit(AuthBlockedState());
    });
    
    on<AuthUnauthenticated>((event, emit) {
      emit(AuthUnauthenticatedState());
    });

    add(AuthInitializeEvent());
  }
}