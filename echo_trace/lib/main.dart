import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:echo_trace/core/theme.dart';
import 'package:echo_trace/features/splash/splash_screen.dart';

import 'package:firebase_core/firebase_core.dart';
// import 'package:echo_trace/firebase_options.dart'; // Uncomment after running flutterfire configure

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // try {
  //   await Firebase.initializeApp(
  //     options: DefaultFirebaseOptions.currentPlatform,
  //   );
  // } catch (e) {
  //   debugPrint("Firebase initialization failed: $e");
  //   // If flutterfire configure hasn't been run yet, this will fail.
  // }

  runApp(
    const ProviderScope(
      child: EchoTraceApp(),
    ),
  );
}

class EchoTraceApp extends StatelessWidget {
  const EchoTraceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Echo-Trace',
      theme: AppTheme.darkTheme,
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(),
    );
  }
}
