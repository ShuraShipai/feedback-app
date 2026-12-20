import 'package:flutter/material.dart';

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
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'STEP 0$step OF 03',
              style: const TextStyle(
                color: Color(0xFF387D65),
                fontSize: 11,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.2,
              ),
            ),
            const Spacer(),
            Text(
              '$step / 3',
              style: const TextStyle(color: Color(0xFF84948C), fontSize: 12),
            ),
          ],
        ),
        const SizedBox(height: 10),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: step / 3,
            minHeight: 4,
            backgroundColor: const Color(0xFFDDE8E0),
            color: const Color(0xFF2D785E),
          ),
        ),
        const SizedBox(height: 28),
        Text(title, style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 10),
        Text(subtitle, style: Theme.of(context).textTheme.bodyMedium),
      ],
    );
  }
}
