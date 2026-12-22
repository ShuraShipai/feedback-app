import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';

import '../../core/app_theme.dart';

/// A row that opens a picker: tinted glyph tile, title, subtitle, chevron.
class PickerTile extends StatelessWidget {
  const PickerTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    super.key,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => GestureDetector(
    behavior: HitTestBehavior.opaque,
    onTap: () {
      HapticFeedback.selectionClick();
      onTap();
    },
    child: ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 56),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 9, 12, 9),
        child: Row(
          children: [
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: AppTheme.tint.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(7),
              ),
              child: Icon(icon, size: 17, color: AppTheme.tint),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(title, style: AppTheme.body),
                  const SizedBox(height: 1),
                  Text(subtitle, style: AppTheme.footnote),
                ],
              ),
            ),
            const Icon(
              CupertinoIcons.chevron_forward,
              size: 15,
              color: AppTheme.tertiaryLabel,
            ),
            const SizedBox(width: 4),
          ],
        ),
      ),
    ),
  );
}
