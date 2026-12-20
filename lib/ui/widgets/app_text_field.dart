import 'package:flutter/material.dart';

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

  @override
  Widget build(BuildContext context) => TextFormField(
    initialValue: initialValue,
    onChanged: onChanged,
    validator: validator,
    keyboardType: keyboardType,
    maxLines: maxLines,
    textCapitalization: textCapitalization,
    decoration: InputDecoration(labelText: label, hintText: hint),
  );
}
