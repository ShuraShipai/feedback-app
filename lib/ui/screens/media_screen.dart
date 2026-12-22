import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import '../../core/app_theme.dart';
import '../../logic/auth/auth_bloc.dart';
import '../../logic/auth/auth_state.dart';
import '../../logic/feedback/feedback_bloc.dart';
import '../../logic/feedback/feedback_event.dart';
import '../../logic/feedback/feedback_state.dart';
import '../widgets/flow_header.dart';
import '../widgets/ios_section.dart';
import '../widgets/nav_back_button.dart';
import '../widgets/media_row.dart';
import '../widgets/picker_tile.dart';
import '../widgets/primary_button.dart';
import 'thank_you_screen.dart';

class MediaScreen extends StatefulWidget {
  const MediaScreen({super.key});

  @override
  State<MediaScreen> createState() => _MediaScreenState();
}

class _MediaScreenState extends State<MediaScreen> {
  String? _pickerError;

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
      child: BlocConsumer<FeedbackBloc, FeedbackState>(
        listenWhen: (previous, current) => previous.status != current.status,
        listener: (context, state) {
          if (state.status == FeedbackStatus.saved) {
            HapticFeedback.mediumImpact();
            Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const ThankYouScreen()),
            );
          }
          if (state.status == FeedbackStatus.failure) {
            _showAlert('Could not save', state.message ?? 'Please try again.');
          }
        },
        builder: (context, state) => ListView(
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
              step: 3,
              title: 'Attachments',
              subtitle: 'Photos or a video make the report easier to follow.',
            ),
            const SizedBox(height: 28),
            IosSection(
              header: 'Add',
              separatorIndent: 56,
              children: [
                PickerTile(
                  icon: CupertinoIcons.photo_on_rectangle,
                  title: 'Photos',
                  subtitle: 'Choose one or more from the library',
                  onTap: _pickPhotos,
                ),
                PickerTile(
                  icon: CupertinoIcons.videocam,
                  title: 'Video',
                  subtitle: 'Choose a clip from the library',
                  onTap: _pickVideo,
                ),
              ],
            ),
            if (state.draft.media.isNotEmpty) ...[
              const SizedBox(height: 24),
              IosSection(
                header: 'Attached · ${state.draft.media.length}',
                children: state.draft.media
                    .map(
                      (file) => MediaRow(
                        file: file,
                        onRemove: () => context.read<FeedbackBloc>().add(
                          MediaRemoved(file.path),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ],
            if (_pickerError != null) ...[
              const SizedBox(height: 16),
              Text(
                _pickerError!,
                style: AppTheme.footnote.copyWith(color: AppTheme.destructive),
              ),
            ],
            const SizedBox(height: 24),
            BlocBuilder<AuthBloc, AuthState>(
              builder: (context, auth) => PrimaryButton(
                label: 'Save feedback',
                loading: state.status == FeedbackStatus.saving,
                onPressed: () => context.read<FeedbackBloc>().add(
                  FeedbackSubmitted(
                    auth.ownerName.isEmpty
                        ? auth.ownerEmail
                        : '${auth.ownerName} · ${auth.ownerEmail}',
                  ),
                ),
              ),
            ),
            const SizedBox(height: 14),
            const Text(
              'Saved privately on this device',
              textAlign: TextAlign.center,
              style: AppTheme.caption,
            ),
          ],
        ),
      ),
    ),
  );

  Future<void> _pickPhotos() async {
    try {
      final picker = ImagePicker();
      final files = <XFile>[];
      if (Platform.isIOS) {
        final version = (await DeviceInfoPlugin().iosInfo).systemVersion;
        final major = int.tryParse(version.split('.').first) ?? 0;
        if (major < 14) {
          final image = await picker.pickImage(
            source: ImageSource.gallery,
            imageQuality: 90,
          );
          if (image != null) files.add(image);
        } else {
          files.addAll(await picker.pickMultiImage(imageQuality: 90));
        }
      } else {
        files.addAll(await picker.pickMultiImage(imageQuality: 90));
      }
      if (!mounted || files.isEmpty) return;
      setState(() => _pickerError = null);
      context.read<FeedbackBloc>().add(MediaAdded(files));
    } catch (error) {
      if (mounted) {
        setState(() => _pickerError = 'Could not open the library. $error');
      }
    }
  }

  Future<void> _pickVideo() async {
    try {
      final file = await ImagePicker().pickVideo(source: ImageSource.gallery);
      if (!mounted || file == null) return;
      setState(() => _pickerError = null);
      context.read<FeedbackBloc>().add(MediaAdded([file]));
    } catch (error) {
      if (mounted) {
        setState(() => _pickerError = 'Could not open the library. $error');
      }
    }
  }

  void _showAlert(String title, String message) {
    showCupertinoDialog<void>(
      context: context,
      builder: (dialogContext) => CupertinoAlertDialog(
        title: Text(title),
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
}
