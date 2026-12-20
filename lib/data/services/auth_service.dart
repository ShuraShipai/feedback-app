import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  final _firebase = FirebaseAuth.instance;
  final _google = GoogleSignIn.instance;

  User? get currentUser => _firebase.currentUser;
  Stream<User?> get authChanges => _firebase.authStateChanges();

  Future<void> initialize() => _google.initialize(
    serverClientId:
        '994999619653-br7ju15i609quiupqb79ke4vg829c6nd.apps.googleusercontent.com',
  );

  Future<UserCredential> signIn() async {
    final account = await _google.authenticate();
    final idToken = account.authentication.idToken;
    if (idToken == null) throw StateError('Google did not return an ID token.');
    return _firebase.signInWithCredential(
      GoogleAuthProvider.credential(idToken: idToken),
    );
  }

  Future<void> signOut() async {
    await _google.signOut();
    await _firebase.signOut();
  }
}
