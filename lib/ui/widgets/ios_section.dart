import 'package:flutter/cupertino.dart';

import '../../core/app_theme.dart';

/// An iOS inset grouped section: a quiet header, one white card with 10pt
/// corners, 0.5pt separators inset to the text, and an optional footer.
class IosSection extends StatelessWidget {
  const IosSection({
    required this.children,
    this.header,
    this.footer,
    this.separatorIndent = AppTheme.margin,
    super.key,
  });

  final List<Widget> children;
  final String? header;
  final String? footer;
  final double separatorIndent;

  @override
  Widget build(BuildContext context) {
    final rows = <Widget>[];
    for (var i = 0; i < children.length; i++) {
      if (i > 0) {
        rows.add(
          Container(
            height: 0.5,
            margin: EdgeInsets.only(left: separatorIndent),
            color: AppTheme.separator,
          ),
        );
      }
      rows.add(children[i]);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (header != null)
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 0, 4, 7),
            child: Text(header!.toUpperCase(), style: AppTheme.sectionHeader),
          ),
        DecoratedBox(
          decoration: BoxDecoration(
            color: AppTheme.card,
            borderRadius: BorderRadius.circular(AppTheme.sectionRadius),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppTheme.sectionRadius),
            child: Column(children: rows),
          ),
        ),
        if (footer != null)
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 7, 4, 0),
            child: Text(footer!, style: AppTheme.footnote),
          ),
      ],
    );
  }
}
