import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../logic/auth/auth_bloc.dart';
import '../logic/auth/auth_state.dart';
import '../ui/screens/login_screen.dart';
import '../ui/screens/user_details_screen.dart';
import 'app_theme.dart';

class FeedbackApp extends StatelessWidget {
  const FeedbackApp({super.key});

  @override
  Widget build(BuildContext context) => CupertinoTheme(
    data: AppTheme.cupertino,
    child: MaterialApp(
      title: 'Fieldnote',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      // Cupertino screens have no Material surface, so Flutter's fallback
      // text style leaks a yellow underline onto every Text. This clears it.
      builder: (context, child) => DefaultTextStyle(
        style: AppTheme.body.copyWith(decoration: TextDecoration.none),
        child: child!,
      ),
      home: BlocBuilder<AuthBloc, AuthState>(
        builder: (context, state) {
          if (state.status == AuthStatus.loading) {
            return const _Splash(key: ValueKey('splash'));
          }
          return AnimatedSwitcher(
            duration: const Duration(milliseconds: 260),
            child: state.status == AuthStatus.authenticated
                ? const UserDetailsScreen(key: ValueKey('details'))
                : const LoginScreen(key: ValueKey('login')),
          );
        },
      ),
    ),
  );
}

class _Splash extends StatelessWidget {
  const _Splash({super.key});

  @override
  Widget build(BuildContext context) => const ColoredBox(
    color: AppTheme.canvas,
    child: Center(child: CupertinoActivityIndicator(radius: 13)),
  );
}
