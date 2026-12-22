import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/app_theme.dart';
import '../../logic/auth/auth_bloc.dart';
import '../../logic/auth/auth_event.dart';
import '../../logic/auth/auth_state.dart';
import '../../logic/feedback/feedback_bloc.dart';
import '../../logic/feedback/feedback_event.dart';
import '../../logic/feedback/feedback_state.dart';
import '../widgets/app_text_field.dart';
import '../widgets/bar_action.dart';
import '../widgets/export_action_button.dart';
import '../widgets/flow_header.dart';
import '../widgets/ios_section.dart';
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
  Widget build(BuildContext context) => CupertinoPageScaffold(
    backgroundColor: AppTheme.canvas,
    navigationBar: CupertinoNavigationBar(
      middle: const SizedBox.shrink(),
      backgroundColor: AppTheme.canvas,
      border: const Border(
        bottom: BorderSide(color: AppTheme.separator, width: 0.5),
      ),
      trailing: const ExportActionButton(),
    ),
    child: Material(
      type: MaterialType.transparency,
      child: BlocBuilder<FeedbackBloc, FeedbackState>(
        builder: (context, state) => Form(
          key: _formKey,
          child: ListView(
            physics: const BouncingScrollPhysics(),
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: EdgeInsets.fromLTRB(
              16,
              8,
              16,
              24 + MediaQuery.viewPaddingOf(context).bottom,
            ),
            children: [
              const FlowHeader(
                step: 1,
                title: 'New feedback',
                subtitle: 'Who are we hearing from?',
              ),
              const SizedBox(height: 28),
              IosSection(
                header: 'Reporter',
                footer:
                    'These go into the CSV export so you can follow up after the session.',
                children: [
                  AppTextField(
                    label: 'Name',
                    hint: 'Alex Morgan',
                    initialValue: state.draft.name,
                    keyboardType: TextInputType.name,
                    autofillHints: const [AutofillHints.name],
                    textCapitalization: TextCapitalization.words,
                    onChanged: (value) => _update(context, state, name: value),
                    validator: (value) =>
                        value == null || value.trim().length < 2
                        ? 'Enter their name'
                        : null,
                  ),
                  AppTextField(
                    label: 'Email',
                    hint: 'alex@example.com',
                    initialValue: state.draft.email,
                    keyboardType: TextInputType.emailAddress,
                    autofillHints: const [AutofillHints.email],
                    textCapitalization: TextCapitalization.none,
                    onChanged: (value) => _update(context, state, email: value),
                    validator: (value) =>
                        value == null ||
                            !value.contains('@') ||
                            !value.contains('.')
                        ? 'Enter a valid email'
                        : null,
                  ),
                  AppTextField(
                    label: 'Contact',
                    hint: '+91 98765 43210',
                    initialValue: state.draft.phone,
                    keyboardType: TextInputType.phone,
                    autofillHints: const [AutofillHints.telephoneNumber],
                    textCapitalization: TextCapitalization.none,
                    textInputAction: TextInputAction.done,
                    onChanged: (value) => _update(context, state, phone: value),
                    validator: (value) =>
                        value == null || value.trim().length < 7
                        ? 'Enter a contact number'
                        : null,
                  ),
                ],
              ),
              const SizedBox(height: 24),
              PrimaryButton(
                label: 'Continue',
                onPressed: () {
                  if (!_formKey.currentState!.validate()) return;
                  HapticFeedback.mediumImpact();
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const BugDescriptionScreen(),
                    ),
                  );
                },
              ),
              const SizedBox(height: 14),
              BlocBuilder<AuthBloc, AuthState>(
                builder: (context, auth) => Text(
                  'Signed in as ${auth.ownerEmail}',
                  textAlign: TextAlign.center,
                  style: AppTheme.caption,
                ),
              ),
              const SizedBox(height: 10),
              Center(
                child: BarAction(
                  label: 'Sign out',
                  onPressed: () => _signOut(context),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );

  void _signOut(BuildContext context) {
    HapticFeedback.selectionClick();
    try {
      context.read<FeedbackBloc>().add(const FeedbackDraftCleared());
      context.read<AuthBloc>().add(const AuthSignOutRequested());
    } catch (error) {
      _showSignOutError(context, '$error');
    }
  }

  void _showSignOutError(BuildContext context, String message) {
    showCupertinoDialog<void>(
      context: context,
      builder: (dialogContext) => CupertinoAlertDialog(
        title: const Text('Could not sign out'),
        content: Text(message),
        actions: [
          CupertinoDialogAction(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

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
