import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../logic/auth/auth_bloc.dart';
import '../../logic/auth/auth_event.dart';
import '../../logic/auth/auth_state.dart';
import '../../logic/feedback/feedback_bloc.dart';
import '../../logic/feedback/feedback_event.dart';
import '../../logic/feedback/feedback_state.dart';
import '../widgets/app_text_field.dart';
import '../widgets/export_action_button.dart';
import '../widgets/flow_header.dart';
import '../widgets/primary_button.dart';
import 'bug_description_screen.dart';

class UserDetailsScreen extends StatefulWidget {
  const UserDetailsScreen({super.key});

  @override
  State<UserDetailsScreen> createState() => _UserDetailsScreenState();
}

class _UserDetailsScreenState extends State<UserDetailsScreen> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text(
        'Fieldnote',
        style: TextStyle(fontWeight: FontWeight.w700, letterSpacing: -0.3),
      ),
      actions: [
        const ExportActionButton(),
        IconButton(
          tooltip: 'Sign out',
          onPressed: () {
            context.read<FeedbackBloc>().add(const FeedbackDraftCleared());
            context.read<AuthBloc>().add(const AuthSignOutRequested());
          },
          icon: const Icon(Icons.logout_rounded),
        ),
        const SizedBox(width: 6),
      ],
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
                      step: 1,
                      title: 'Who are we\nhearing from?',
                      subtitle:
                          'A few details help us follow up and understand the context.',
                    ),
                    const SizedBox(height: 27),
                    AppTextField(
                      label: 'Full name',
                      hint: 'e.g. Alex Morgan',
                      initialValue: state.draft.name,
                      onChanged: (value) =>
                          _update(context, state, name: value),
                      validator: (value) =>
                          value == null || value.trim().length < 2
                          ? 'Enter their name'
                          : null,
                      textCapitalization: TextCapitalization.words,
                    ),
                    const SizedBox(height: 14),
                    AppTextField(
                      label: 'Email address',
                      hint: 'alex@example.com',
                      initialValue: state.draft.email,
                      keyboardType: TextInputType.emailAddress,
                      onChanged: (value) =>
                          _update(context, state, email: value),
                      validator: (value) =>
                          value == null || !value.contains('@')
                          ? 'Enter a valid email address'
                          : null,
                      textCapitalization: TextCapitalization.none,
                    ),
                    const SizedBox(height: 14),
                    AppTextField(
                      label: 'Contact number',
                      hint: '+1 555 0100',
                      initialValue: state.draft.phone,
                      keyboardType: TextInputType.phone,
                      onChanged: (value) =>
                          _update(context, state, phone: value),
                      validator: (value) =>
                          value == null || value.trim().length < 7
                          ? 'Enter a contact number'
                          : null,
                      textCapitalization: TextCapitalization.none,
                    ),
                    const SizedBox(height: 27),
                    PrimaryButton(
                      label: 'Continue to the issue',
                      onPressed: () {
                        if (!_formKey.currentState!.validate()) return;
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => const BugDescriptionScreen(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 17),
                    BlocBuilder<AuthBloc, AuthState>(
                      builder: (context, auth) => Center(
                        child: Text(
                          'Signed in as ${auth.ownerEmail}',
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFF84948C),
                          ),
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
    String? name,
    String? email,
    String? phone,
  }) {
    context.read<FeedbackBloc>().add(
      UserDetailsChanged(
        name: name ?? state.draft.name,
        email: email ?? state.draft.email,
        phone: phone ?? state.draft.phone,
      ),
    );
  }
}
