import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../repositories/auth_repository.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository repository;

  AuthBloc(this.repository) : super(AuthInitial()) {
    on<CheckAuthStatus>(_checkStatus);
    on<SignUpRequested>(_signUp);
    on<SignInRequested>(_signIn);
    on<LogoutRequested>(_logout);
  }

  void _checkStatus(
    CheckAuthStatus event,
    Emitter<AuthState> emit,
  ) {
    if (repository.currentUser != null) {
      emit(Authenticated());
    } else {
      emit(Unauthenticated());
    }
  }

  Future<void> _signUp(
    SignUpRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());

    try {
      await repository.signUp(
        email: event.email,
        password: event.password,
      );

      emit(Authenticated());
    } on FirebaseAuthException catch (e) {
      emit(
        AuthError(
          e.message ?? 'Failed to create account',
        ),
      );
    } catch (e) {
      emit(
        const AuthError(
          'Something went wrong',
        ),
      );
    }
  }

  Future<void> _signIn(
    SignInRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());

    try {
      await repository.signIn(
        email: event.email,
        password: event.password,
      );

      emit(Authenticated());
    } on FirebaseAuthException catch (e) {
      emit(
        AuthError(
          e.message ?? 'Failed to sign in',
        ),
      );
    } catch (e) {
      emit(
        const AuthError(
          'Something went wrong',
        ),
      );
    }
  }

  Future<void> _logout(
    LogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    await repository.logout();

    emit(Unauthenticated());
  }
}