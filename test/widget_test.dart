import 'package:feedback_app/ui/widgets/flow_header.dart';
import 'package:feedback_app/ui/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('feedback flow shows its step and invokes the primary action', (
    tester,
  ) async {
    var continued = false;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Column(
            children: [
              const FlowHeader(
                step: 2,
                title: 'What happened?',
                subtitle: 'Describe the issue.',
              ),
              PrimaryButton(
                label: 'Continue',
                onPressed: () => continued = true,
              ),
            ],
          ),
        ),
      ),
    );

    expect(find.text('STEP 02 OF 03'), findsOneWidget);
    expect(find.text('What happened?'), findsOneWidget);
    await tester.tap(find.text('Continue'));
    expect(continued, isTrue);
  });
}
