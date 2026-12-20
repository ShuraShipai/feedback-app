import 'package:equatable/equatable.dart';
import 'package:image_picker/image_picker.dart';

enum FeedbackStatus { editing, saving, saved, failure }

class FeedbackDraft extends Equatable {
  const FeedbackDraft({
    this.name = '',
    this.email = '',
    this.phone = '',
    this.title = '',
    this.description = '',
    this.media = const [],
  });

  final String name;
  final String email;
  final String phone;
  final String title;
  final String description;
  final List<XFile> media;

  FeedbackDraft copyWith({
    String? name,
    String? email,
    String? phone,
    String? title,
    String? description,
    List<XFile>? media,
  }) => FeedbackDraft(
    name: name ?? this.name,
    email: email ?? this.email,
    phone: phone ?? this.phone,
    title: title ?? this.title,
    description: description ?? this.description,
    media: media ?? this.media,
  );

  @override
  List<Object?> get props => [
    name,
    email,
    phone,
    title,
    description,
    media.map((file) => file.path).toList(),
  ];
}

class FeedbackState extends Equatable {
  const FeedbackState({
    this.draft = const FeedbackDraft(),
    this.status = FeedbackStatus.editing,
    this.message,
  });

  final FeedbackDraft draft;
  final FeedbackStatus status;
  final String? message;

  FeedbackState copyWith({
    FeedbackDraft? draft,
    FeedbackStatus? status,
    String? message,
  }) => FeedbackState(
    draft: draft ?? this.draft,
    status: status ?? this.status,
    message: message,
  );

  @override
  List<Object?> get props => [draft, status, message];
}
