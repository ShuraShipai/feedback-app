import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/rendering.dart';

import 'core/app.dart';
import 'core/injection.dart';
import 'firebase_options.dart';
import 'logic/auth/auth_bloc.dart';
import 'logic/auth/auth_event.dart';
import 'logic/export/export_bloc.dart';
import 'logic/feedback/feedback_bloc.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  assert(() {
    // Clear a stale Inspector baseline overlay on debug app launches.
    debugPaintBaselinesEnabled = false;
    return true;
  }());
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await configureDependencies();
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => AuthBloc(getIt())..add(const AuthStarted()),
        ),
        BlocProvider(create: (_) => FeedbackBloc(getIt(), getIt(), getIt())),
        BlocProvider(create: (_) => ExportBloc(getIt())),
      ],
      child: const FeedbackApp(),
    ),
  );
}
