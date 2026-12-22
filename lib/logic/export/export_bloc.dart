import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/services/export_service.dart';
import 'export_event.dart';
import 'export_state.dart';

class ExportBloc extends Bloc<ExportEvent, ExportState> {
  ExportBloc(this._service) : super(const ExportState()) {
    on<ExportRequested>((event, emit) async {
      emit(const ExportState(status: ExportStatus.authenticating));
      try {
        final shared = await _service.export();
        emit(
          ExportState(
            status: shared ? ExportStatus.shared : ExportStatus.cancelled,
            message: shared
                ? 'CSV and media are ready to share.'
                : 'Authentication was cancelled.',
          ),
        );
      } catch (error) {
        emit(
          ExportState(
            status: ExportStatus.failure,
            message: 'Export failed. ${error.toString()}',
          ),
        );
      }
    });
    on<ExportMessageCleared>((event, emit) => emit(const ExportState()));
  }

  final ExportService _service;
}
