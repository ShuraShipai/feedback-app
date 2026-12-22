import 'package:flutter/cupertino.dart';

import '../../core/app_theme.dart';

/// The top of every step screen: large title, one line of context, and a
/// three-part step bar.
class FlowHeader extends StatelessWidget {
  const FlowHeader({
    required this.step,
    required this.title,
    required this.subtitle,
    super.key,
  });

  final int step;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(title, style: AppTheme.largeTitle),
      const SizedBox(height: 6),
      Text(subtitle, style: AppTheme.subhead),
      const SizedBox(height: 20),
      Row(
        children: [
          for (var i = 1; i <= 3; i++) ...[
            if (i > 1) const SizedBox(width: 4),
            Expanded(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 280),
                curve: Curves.easeOut,
                height: 3,
                decoration: BoxDecoration(
                  color: i <= step
                      ? AppTheme.tint
                      : AppTheme.separator.withValues(alpha: 0.55),
                  borderRadius: BorderRadius.circular(1.5),
                ),
              ),
            ),
          ],
        ],
      ),
      const SizedBox(height: 6),
      Text('Step $step of 3', style: AppTheme.caption),
    ],
  );
}
