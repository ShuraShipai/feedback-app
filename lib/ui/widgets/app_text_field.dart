import 'package:flutter/material.dart';

import '../../core/app_theme.dart';

/// One row of an inset grouped form: label on the left, editable value on the
/// right. Pass [stacked] for long text, where the label sits above the field.
class AppTextField extends StatelessWidget {
  const AppTextField({
    required this.label,
    required this.hint,
    required this.onChanged,
    this.initialValue,
    this.keyboardType,
    this.maxLines = 1,
    this.validator,
    this.textCapitalization = TextCapitalization.sentences,
    this.autofillHints,
    this.textInputAction = TextInputAction.next,
    this.stacked = false,
    super.key,
  });

  final String label;
  final String hint;
  final String? initialValue;
  final ValueChanged<String> onChanged;
  final TextInputType? keyboardType;
  final int maxLines;
  final String? Function(String?)? validator;
  final TextCapitalization textCapitalization;
  final Iterable<String>? autofillHints;
  final TextInputAction textInputAction;
  final bool stacked;

  @override
  Widget build(BuildContext context) {
    final field = TextFormField(
      initialValue: initialValue,
      onChanged: onChanged,
      validator: validator,
      keyboardType: keyboardType,
      maxLines: maxLines,
      textCapitalization: textCapitalization,
      autofillHints: autofillHints,
      textInputAction: textInputAction,
      // iOS: a tap anywhere outside the field puts the keyboard away.
      onTapOutside: (_) => FocusScope.of(context).unfocus(),
      style: AppTheme.body,
      cursorColor: AppTheme.tint,
      cursorWidth: 2,
      cursorRadius: const Radius.circular(1),
      decoration: InputDecoration(hintText: hint),
    );

    if (stacked) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(16, 11, 16, 13),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: AppTheme.footnote.copyWith(color: AppTheme.secondaryLabel),
            ),
            const SizedBox(height: 4),
            field,
          ],
        ),
      );
    }

    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: AppTheme.rowMinHeight),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 11, 16, 11),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              width: AppTheme.labelColumn,
              child: Text(label, style: AppTheme.body),
            ),
            Expanded(child: field),
          ],
        ),
      ),
    );
  }
}
