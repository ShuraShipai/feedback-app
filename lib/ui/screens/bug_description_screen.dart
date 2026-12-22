import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/app_theme.dart';
import '../../logic/feedback/feedback_bloc.dart';
import '../../logic/feedback/feedback_event.dart';
import '../../logic/feedback/feedback_state.dart';
import '../widgets/app_text_field.dart';
import '../widgets/flow_header.dart';
import '../widgets/ios_section.dart';
import '../widgets/nav_back_button.dart';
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
  Widget build(BuildContext context) => CupertinoPageScaffold(
    backgroundColor: AppTheme.canvas,
    navigationBar: CupertinoNavigationBar(
      leading: const NavBackButton(),
      middle: const SizedBox.shrink(),
      backgroundColor: AppTheme.canvas,
      border: const Border(
        bottom: BorderSide(color: AppTheme.separator, width: 0.5),
      ),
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
                step: 2,
                title: 'The issue',
                subtitle: 'What happened, in their words.',
              ),
              const SizedBox(height: 28),
              IosSection(
                header: 'Issue',
                children: [
                  AppTextField(
                    label: 'Title',
                    hint: 'Checkout button stuck',
                    initialValue: state.draft.title,
                    textCapitalization: TextCapitalization.sentences,
                    onChanged: (value) => _update(context, state, title: value),
                    validator: (value) => value == null || value.trim().isEmpty
                        ? 'Add a short issue title'
                        : null,
                  ),
                  AppTextField(
                    label: 'Description',
                    hint: 'What were they doing, and what happened instead?',
                    initialValue: state.draft.description,
                    maxLines: 4,
                    stacked: true,
                    textCapitalization: TextCapitalization.sentences,
                    textInputAction: TextInputAction.newline,
                    onChanged: (value) =>
                        _update(context, state, description: value),
                    validator: (value) =>
                        value == null || value.trim().length < 10
                        ? 'Add a little more detail'
                        : null,
                  ),
                ],
              ),
              const SizedBox(height: 24),
              PrimaryButton(
                label: 'Add photos or video',
                onPressed: () {
                  if (!_formKey.currentState!.validate()) return;
                  HapticFeedback.mediumImpact();
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(builder: (_) => const MediaScreen()),
                  );
                },
              ),
              const SizedBox(height: 14),
              const Text(
                'You can continue without attaching media.',
                textAlign: TextAlign.center,
                style: AppTheme.caption,
              ),
            ],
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
