import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  final _firebase = FirebaseAuth.instance;
  final _google = GoogleSignIn.instance;

  // The Web client ID of the Firebase project. The iOS client ID lives in
  // Info.plist (GIDClientID); this is what makes the ID token audience
  // acceptable to Firebase Auth.
  static const _webClientId =
      '994999619653-br7ju15i609quiupqb79ke4vg829c6nd.apps.googleusercontent.com';

  bool _initialized = false;

  User? get currentUser => _firebase.currentUser;
  Stream<User?> get authChanges => _firebase.authStateChanges();

  /// Safe to call more than once: the plugin must only be initialized once.
  Future<void> initialize() async {
    if (_initialized) return;
    await _google.initialize(serverClientId: _webClientId);
    _initialized = true;
  }

  Future<UserCredential> signIn() async {
    await initialize();
    final account = await _google.authenticate();
    final idToken = account.authentication.idToken;
    if (idToken == null) {
      throw StateError('Google did not return an ID token.');
    }
    return _firebase.signInWithCredential(
      GoogleAuthProvider.credential(idToken: idToken),
    );
  }

  Future<void> signOut() async {
    await _firebase.signOut();
    try {
      await _google.signOut();
    } catch (_) {
      // Firebase is the app session source; a Google cleanup failure must not
      // leave the owner signed in to the local feedback store.
    }
  }
}
