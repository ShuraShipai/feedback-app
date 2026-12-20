import 'package:equatable/equatable.dart';

enum AuthStatus { loading, signedOut, authenticated, submitting, failure }

class AuthState extends Equatable {
  const AuthState({
    this.status = AuthStatus.loading,
    this.ownerName = '',
    this.ownerEmail = '',
    this.message,
  });

  final AuthStatus status;
  final String ownerName;
  final String ownerEmail;
  final String? message;

  AuthState copyWith({
    AuthStatus? status,
    String? ownerName,
    String? ownerEmail,
    String? message,
  }) => AuthState(
    status: status ?? this.status,
    ownerName: ownerName ?? this.ownerName,
    ownerEmail: ownerEmail ?? this.ownerEmail,
    message: message,
  );

  @override
  List<Object?> get props => [status, ownerName, ownerEmail, message];
}
