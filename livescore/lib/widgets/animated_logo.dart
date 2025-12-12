import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:livefeed/themes/app_theme.dart';

class AnimatedLogo extends StatelessWidget {
  final double size;
  final bool showText;
  
  const AnimatedLogo({
    super.key,
    this.size = 120,
    this.showText = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Logo animation
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const LinearGradient(
              colors: [
                AppTheme.primaryColor,
                AppTheme.secondaryColor,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                color: AppTheme.primaryColor.withOpacity(0.3),
                blurRadius: 20,
                spreadRadius: 5,
              ),
            ],
          ),
          child: Center(
            child: Icon(
              Icons.sports_soccer,
              size: size * 0.6,
              color: Colors.white,
            )
                .animate()
                .scale(
                  duration: 1000.ms,
                  begin: const Offset(0, 0),
                  end: const Offset(1, 1),
                  curve: Curves.elasticOut,
                )
                .then()
                .rotate(
                  duration: 2000.ms,
                  curve: Curves.easeInOut,
                )
                .then()
                .shake(
                  duration: 500.ms,
                  curve: Curves.easeInOut,
                ),
          ),
        )
            .animate()
            .fadeIn(duration: 500.ms)
            .scale(
              duration: 800.ms,
              begin: const Offset(0.5, 0.5),
              end: const Offset(1, 1),
              curve: Curves.easeOutBack,
            )
            .then()
            .custom(
              duration: 2000.ms,
              builder: (context, value, child) {
                return Transform.rotate(
                  angle: value * 2 * 3.14159,
                  child: child,
                );
              },
            ),
        
        if (showText) ...[
          const SizedBox(height: 24),
          // App name animation
          Text(
            'LiveFeed',
            style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.primary,
                ),
          )
              .animate()
              .fadeIn(duration: 800.ms, delay: 500.ms)
              .slideY(
                duration: 800.ms,
                begin: 0.5,
                end: 0,
                curve: Curves.easeOutCubic,
                delay: 500.ms,
              )
              .then()
              .shimmer(
                duration: 1500.ms,
                curve: Curves.easeInOut,
              ),
          
          const SizedBox(height: 8),
          // Subtitle animation
          Text(
            'Real-Time Sports Updates',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.secondary,
                ),
          )
              .animate()
              .fadeIn(duration: 600.ms, delay: 800.ms)
              .slideY(
                duration: 600.ms,
                begin: 0.3,
                end: 0,
                curve: Curves.easeOut,
                delay: 800.ms,
              ),
        ],
      ],
    );
  }
}