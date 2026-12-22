import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/app_theme.dart';
import '../../logic/export/export_bloc.dart';
import '../../logic/export/export_event.dart';
import '../../logic/export/export_state.dart';

/// Navigation-bar share button. Runs the biometric gate, then the share sheet,
/// and reports the outcome in a Cupertino alert.
class ExportActionButton extends StatelessWidget {
  const ExportActionButton({super.key});

  @override
  Widget build(BuildContext context) => BlocConsumer<ExportBloc, ExportState>(
    listenWhen: (previous, current) => previous.status != current.status,
    listener: (context, state) {
      final finished =
          state.status == ExportStatus.shared ||
          state.status == ExportStatus.failure;
      if (finished) {
        _showResult(
          context,
          state.status == ExportStatus.failure,
          state.message ?? 'Export complete.',
        );
        context.read<ExportBloc>().add(const ExportMessageCleared());
      }
    },
    builder: (context, state) => GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: state.status == ExportStatus.authenticating
          ? null
          : () => context.read<ExportBloc>().add(const ExportRequested()),
      child: Container(
        alignment: Alignment.center,
        constraints: const BoxConstraints(minWidth: 44, minHeight: 44),
        padding: const EdgeInsets.only(right: 8),
        child: state.status == ExportStatus.authenticating
            ? const CupertinoActivityIndicator(radius: 8)
            : const Icon(
                CupertinoIcons.share,
                size: 22,
                color: AppTheme.tint,
              ),
      ),
    ),
  );

  void _showResult(BuildContext context, bool isError, String message) {
    showCupertinoDialog<void>(
      context: context,
      builder: (dialogContext) => CupertinoAlertDialog(
        title: Text(isError ? 'Export failed' : 'Export ready'),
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
