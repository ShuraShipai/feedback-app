import 'dart:convert';

class FeedbackEntry {
  const FeedbackEntry({
    required this.deviceOwner,
    required this.userName,
    required this.userEmail,
    required this.userPhone,
    required this.bugTitle,
    required this.userDevice,
    required this.description,
    required this.mediaLinks,
    required this.createdAt,
    this.id,
  });

  final int? id;
  final String deviceOwner;
  final String userName;
  final String userEmail;
  final String userPhone;
  final String bugTitle;
  final String userDevice;
  final String description;
  final List<String> mediaLinks;
  final String createdAt;

  String get userDetails => '$userName, $userEmail, $userPhone';

  Map<String, Object?> toMap() => {
    'device_owner': deviceOwner,
    'user_name': userName,
    'user_email': userEmail,
    'user_phone': userPhone,
    'bug_title': bugTitle,
    'user_device': userDevice,
    'description': description,
    'media_links': jsonEncode(mediaLinks),
    'created_at': createdAt,
  };

  factory FeedbackEntry.fromMap(Map<String, Object?> map) => FeedbackEntry(
    id: map['id'] as int?,
    deviceOwner: map['device_owner'] as String,
    userName: map['user_name'] as String,
    userEmail: map['user_email'] as String,
    userPhone: map['user_phone'] as String,
    bugTitle: map['bug_title'] as String,
    userDevice: map['user_device'] as String,
    description: map['description'] as String,
    mediaLinks: List<String>.from(jsonDecode(map['media_links'] as String)),
    createdAt: map['created_at'] as String,
  );
}
