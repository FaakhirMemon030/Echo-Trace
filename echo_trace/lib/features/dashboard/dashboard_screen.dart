import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:echo_trace/core/theme.dart';
import 'package:echo_trace/features/chat/chat_screen.dart';
import 'dart:math' as math;

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> with TickerProviderStateMixin {
  late AnimationController _mapAnimationController;
  late AnimationController _sosAnimationController;
  final List<Offset> _peerNodes = [];
  bool _isSOSActive = false;

  @override
  void initState() {
    super.initState();
    _mapAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();

    _sosAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    // Generate some random peer nodes for visualization
    final random = math.Random();
    for (int i = 0; i < 8; i++) {
      _peerNodes.add(Offset(
        random.nextDouble(),
        random.nextDouble(),
      ));
    }
  }

  void _triggerSOS() {
    setState(() {
      _isSOSActive = true;
    });
    _sosAnimationController.forward(from: 0).then((_) {
      setState(() {
        _isSOSActive = false;
      });
    });
  }

  @override
  void dispose() {
    _mapAnimationController.dispose();
    _sosAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // The Ghost Map Canvas
          Positioned.fill(
            child: AnimatedBuilder(
              animation: Listenable.merge([_mapAnimationController, _sosAnimationController]),
              builder: (context, child) {
                return CustomPaint(
                  painter: GhostMapPainter(
                    peerNodes: _peerNodes,
                    animationValue: _mapAnimationController.value,
                    sosValue: _sosAnimationController.value,
                    isSOSActive: _isSOSActive,
                  ),
                );
              },
            ),
          ),
          
          // Header Stats
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "GHOST MAP",
                        style: Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 18),
                      ),
                      Text(
                        "ACTIVE NODES: 14",
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(fontSize: 10, color: AppColors.phosphorGreen),
                      ),
                    ],
                  ),
                  GestureDetector(
                    onTap: () {
                       Navigator.push(context, MaterialPageRoute(builder: (context) => const ChatScreen(peerAlias: "SilentHawk")));
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.phosphorGreen, width: 0.5),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.wifi_tethering, color: AppColors.phosphorGreen, size: 14),
                          const SizedBox(width: 8),
                          Text(
                            "STRONG",
                            style: Theme.of(context).textTheme.labelLarge?.copyWith(fontSize: 10, color: AppColors.phosphorGreen),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          // SOS Button
          Positioned(
            bottom: 48,
            left: 0,
            right: 0,
            child: Center(
              child: GestureDetector(
                onTap: _triggerSOS,
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: AppColors.sosRed.withOpacity(0.1),
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.sosRed, width: 2),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.sosRed.withOpacity(0.3),
                        blurRadius: 20,
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                  child: Center(
                    child: Text(
                      "SOS",
                      style: Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 16, color: AppColors.sosRed),
                    ),
                  ),
                ).animate(onPlay: (c) => c.repeat()).scale(
                  begin: const Offset(1, 1),
                  end: const Offset(1.1, 1.1),
                  duration: 1.seconds,
                  curve: Curves.easeInOut,
                ).then().scale(
                  begin: const Offset(1.1, 1.1),
                  end: const Offset(1, 1),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class GhostMapPainter extends CustomPainter {
  final List<Offset> peerNodes;
  final double animationValue;
  final double sosValue;
  final bool isSOSActive;

  GhostMapPainter({
    required this.peerNodes, 
    required this.animationValue,
    this.sosValue = 0,
    this.isSOSActive = false,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    
    // Draw SOS Shockwave
    if (isSOSActive) {
      final sosPaint = Paint()
        ..color = AppColors.sosRed.withOpacity(1.0 - sosValue)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4;
      canvas.drawCircle(center, size.width * 1.5 * sosValue, sosPaint);
      
      final glowPaint = Paint()
        ..color = AppColors.sosRed.withOpacity(0.2 * (1.0 - sosValue))
        ..style = PaintingStyle.fill;
      canvas.drawCircle(center, size.width * 1.5 * sosValue, glowPaint);
    }

    final paint = Paint()
      ..color = AppColors.electricBlue.withOpacity(0.3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.5;

    // Draw grid lines
    for (double i = 0; i < size.width; i += 50) {
      canvas.drawLine(Offset(i, 0), Offset(i, size.height), paint);
    }
    for (double i = 0; i < size.height; i += 50) {
      canvas.drawLine(Offset(0, i), Offset(size.width, i), paint);
    }

    // Draw connections (Hop lines)
    final connectionPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    for (var node in peerNodes) {
      final nodePos = Offset(node.dx * size.width, node.dy * size.height);
      
      // Animated electric arc logic
      final distance = (nodePos - center).distance;
      if (distance < 300) {
        final opacity = (1.0 - (distance / 300)).clamp(0.0, 1.0);
        connectionPaint.shader = LinearGradient(
          colors: [
            AppColors.electricBlue.withOpacity(opacity),
            Colors.transparent,
          ],
          begin: Alignment.center,
          end: Alignment(node.dx * 2 - 1, node.dy * 2 - 1),
        ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));
        
        canvas.drawLine(center, nodePos, connectionPaint);
      }
      
      // Draw Peer Node
      final nodePaint = Paint()
        ..color = AppColors.electricBlue.withOpacity(0.8)
        ..style = PaintingStyle.fill;
      
      canvas.drawCircle(nodePos, 4, nodePaint);
      canvas.drawCircle(nodePos, 8 + math.sin(animationValue * math.pi * 2) * 4, 
          nodePaint..color = AppColors.electricBlue.withOpacity(0.2));
    }

    // Draw User Node (Center)
    final userPaint = Paint()
      ..color = AppColors.electricBlue
      ..style = PaintingStyle.fill;
    
    canvas.drawCircle(center, 6, userPaint);
    
    // Scanning Pulse
    final pulsePaint = Paint()
      ..color = AppColors.electricBlue.withOpacity(1.0 - animationValue)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    canvas.drawCircle(center, size.width * animationValue, pulsePaint);
  }

  @override
  bool shouldRepaint(covariant GhostMapPainter oldDelegate) => 
      oldDelegate.animationValue != animationValue;
}
