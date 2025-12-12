import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class Animated1xBetLogo extends StatelessWidget {
  final double size;
  final bool animate;
  
  const Animated1xBetLogo({
    super.key,
    this.size = 200,
    this.animate = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size * 0.6,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [
            Color(0xFF1E40AF), // Blue
            Color(0xFF3B82F6), // Light blue
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1E40AF).withOpacity(0.3),
            blurRadius: 20,
            spreadRadius: 5,
          ),
        ],
      ),
      child: Stack(
        children: [
          // Background pattern
          Positioned.fill(
            child: Opacity(
              opacity: 0.1,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: const RadialGradient(
                    colors: [Colors.white, Colors.transparent],
                    stops: [0.1, 0.9],
                  ),
                ),
              ),
            ),
          ),
          
          // Logo content
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // 1x text
                    const Text(
                      '1x',
                      style: TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        fontFamily: 'Inter',
                      ),
                    )
                        .animate(
                          onPlay: animate ? (controller) => controller.repeat() : null,
                        )
                        .scaleXY(
                          duration: 1500.ms,
                          begin: 1,
                          end: 1.1,
                          curve: Curves.easeInOut,
                        )
                        .then()
                        .scaleXY(
                          duration: 1500.ms,
                          begin: 1.1,
                          end: 1,
                          curve: Curves.easeInOut,
                        ),
                    
                    const SizedBox(width: 4),
                    
                    // Bet text
                    const Text(
                      'BET',
                      style: TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFFFD700), // Gold
                        fontFamily: 'Inter',
                      ),
                    )
                        .animate(
                          onPlay: animate ? (controller) => controller.repeat() : null,
                        )
                        .scaleXY(
                          duration: 1500.ms,
                          begin: 1,
                          end: 1.15,
                          curve: Curves.easeInOut,
                        )
                        .then()
                        .scaleXY(
                          duration: 1500.ms,
                          begin: 1.15,
                          end: 1,
                          curve: Curves.easeInOut,
                        )
                        .shimmer(
                          duration: 2000.ms,
                          curve: Curves.easeInOut,
                        ),
                  ],
                ),
                
                const SizedBox(height: 8),
                
                // Subtitle
                const Text(
                  'BETTING COMPANY',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: Colors.white70,
                    letterSpacing: 2,
                    fontFamily: 'Inter',
                  ),
                )
                    .animate()
                    .fadeIn(duration: 800.ms, delay: 500.ms)
                    .slideY(
                      duration: 800.ms,
                      begin: 0.3,
                      end: 0,
                      curve: Curves.easeOut,
                      delay: 500.ms,
                    ),
              ],
            ),
          ),
          
          // Glow effect
          if (animate)
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: RadialGradient(
                    colors: [
                      const Color(0xFF3B82F6).withOpacity(0.3),
                      Colors.transparent,
                    ],
                    stops: const [0.3, 1],
                  ),
                ),
              )
                  .animate(
                    onPlay: (controller) => controller.repeat(),
                  )
                  .scaleXY(
                    duration: 2000.ms,
                    begin: 0.8,
                    end: 1.2,
                    curve: Curves.easeInOut,
                  )
                  .fadeOut(
                    duration: 2000.ms,
                    curve: Curves.easeInOut,
                  ),
            ),
        ],
      ),
    )
        .animate()
        .fadeIn(duration: 600.ms)
        .scale(
          duration: 800.ms,
          begin: const Offset(0.8, 0.8),
          end: const Offset(1, 1),
          curve: Curves.easeOutBack,
        )
        .then()
        .custom(
          duration: 3000.ms,
          builder: (context, value, child) {
            return Transform(
              transform: Matrix4.identity()
                ..setEntry(3, 2, 0.001)
                ..rotateY(value * 0.1),
              alignment: Alignment.center,
              child: child,
            );
          },
        );
  }
}