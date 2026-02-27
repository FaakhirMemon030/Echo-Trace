import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:echo_trace/core/theme.dart';
import 'package:echo_trace/services/crypto_service.dart';
import 'package:echo_trace/services/firebase_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:echo_trace/features/dashboard/dashboard_screen.dart';
import 'package:pointycastle/export.dart' hide State, Padding;

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final TextEditingController _aliasController = TextEditingController();
  bool _isGenerating = false;
  String _statusMessage = "GENERATING KEY...";

  void _handleJoin() async {
    if (_aliasController.text.isEmpty) return;

    setState(() {
      _isGenerating = true;
      _statusMessage = "GENERATING KEY...";
    });

    try {
      // 1. Generate Cryptographic Keys (in background)
      final keys = await CryptoService.generateKeyPairAsync();
      final publicKeyId = CryptoService.deriveUniqueId(keys.publicKey as RSAPublicKey);

      if (mounted) {
        setState(() {
          _statusMessage = "CONNECTING TO NETWORK...";
        });
      }

      // 2. Register with Firebase (Anonymous) with Timeout
      final firebaseService = FirebaseService();
      
      User? user;
      try {
        user = await firebaseService.signInAndSaveAlias(_aliasController.text, publicKeyId)
            .timeout(const Duration(seconds: 4));
      } catch (e) {
        debugPrint("Firebase registration timed out or failed: $e");
      }

      if (mounted) {
        if (user != null) {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (context) => const DashboardScreen()),
          );
        } else {
          // Fallback for demo/offline: Proceed even if Firebase fails
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Proceeding in Offline Mode.")),
          );
          await Future.delayed(const Duration(seconds: 1));
          if (mounted) {
             Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (context) => const DashboardScreen()),
            );
          }
        }
      }
    } catch (e) {
      debugPrint("Critical Error in Onboarding: $e");
      if (mounted) {
        setState(() {
          _isGenerating = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error: $e")),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "ZERO FRICTION",
              style: Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 24, color: AppColors.neonYellow),
            ).animate().fadeIn().moveX(begin: -20, end: 0),
            
            const SizedBox(height: 8),
            
            Text(
              "Enter your Snapchat Username to start.",
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: AppColors.ghostWhite.withOpacity(0.6)),
            ).animate().fadeIn(delay: 200.ms),
            
            const SizedBox(height: 48),
            
            TextField(
              controller: _aliasController,
              decoration: InputDecoration(
                hintText: "Snapchat Username (e.g., Ghost_User)",
                hintStyle: TextStyle(color: AppColors.ghostWhite.withOpacity(0.3)),
                filled: true,
                fillColor: AppColors.surface.withOpacity(0.5),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: AppColors.neonYellow.withOpacity(0.3)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: AppColors.neonYellow.withOpacity(0.1)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: AppColors.neonYellow),
                ),
              ),
              style: Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 18, letterSpacing: 1),
            ).animate().fadeIn(delay: 400.ms),
            
            const SizedBox(height: 64),
            
            if (_isGenerating)
              Center(
                child: Column(
                  children: [
                    const SizedBox(
                      width: 60,
                      height: 60,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: AppColors.neonYellow,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      _statusMessage,
                      style: Theme.of(context).textTheme.labelLarge,
                    ).animate(onPlay: (c) => c.repeat()).shimmer(),
                  ],
                ),
              )
            else
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _handleJoin,
                  child: const Padding(
                    padding: EdgeInsets.symmetric(vertical: 16.0),
                    child: Text("INITIALIZE NODE"),
                  ),
                ),
              ).animate().fadeIn(delay: 600.ms),
          ],
        ),
      ),
    );
  }
}
