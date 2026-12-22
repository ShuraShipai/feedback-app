import 'package:flutter/cupertino.dart';

import '../../core/app_theme.dart';

/// The iOS back control: a chevron with a short label, sized to a 44pt target.
/// Written out rather than using CupertinoNavigationBarBackButton, which
/// asserts when the route it sits in is rebuilt before it can be popped.
class NavBackButton extends StatelessWidget {
  const NavBackButton({this.label = 'Back', super.key});

  final String label;

  @override
  Widget build(BuildContext context) => CupertinoButton(
    padding: EdgeInsets.zero,
    minimumSize: const Size(44, 44),
    pressedOpacity: 0.4,
    alignment: Alignment.centerLeft,
    onPressed: () => Navigator.of(context).maybePop(),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(CupertinoIcons.back, size: 22, color: AppTheme.tint),
        const SizedBox(width: 4),
        Text(label, style: AppTheme.body.copyWith(color: AppTheme.tint)),
      ],
    ),
  );
}
