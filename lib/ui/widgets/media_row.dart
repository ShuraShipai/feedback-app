import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;

import '../../core/app_theme.dart';

/// One attachment: 44pt thumbnail, file name, and a red remove control.
class MediaRow extends StatelessWidget {
  const MediaRow({required this.file, required this.onRemove, super.key});

  final XFile file;
  final VoidCallback onRemove;

  static const _videoExtensions = ['.mov', '.mp4', '.m4v', '.avi'];

  bool get _isVideo =>
      _videoExtensions.contains(p.extension(file.path).toLowerCase());

  /// Picker results arrive with names like `image_picker_9116122D-F14F-4C1E`,
  /// which mean nothing to a person. Anything that looks like one of those is
  /// shown as Photo or Video instead.
  String get _label {
    final base = p.basenameWithoutExtension(file.name).trim();
    final looksTemporary =
        base.isEmpty ||
        base.toLowerCase().startsWith('image_picker') ||
        base.toLowerCase().startsWith('scaled_') ||
        RegExp(r'^[0-9A-Fa-f_\-]+$').hasMatch(base);
    if (looksTemporary) return _isVideo ? 'Video' : 'Photo';
    return base;
  }

  @override
  Widget build(BuildContext context) {
    final isVideo = _isVideo;

    return SizedBox(
      height: 60,
      child: Row(
        children: [
          const SizedBox(width: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: SizedBox(
              width: 44,
              height: 44,
              child: isVideo
                  ? const ColoredBox(
                      color: Color(0xFFEFF0F3),
                      child: Icon(
                        CupertinoIcons.play_fill,
                        size: 18,
                        color: AppTheme.secondaryLabel,
                      ),
                    )
                  : Image.file(
                      File(file.path),
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          const ColoredBox(
                            color: Color(0xFFEFF0F3),
                            child: Icon(
                              CupertinoIcons.photo,
                              size: 18,
                              color: AppTheme.secondaryLabel,
                            ),
                          ),
                    ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              _label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTheme.body,
            ),
          ),
          CupertinoButton(
            padding: EdgeInsets.zero,
            minimumSize: const Size(44, 44),
            onPressed: () {
              HapticFeedback.selectionClick();
              onRemove();
            },
            child: const Icon(
              CupertinoIcons.delete,
              size: 20,
              color: AppTheme.destructive,
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
    );
  }
}
