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
  Widget build(BuildContext context) => MaterialApp(
    title: 'Fieldnote',
    debugShowCheckedModeBanner: false,
    theme: AppTheme.light,
    home: BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        if (state.status == AuthStatus.loading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        if (state.status == AuthStatus.authenticated) {
          return const UserDetailsScreen();
        }
        return const LoginScreen();
      },
    ),
  );
}
