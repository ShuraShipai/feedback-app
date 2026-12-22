import 'package:flutter/cupertino.dart';

import '../../core/app_theme.dart';

/// A plain text navigation-bar action with a 44pt tap target.
class BarAction extends StatelessWidget {
  const BarAction({required this.label, required this.onPressed, super.key});

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => GestureDetector(
    behavior: HitTestBehavior.opaque,
    onTap: onPressed,
    child: Container(
      alignment: Alignment.center,
      constraints: const BoxConstraints(minWidth: 44, minHeight: 44),
      padding: const EdgeInsets.only(left: 8),
      child: Text(label, style: AppTheme.body.copyWith(color: AppTheme.tint)),
    ),
  );
}
