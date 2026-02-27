import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:echo_trace/core/theme.dart';
import 'package:echo_trace/features/splash/splash_screen.dart';

void main() {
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
