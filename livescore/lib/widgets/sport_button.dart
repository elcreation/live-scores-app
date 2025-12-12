import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:livefeed/utils/animations.dart';
import 'dart:math';

class SportButton extends StatelessWidget {
  final Map<String, dynamic> sport;
  final VoidCallback onTap;
  
  const SportButton({
    super.key,
    required this.sport,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppAnimations.rippleEffect(
      Container(
        width: 120,
        height: 120,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Theme.of(context).colorScheme.surface,
              (sport['color'] as Color).withOpacity(0.1),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: (sport['color'] as Color).withOpacity(0.2),
              blurRadius: 10,
              spreadRadius: 2,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icon
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    (sport['color'] as Color).withOpacity(0.3),
                    Colors.transparent,
                  ],
                  stops: const [0.5, 1],
                ),
              ),
              child: Icon(
                sport['icon'] as IconData,
                size: 30,
                color: sport['color'] as Color,
              )
                  .animate()
                  .scale(
                    duration: 400.ms,
                    begin: const Offset(0, 0),
                    end: const Offset(1, 1),
                    curve: Curves.elasticOut,
                  )
                  .then()
                  .shimmer(
                    duration: 2000.ms,
                    curve: Curves.easeInOut,
                    delay: 400.ms,
                  ),
            ),
            
            const SizedBox(height: 8),
            
            // Name
            Text(
              sport['name'] as String,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            )
                .animate()
                .fadeIn(duration: 300.ms, delay: 200.ms)
                .slideY(
                  duration: 300.ms,
                  begin: 0.3,
                  end: 0,
                  curve: Curves.easeOut,
                  delay: 200.ms,
                ),
            
            const SizedBox(height: 4),
            
            // Live count
            Text(
              '${_getRandomMatchCount()} matches',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.secondary,
                  ),
            )
                .animate()
                .fadeIn(duration: 300.ms, delay: 300.ms),
          ],
        ),
      )
          .animate()
          .scale(
            duration: 300.ms,
            begin: const Offset(1, 1),
            end: const Offset(1.05, 1.05),
            curve: Curves.easeOut,
          )
          .then()
          .scale(
            duration: 300.ms,
            begin: const Offset(1.05, 1.05),
            end: const Offset(1, 1),
            curve: Curves.easeOut,
          ),
      onTap: onTap,
    );
  }

  int _getRandomMatchCount() {
    final random = Random();
    return random.nextInt(20) + 5;
  }
}