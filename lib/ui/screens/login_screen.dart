import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../logic/auth/auth_bloc.dart';
import '../../logic/auth/auth_event.dart';
import '../../logic/auth/auth_state.dart';
import '../widgets/primary_button.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(26, 30, 26, 32),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 440),
            child: BlocBuilder<AuthBloc, AuthState>(
              builder: (context, state) => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 58,
                    height: 58,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE0EEE5),
                      borderRadius: BorderRadius.circular(19),
                    ),
                    child: const Icon(
                      Icons.forum_outlined,
                      color: Color(0xFF226B55),
                      size: 29,
                    ),
                  ),
                  const SizedBox(height: 38),
                  Text(
                    'Good feedback\nbuilds better things.',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontSize: 36,
                      height: 1.1,
                    ),
                  ),
                  const SizedBox(height: 15),
                  const Text(
                    'Sign in to collect thoughtful, useful feedback right from your device.',
                    style: TextStyle(fontSize: 15, height: 1.55),
                  ),
                  const SizedBox(height: 32),
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: const Color(0xFFE3EBE5)),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.lock_outline, color: Color(0xFF387D65)),
                        SizedBox(width: 13),
                        Expanded(
                          child: Text(
                            'Your entries stay on this device. Exporting needs device authentication.',
                            style: TextStyle(fontSize: 13, height: 1.4),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 29),
                  PrimaryButton(
                    label: 'Continue with Google',
                    icon: Icons.account_circle_outlined,
                    loading: state.status == AuthStatus.submitting,
                    onPressed: () => context.read<AuthBloc>().add(
                      const AuthGoogleSignInRequested(),
                    ),
                  ),
                  if (state.message != null) ...[
                    const SizedBox(height: 14),
                    Text(
                      state.message!,
                      style: const TextStyle(color: Color(0xFFB44339)),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );
}
