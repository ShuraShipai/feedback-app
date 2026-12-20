import 'package:equatable/equatable.dart';

sealed class ExportEvent extends Equatable {
  const ExportEvent();
  @override
  List<Object?> get props => [];
}

class ExportRequested extends ExportEvent {
  const ExportRequested();
}

class ExportMessageCleared extends ExportEvent {
  const ExportMessageCleared();
}
