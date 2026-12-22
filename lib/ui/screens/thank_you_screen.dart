import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/app_theme.dart';
import '../../logic/feedback/feedback_bloc.dart';
import '../../logic/feedback/feedback_event.dart';
import '../widgets/primary_button.dart';
import 'user_details_screen.dart';

class ThankYouScreen extends StatelessWidget {
  const ThankYouScreen({super.key});

  @override
  Widget build(BuildContext context) => CupertinoPageScaffold(
    backgroundColor: AppTheme.canvas,
    child: SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
        child: Column(
          children: [
            const Spacer(flex: 4),
            TweenAnimationBuilder<double>(
              tween: Tween<double>(begin: 0.9, end: 1),
              duration: const Duration(milliseconds: 420),
              curve: Curves.easeOutBack,
              builder: (context, value, child) => Transform.scale(
                scale: value,
                child: Opacity(
                  opacity: value.clamp(0.0, 1.0).toDouble(),
                  child: child,
                ),
              ),
              child: Container(
                width: 76,
                height: 76,
                decoration: const BoxDecoration(
                  color: AppTheme.success,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  CupertinoIcons.checkmark_alt,
                  size: 38,
                  color: CupertinoColors.white,
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Feedback saved',
              textAlign: TextAlign.center,
              style: AppTheme.title2,
            ),
            const SizedBox(height: 8),
            const Text(
              'It is on this device and ready for the owner to review.',
              textAlign: TextAlign.center,
              style: AppTheme.subhead,
            ),
            const Spacer(flex: 5),
            SizedBox(
              width: double.infinity,
              child: PrimaryButton(
                label: 'Collect another response',
                onPressed: () {
                  HapticFeedback.mediumImpact();
                  context.read<FeedbackBloc>().add(
                    const FeedbackDraftCleared(),
                  );
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute<void>(
                      builder: (_) => const UserDetailsScreen(),
                    ),
                    (route) => false,
                  );
                },
              ),
            ),
            const SizedBox(height: 14),
            const Text(
              'Ready for the next person.',
              textAlign: TextAlign.center,
              style: AppTheme.footnote,
            ),
          ],
        ),
      ),
    ),
  );
}
