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

  @override
  Widget build(BuildContext context) {
    final extension = p.extension(file.path).toLowerCase();
    final isVideo = const ['.mov', '.mp4', '.m4v', '.avi'].contains(extension);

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
              file.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTheme.body,
            ),
          ),
          CupertinoButton(
            padding: EdgeInsets.zero,
            minimumSize: const Size(0, 44),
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
