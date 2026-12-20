import 'package:local_auth/local_auth.dart';

class BiometricService {
  BiometricService(this._auth);

  final LocalAuthentication _auth;

  // biometricOnly stays false so the system may offer the device passcode.
  Future<bool> authenticateForExport() => _auth.authenticate(
    localizedReason: 'Authenticate to export the feedback file.',
    biometricOnly: false,
    persistAcrossBackgrounding: true,
  );
}
