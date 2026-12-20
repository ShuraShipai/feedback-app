import 'package:equatable/equatable.dart';
import 'package:image_picker/image_picker.dart';

sealed class FeedbackEvent extends Equatable {
  const FeedbackEvent();
  @override
  List<Object?> get props => [];
}

class UserDetailsChanged extends FeedbackEvent {
  const UserDetailsChanged({
    required this.name,
    required this.email,
    required this.phone,
  });
  final String name;
  final String email;
  final String phone;
  @override
  List<Object?> get props => [name, email, phone];
}

class IssueChanged extends FeedbackEvent {
  const IssueChanged({required this.title, required this.description});
  final String title;
  final String description;
  @override
  List<Object?> get props => [title, description];
}

class MediaAdded extends FeedbackEvent {
  const MediaAdded(this.files);
  final List<XFile> files;
  @override
  List<Object?> get props => [files.map((file) => file.path).toList()];
}

class MediaRemoved extends FeedbackEvent {
  const MediaRemoved(this.path);
  final String path;
  @override
  List<Object?> get props => [path];
}

class FeedbackSubmitted extends FeedbackEvent {
  const FeedbackSubmitted(this.deviceOwner);
  final String deviceOwner;
  @override
  List<Object?> get props => [deviceOwner];
}

class FeedbackDraftCleared extends FeedbackEvent {
  const FeedbackDraftCleared();
}
