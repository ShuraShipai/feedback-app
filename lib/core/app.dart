import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../logic/auth/auth_bloc.dart';
import '../logic/auth/auth_state.dart';
import '../ui/screens/login_screen.dart';
import '../ui/screens/user_details_screen.dart';
import 'app_theme.dart';

/// Root of the app. The signed-in and signed-out screens are swapped by
/// watching the auth bloc directly and moving the navigator, so the switch
/// cannot be missed by a rebuild that does not happen.
class FeedbackApp extends StatefulWidget {
  const FeedbackApp({super.key});

  @override
  State<FeedbackApp> createState() => _FeedbackAppState();
}

class _FeedbackAppState extends State<FeedbackApp> {
  final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();
  StreamSubscription<AuthState>? _subscription;
  AuthStatus _shown = AuthStatus.loading;

  @override
  void initState() {
    super.initState();
    final auth = context.read<AuthBloc>();
    _shown = _target(auth.state.status) ?? _shown;
    _subscription = auth.stream.listen((state) {
      final next = _target(state.status);
      if (next == null || next == _shown) return;
      _shown = next;
      _go(next);
    });
  }

  /// Only these two states decide which screen is on top. Loading, submitting
  /// and failure all leave the current screen where it is.
  AuthStatus? _target(AuthStatus status) {
    switch (status) {
      case AuthStatus.authenticated:
        return AuthStatus.authenticated;
      case AuthStatus.signedOut:
        return AuthStatus.signedOut;
      case AuthStatus.loading:
      case AuthStatus.submitting:
      case AuthStatus.failure:
        return null;
    }
  }

  void _go(AuthStatus target) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final navigator = _navigatorKey.currentState;
      if (navigator == null) return;
      navigator.pushAndRemoveUntil(
        CupertinoPageRoute<void>(
          builder: (_) => target == AuthStatus.authenticated
              ? const UserDetailsScreen()
              : const LoginScreen(),
        ),
        (route) => false,
      );
    });
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => CupertinoTheme(
    data: AppTheme.cupertino,
    child: MaterialApp(
      navigatorKey: _navigatorKey,
      title: 'Fieldnote',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      // Cupertino screens have no Material surface, so Flutter's fallback text
      // style leaks a yellow underline onto every Text. This clears it.
      builder: (context, child) => DefaultTextStyle(
        style: AppTheme.body.copyWith(decoration: TextDecoration.none),
        child: child!,
      ),
      home: _shown == AuthStatus.authenticated
          ? const UserDetailsScreen()
          : const LoginScreen(),
    ),
  );
}
