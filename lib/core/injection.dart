import 'package:device_info_plus/device_info_plus.dart';
import 'package:get_it/get_it.dart';
import 'package:local_auth/local_auth.dart';

import '../data/database/app_database.dart';
import '../data/database/feedback_dao.dart';
import '../data/services/auth_service.dart';
import '../data/services/biometric_service.dart';
import '../data/services/export_service.dart';
import '../data/services/media_storage_service.dart';
import 'device_info_service.dart';

final getIt = GetIt.instance;

Future<void> configureDependencies() async {
  getIt.registerLazySingleton(() => AppDatabase());
  getIt.registerLazySingleton(() => FeedbackDao(getIt<AppDatabase>()));
  getIt.registerLazySingleton(() => AuthService());
  getIt.registerLazySingleton(() => BiometricService(LocalAuthentication()));
  getIt.registerLazySingleton(() => MediaStorageService());
  getIt.registerLazySingleton(() => DeviceInfoService(DeviceInfoPlugin()));
  getIt.registerLazySingleton(
    () => ExportService(getIt<FeedbackDao>(), getIt<BiometricService>()),
  );
  try {
    await getIt<AuthService>().initialize();
  } catch (_) {
    // Sign-in retries initialization on the first tap. A failure here must not
    // leave the app stuck on the splash screen with no explanation.
  }
}
