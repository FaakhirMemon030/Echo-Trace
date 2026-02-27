import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:echo_trace/core/theme.dart';
import 'package:echo_trace/features/onboarding/onboarding_screen.dart';
import 'dart:math' as math;

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();

    // Transition to onboarding after 2.5 seconds
    Future.delayed(const Duration(milliseconds: 3000), () {
      if (mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const OnboardingScreen()),
        );
      }
    });
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // City Outline Background (Subtle)
          Positioned.fill(
            child: Opacity(
              opacity: 0.1,
              child: CustomPaint(
                painter: CityOutlinePainter(),
              ),
            ).animate().fadeIn(duration: 1500.ms, delay: 500.ms),
          ),
          
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // The Echo Sphere
                CustomPaint(
                  size: const Size(120, 120),
                  painter: EchoSpherePainter(animationValue: _pulseController.value),
                )
                    .animate(onPlay: (controller) => controller.repeat())
                    .shimmer(duration: 2.seconds, color: AppColors.electricBlue.withOpacity(0.3))
                    .scale(begin: const Offset(0.8, 0.8), end: const Offset(1.0, 1.0), duration: 1.seconds, curve: Curves.easeInOut),
                
                const SizedBox(height: 48),
                
                // Branding
                Text(
                  "SNAP-MESH",
                  style: Theme.of(context).textTheme.displayLarge?.copyWith(
                    fontSize: 32,
                    letterSpacing: 6,
                    color: AppColors.neonYellow,
                  ),
                ).animate().fadeIn(duration: 1.seconds).moveY(begin: 20, end: 0),
                
                const SizedBox(height: 12),
                
                Text(
                  "The Invisible Messenger",
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: AppColors.neonYellow.withOpacity(0.6),
                    letterSpacing: 2,
                    fontWeight: FontWeight.w300,
                  ),
                ).animate().fadeIn(duration: 1.seconds, delay: 500.ms),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class EchoSpherePainter extends CustomPainter {
  final double animationValue;
  EchoSpherePainter({required this.animationValue});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    // Pulse Wave
    final pulsePaint = Paint()
      ..color = AppColors.neonYellow.withOpacity(1.0 - animationValue)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    
    canvas.drawCircle(center, radius * animationValue * 2, pulsePaint);

    // Core Sphere
    final gradient = RadialGradient(
      colors: [
        AppColors.neonYellow,
        AppColors.neonYellow.withOpacity(0.2),
        Colors.transparent,
      ],
      stops: const [0.0, 0.6, 1.0],
    );

    final spherePaint = Paint()
      ..shader = gradient.createShader(Rect.fromCircle(center: center, radius: radius / 2));
    
    canvas.drawCircle(center, radius / 2, spherePaint);
    
    // Digital Pulse Center
    final corePaint = Paint()..color = AppColors.neonYellow;
    canvas.drawCircle(center, 4, corePaint);
  }

  @override
  bool shouldRepaint(covariant EchoSpherePainter oldDelegate) => 
      oldDelegate.animationValue != animationValue;
}

class CityOutlinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.mutedGray
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    final path = Path();
    // Simple stylized city silhouette
    for (double i = 0; i < size.width; i += 40) {
      double height = 50 + (math.Random(i.toInt()).nextDouble() * 100);
      path.moveTo(i, size.height);
      path.lineTo(i, size.height - height);
      path.lineTo(i + 30, size.height - height);
      path.lineTo(i + 30, size.height);
    }
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRestoreState() => false;

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
