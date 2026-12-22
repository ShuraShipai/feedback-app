import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/app_theme.dart';
import '../../logic/auth/auth_bloc.dart';
import '../../logic/auth/auth_event.dart';
import '../../logic/auth/auth_state.dart';
import '../widgets/primary_button.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) => CupertinoPageScaffold(
    backgroundColor: AppTheme.canvas,
    child: SafeArea(
      child: BlocBuilder<AuthBloc, AuthState>(
        builder: (context, state) => TweenAnimationBuilder<double>(
          tween: Tween<double>(begin: 0, end: 1),
          duration: const Duration(milliseconds: 480),
          curve: Curves.easeOutCubic,
          builder: (context, value, child) => Opacity(
            opacity: value,
            child: Transform.translate(
              offset: Offset(0, (1 - value) * 8),
              child: child,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
            child: Column(
              children: [
                const Spacer(flex: 5),
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    color: AppTheme.brand,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(
                    CupertinoIcons.chat_bubble_2_fill,
                    size: 34,
                    color: CupertinoColors.white,
                  ),
                ),
                const SizedBox(height: 22),
                const Text(
                  'Fieldnote',
                  textAlign: TextAlign.center,
                  style: AppTheme.largeTitle,
                ),
                const SizedBox(height: 8),
                const Text(
                  'Good feedback builds better things.\nEntries stay on this device.',
                  textAlign: TextAlign.center,
                  style: AppTheme.subhead,
                ),
                const Spacer(flex: 6),
                if (state.message != null) ...[
                  Text(
                    state.message!,
                    textAlign: TextAlign.center,
                    style: AppTheme.footnote.copyWith(
                      color: AppTheme.destructive,
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
                SizedBox(
                  width: double.infinity,
                  child: PrimaryButton(
                    label: 'Continue with Google',
                    loading: state.status == AuthStatus.submitting,
                    onPressed: () => context.read<AuthBloc>().add(
                      const AuthGoogleSignInRequested(),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                const Text(
                  'Exporting the CSV asks for Face ID or your passcode.',
                  textAlign: TextAlign.center,
                  style: AppTheme.footnote,
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}
