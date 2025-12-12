import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class AppAnimations {
  // Fade and scale animation
  static Widget fadeScaleAnimation(Widget child, {Duration? delay}) {
    return child
        .animate(
          delay: delay ?? Duration.zero,
        )
        .fadeIn(duration: 300.ms)
        .scale(
          duration: 300.ms,
          begin: const Offset(0.8, 0.8),
          end: const Offset(1, 1),
        );
  }

  // Slide up animation
  static Widget slideUpAnimation(Widget child, {Duration? delay}) {
    return child
        .animate(
          delay: delay ?? Duration.zero,
        )
        .slideY(
          duration: 400.ms,
          begin: 0.3,
          end: 0,
          curve: Curves.easeOutCubic,
        )
        .fadeIn(duration: 400.ms);
  }

  // Pulse animation for live indicators
  static Widget pulseAnimation(Widget child) {
    return child
        .animate(
          onPlay: (controller) => controller.repeat(),
        )
        .scale(
          duration: 1000.ms,
          begin: const Offset(1, 1),
          end: const Offset(1.1, 1.1),
          curve: Curves.easeInOut,
        )
        .then()
        .scale(
          duration: 1000.ms,
          begin: const Offset(1.1, 1.1),
          end: const Offset(1, 1),
          curve: Curves.easeInOut,
        );
  }

  // Staggered list animation
  static List<Widget> staggeredListAnimation(List<Widget> children) {
    return children
        .asMap()
        .entries
        .map((entry) => slideUpAnimation(
              entry.value,
              delay: (entry.key * 100).ms,
            ))
        .toList();
  }

  // Hero animation wrapper
  static Widget heroAnimation({
    required String tag,
    required Widget child,
    required VoidCallback onTap,
  }) {
    return Hero(
      tag: tag,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: child,
        ),
      ),
    );
  }

  // Ripple effect on tap
  static Widget rippleEffect(Widget child, {VoidCallback? onTap}) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        splashColor: Colors.white.withOpacity(0.1),
        highlightColor: Colors.white.withOpacity(0.05),
        child: child,
      ),
    );
  }

  // Card hover animation
  static Widget cardHoverAnimation(Widget child) {
    return child
        .animate()
        .scale(
          duration: 200.ms,
          begin: const Offset(1, 1),
          end: const Offset(1.02, 1.02),
        )
        .then()
        .scale(
          duration: 200.ms,
          begin: const Offset(1.02, 1.02),
          end: const Offset(1, 1),
        );
  }

  // Loading shimmer animation
  static Widget shimmerLoading(Widget child) {
    return child
        .animate(
          onPlay: (controller) => controller.repeat(),
        )
        .shimmer(
          duration: 1500.ms,
          color: Colors.white.withOpacity(0.1),
        );
  }

  // Bounce animation for buttons
  static Widget bounceAnimation(Widget child, {VoidCallback? onTap}) {
    return child
        .animate(
          onPlay: (controller) => controller.repeat(reverse: true),
        )
        .scaleXY(
          duration: 1000.ms,
          begin: 1,
          end: 1.05,
          curve: Curves.easeInOut,
        );
  }

  // Fade in sequence animation
  static Widget fadeInSequence(List<Widget> children) {
    return Column(
      children: children
          .asMap()
          .entries
          .map((entry) => entry.value
              .animate(
                delay: (entry.key * 150).ms,
              )
              .fadeIn(duration: 400.ms)
              .slideY(
                duration: 400.ms,
                begin: 0.2,
                end: 0,
                curve: Curves.easeOut,
              ))
          .toList(),
    );
  }

  // Glow animation for premium elements
  static Widget glowAnimation(Widget child, {Color? glowColor}) {
    final color = glowColor ?? Colors.blue;
    return child
        .animate(
          onPlay: (controller) => controller.repeat(),
        )
        .boxShadow(
          duration: 2000.ms,
          color: color.withOpacity(0.5),
          blurRadius: 20,
          spreadRadius: 5,
          curve: Curves.easeInOut,
        )
        .then()
        .boxShadow(
          duration: 2000.ms,
          color: color.withOpacity(0.2),
          blurRadius: 10,
          spreadRadius: 2,
          curve: Curves.easeInOut,
        );
  }
}