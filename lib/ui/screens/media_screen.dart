import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import '../../logic/auth/auth_bloc.dart';
import '../../logic/auth/auth_state.dart';
import '../../logic/feedback/feedback_bloc.dart';
import '../../logic/feedback/feedback_event.dart';
import '../../logic/feedback/feedback_state.dart';
import '../widgets/flow_header.dart';
import '../widgets/media_row.dart';
import '../widgets/picker_tile.dart';
import '../widgets/primary_button.dart';
import 'thank_you_screen.dart';

class MediaScreen extends StatelessWidget {
  const MediaScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      leading: IconButton(
        tooltip: 'Back',
        onPressed: () => Navigator.of(context).pop(),
        icon: const Icon(Icons.arrow_back_rounded),
      ),
      title: const Text('Attachments'),
    ),
    body: BlocConsumer<FeedbackBloc, FeedbackState>(
      listenWhen: (previous, current) => previous.status != current.status,
      listener: (context, state) {
        if (state.status == FeedbackStatus.saved) {
          Navigator.of(context).push(
            MaterialPageRoute<void>(builder: (_) => const ThankYouScreen()),
          );
        }
        if (state.status == FeedbackStatus.failure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message ?? 'Could not save feedback.'),
            ),
          );
        }
      },
      builder: (context, state) => SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 22, 24, 30),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const FlowHeader(
                    step: 3,
                    title: 'Show us what\nyou saw.',
                    subtitle:
                        'Attach photos or a video from the library to make the report easier to understand.',
                  ),
                  const SizedBox(height: 24),
                  PickerTile(
                    icon: Icons.add_photo_alternate_outlined,
                    title: 'Choose photos',
                    subtitle: 'Select images from the library',
                    onTap: () => _pickPhotos(context),
                  ),
                  const SizedBox(height: 11),
                  PickerTile(
                    icon: Icons.video_library_outlined,
                    title: 'Choose a video',
                    subtitle: 'Select a clip from the library',
                    onTap: () => _pickVideo(context),
                  ),
                  if (state.draft.media.isNotEmpty) ...[
                    const SizedBox(height: 22),
                    Text(
                      'ATTACHED  ·  ${state.draft.media.length}',
                      style: const TextStyle(
                        color: Color(0xFF387D65),
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1,
                      ),
                    ),
                    const SizedBox(height: 10),
                    ...state.draft.media.map(
                      (file) => MediaRow(
                        file: file,
                        onRemove: () => context.read<FeedbackBloc>().add(
                          MediaRemoved(file.path),
                        ),
                      ),
                    ),
                  ],
                  const SizedBox(height: 24),
                  if (state.status == FeedbackStatus.failure &&
                      state.message != null) ...[
                    Text(
                      state.message!,
                      style: const TextStyle(color: Color(0xFFB44339)),
                    ),
                    const SizedBox(height: 12),
                  ],
                  BlocBuilder<AuthBloc, AuthState>(
                    builder: (context, auth) => PrimaryButton(
                      label: 'Save feedback',
                      icon: Icons.check_rounded,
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
                  const Center(
                    child: Text(
                      'Saved privately to this device',
                      style: TextStyle(fontSize: 12, color: Color(0xFF84948C)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );

  Future<void> _pickPhotos(BuildContext context) async {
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
      if (!context.mounted || files.isEmpty) return;
      context.read<FeedbackBloc>().add(MediaAdded(files));
    } catch (error) {
      if (context.mounted) _showPickerError(context, error);
    }
  }

  Future<void> _pickVideo(BuildContext context) async {
    try {
      final file = await ImagePicker().pickVideo(source: ImageSource.gallery);
      if (!context.mounted || file == null) return;
      context.read<FeedbackBloc>().add(MediaAdded([file]));
    } catch (error) {
      if (context.mounted) _showPickerError(context, error);
    }
  }

  void _showPickerError(BuildContext context, Object error) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Could not open the library. $error')),
    );
  }
}
