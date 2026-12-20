import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../logic/export/export_bloc.dart';
import '../../logic/export/export_event.dart';
import '../../logic/export/export_state.dart';

class ExportActionButton extends StatelessWidget {
  const ExportActionButton({super.key});

  @override
  Widget build(BuildContext context) => BlocConsumer<ExportBloc, ExportState>(
    listenWhen: (previous, current) => previous.status != current.status,
    listener: (context, state) {
      if (state.status == ExportStatus.shared ||
          state.status == ExportStatus.failure) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(state.message ?? 'Export complete.')),
        );
      }
      if (state.status != ExportStatus.authenticating) {
        context.read<ExportBloc>().add(const ExportMessageCleared());
      }
    },
    builder: (context, state) => IconButton(
      tooltip: 'Export feedback',
      onPressed: state.status == ExportStatus.authenticating
          ? null
          : () => context.read<ExportBloc>().add(const ExportRequested()),
      icon: state.status == ExportStatus.authenticating
          ? const SizedBox.square(
              dimension: 18,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : const Icon(Icons.ios_share_rounded),
    ),
  );
}
