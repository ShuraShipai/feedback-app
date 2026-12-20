import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/services/auth_service.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc(this._service) : super(const AuthState()) {
    on<AuthStarted>((event, emit) {
      _subscription = _service.authChanges.listen(
        (user) => add(AuthSessionChanged(user)),
        onError: (Object error) =>
            add(AuthSessionChanged(_service.currentUser)),
      );
    });
    on<AuthSessionChanged>((event, emit) {
      final user = event.user;
      emit(
        AuthState(
          status: user == null
              ? AuthStatus.signedOut
              : AuthStatus.authenticated,
          ownerName: user?.displayName ?? '',
          ownerEmail: user?.email ?? '',
        ),
      );
    });
    on<AuthGoogleSignInRequested>((event, emit) async {
      emit(state.copyWith(status: AuthStatus.submitting));
      try {
        final credential = await _service.signIn();
        final user = credential.user;
        emit(
          AuthState(
            status: AuthStatus.authenticated,
            ownerName: user?.displayName ?? '',
            ownerEmail: user?.email ?? '',
          ),
        );
      } catch (error) {
        emit(AuthState(status: AuthStatus.failure, message: _message(error)));
      }
    });
    on<AuthSignOutRequested>((event, emit) async {
      await _service.signOut();
      emit(const AuthState(status: AuthStatus.signedOut));
    });
  }

  final AuthService _service;
  StreamSubscription? _subscription;

  String _message(Object error) =>
      error.toString().replaceFirst('Exception: ', '');

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
