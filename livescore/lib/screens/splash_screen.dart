import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:livefeed/widgets/animated_logo.dart';
import 'package:livefeed/utils/constants.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToHome();
  }

  void _navigateToHome() {
    Future.delayed(AppConstants.splashDuration, () {
      if (mounted) {
        context.go('/home');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Stack(
        children: [
          // Background gradient
          Container(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                colors: [
                  Theme.of(context).colorScheme.primary.withOpacity(0.1),
                  Colors.transparent,
                ],
                stops: const [0.3, 1],
                center: Alignment.center,
              ),
            ),
          ),
          
          // Animated particles
          Positioned.fill(
            child: _buildParticles(),
          ),
          
          // Main content
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const AnimatedLogo(size: 150),
                const SizedBox(height: 48),
                
                // Loading indicator
                Container(
                  width: 200,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surfaceVariant,
                    borderRadius: BorderRadius.circular(2),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(2),
                    child: LinearProgressIndicator(
                      backgroundColor: Colors.transparent,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        Theme.of(context).colorScheme.secondary,
                      ),
                    )
                        .animate(
                          onPlay: (controller) => controller.repeat(),
                        )
                        .slideX(
                          duration: 2000.ms,
                          begin: -1,
                          end: 1,
                          curve: Curves.easeInOut,
                        ),
                  ),
                ),
                
                const SizedBox(height: 16),
                
                // Loading text
                Text(
                  'Loading...',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context).colorScheme.secondary,
                      ),
                )
                    .animate()
                    .fadeIn(duration: 400.ms, delay: 1000.ms)
                    .then()
                    .shimmer(
                      duration: 1500.ms,
                      curve: Curves.easeInOut,
                    ),
              ],
            ),
          ),
          
          // Version info at bottom
          Positioned(
            bottom: 32,
            left: 0,
            right: 0,
            child: Center(
              child: Text(
                'Version ${AppConstants.appVersion}',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.secondary,
                    ),
              )
                  .animate()
                  .fadeIn(duration: 600.ms, delay: 1500.ms),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildParticles() {
    return Stack(
      children: List.generate(20, (index) {
        final random = Random();
        return Positioned(
          left: random.nextDouble() * MediaQuery.of(context).size.width,
          top: random.nextDouble() * MediaQuery.of(context).size.height,
          child: Container(
            width: random.nextDouble() * 4 + 2,
            height: random.nextDouble() * 4 + 2,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Theme.of(context).colorScheme.secondary.withOpacity(
                    random.nextDouble() * 0.5 + 0.2,
                  ),
            ),
          )
              .animate(
                onPlay: (controller) => controller.repeat(),
              )
              .fadeIn(
                duration: Duration(milliseconds: random.nextInt(2000) + 1000),
                delay: Duration(milliseconds: random.nextInt(1000)),
              )
              .scaleXY(
                duration: Duration(milliseconds: random.nextInt(2000) + 1000),
                begin: 0,
                end: 1,
                curve: Curves.easeInOut,
              )
              .then()
              .fadeOut(
                duration: Duration(milliseconds: random.nextInt(2000) + 1000),
                curve: Curves.easeInOut,
              ),
        );
      }),
    );
  }
}