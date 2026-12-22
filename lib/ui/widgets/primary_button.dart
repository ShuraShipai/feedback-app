import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';

import '../../core/app_theme.dart';

/// The one filled action button: 50pt tall, 14pt corners, the system tint, and
/// a light haptic on press.
class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    required this.label,
    required this.onPressed,
    this.loading = false,
    this.icon,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool loading;
  final IconData? icon;

  @override
  Widget build(BuildContext context) => CupertinoButton(
    padding: EdgeInsets.zero,
    borderRadius: BorderRadius.circular(AppTheme.buttonRadius),
    color: AppTheme.tint,
    disabledColor: AppTheme.tint.withValues(alpha: 0.4),
    minimumSize: Size.fromHeight(AppTheme.buttonHeight),
    onPressed: loading
        ? null
        : () {
            HapticFeedback.lightImpact();
            onPressed?.call();
          },
    child: SizedBox(
      height: AppTheme.buttonHeight,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (loading)
            const CupertinoActivityIndicator(
              radius: 9,
              color: CupertinoColors.white,
            )
          else ...[
            if (icon != null) ...[
              Icon(icon, size: 20, color: CupertinoColors.white),
              const SizedBox(width: 8),
            ],
            Text(
              label,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
                color: CupertinoColors.white,
              ),
            ),
          ],
        ],
      ),
    ),
  );
}
