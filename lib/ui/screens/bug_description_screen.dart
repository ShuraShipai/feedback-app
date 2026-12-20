import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../logic/feedback/feedback_bloc.dart';
import '../../logic/feedback/feedback_event.dart';
import '../../logic/feedback/feedback_state.dart';
import '../widgets/app_text_field.dart';
import '../widgets/flow_header.dart';
import '../widgets/primary_button.dart';
import 'media_screen.dart';

class BugDescriptionScreen extends StatefulWidget {
  const BugDescriptionScreen({super.key});

  @override
  State<BugDescriptionScreen> createState() => _BugDescriptionScreenState();
}

class _BugDescriptionScreenState extends State<BugDescriptionScreen> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      leading: IconButton(
        tooltip: 'Back',
        onPressed: () => Navigator.of(context).pop(),
        icon: const Icon(Icons.arrow_back_rounded),
      ),
      title: const Text('New feedback'),
    ),
    body: BlocBuilder<FeedbackBloc, FeedbackState>(
      builder: (context, state) => SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 22, 24, 30),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const FlowHeader(
                      step: 2,
                      title: 'What happened?',
                      subtitle:
                          'Give the issue a clear title and describe what the person experienced.',
                    ),
                    const SizedBox(height: 27),
                    AppTextField(
                      label: 'Bug or issue title',
                      hint: 'e.g. Checkout button does not respond',
                      initialValue: state.draft.title,
                      textCapitalization: TextCapitalization.sentences,
                      onChanged: (value) =>
                          _update(context, state, title: value),
                      validator: (value) =>
                          value == null || value.trim().isEmpty
                          ? 'Add a short issue title'
                          : null,
                    ),
                    const SizedBox(height: 15),
                    AppTextField(
                      label: 'Description',
                      hint: 'What were they doing, and what happened instead?',
                      initialValue: state.draft.description,
                      maxLines: 7,
                      onChanged: (value) =>
                          _update(context, state, description: value),
                      validator: (value) =>
                          value == null || value.trim().length < 10
                          ? 'Add a little more detail'
                          : null,
                    ),
                    const SizedBox(height: 25),
                    PrimaryButton(
                      label: 'Add photos or video',
                      onPressed: () {
                        if (!_formKey.currentState!.validate()) return;
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => const MediaScreen(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 14),
                    const Center(
                      child: Text(
                        'You can continue without attaching media.',
                        style: TextStyle(
                          fontSize: 12,
                          color: Color(0xFF84948C),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );

  void _update(
    BuildContext context,
    FeedbackState state, {
    String? title,
    String? description,
  }) {
    context.read<FeedbackBloc>().add(
      IssueChanged(
        title: title ?? state.draft.title,
        description: description ?? state.draft.description,
      ),
    );
  }
}
