import 'package:equatable/equatable.dart';

enum ExportStatus { idle, authenticating, shared, cancelled, failure }

class ExportState extends Equatable {
  const ExportState({this.status = ExportStatus.idle, this.message});

  final ExportStatus status;
  final String? message;

  @override
  List<Object?> get props => [status, message];
}
