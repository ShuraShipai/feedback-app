import 'package:flutter/cupertino.dart';

import '../../core/app_theme.dart';

/// A plain text navigation-bar action with a 44pt tap target.
class BarAction extends StatelessWidget {
  const BarAction({required this.label, required this.onPressed, super.key});

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => CupertinoButton(
    padding: EdgeInsets.zero,
    minimumSize: const Size(44, 44),
    pressedOpacity: 0.4,
    alignment: Alignment.centerRight,
    onPressed: onPressed,
    child: Text(label, style: AppTheme.body.copyWith(color: AppTheme.tint)),
  );
}
