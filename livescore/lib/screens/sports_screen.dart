import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:livefeed/utils/constants.dart';
import 'package:livefeed/utils/animations.dart';
import 'package:livefeed/widgets/bottom_nav.dart';

class SportsScreen extends StatefulWidget {
  const SportsScreen({super.key});

  @override
  State<SportsScreen> createState() => _SportsScreenState();
}

class _SportsScreenState extends State<SportsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'All Sports',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppConstants.defaultPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with animation
            Text(
              'Choose Your Sport',
              style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            )
                .animate()
                .fadeIn(duration: 400.ms)
                .slideY(
                  duration: 400.ms,
                  begin: -0.3,
                  end: 0,
                  curve: Curves.easeOut,
                ),
            
            const SizedBox(height: 8),
            
            Text(
              'Get real-time updates for all your favorite sports',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.secondary,
                  ),
            )
                .animate()
                .fadeIn(duration: 400.ms, delay: 200.ms)
                .slideY(
                  duration: 400.ms,
                  begin: -0.2,
                  end: 0,
                  curve: Curves.easeOut,
                  delay: 200.ms,
                ),
            
            const SizedBox(height: 24),
            
            // Sports grid
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.85,
                ),
                itemCount: AppConstants.sports.length,
                itemBuilder: (context, index) {
                  final sport = AppConstants.sports[index];
                  return _buildSportCard(sport, index);
                },
              )
                  .animate()
                  .fadeIn(duration: 600.ms, delay: 400.ms)
                  .slideY(
                    duration: 600.ms,
                    begin: 0.3,
                    end: 0,
                    curve: Curves.easeOut,
                    delay: 400.ms,
                  ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNav(
        currentRoute: GoRouter.of(context).location,
      ),
    );
  }

  Widget _buildSportCard(Map<String, dynamic> sport, int index) {
    return AppAnimations.heroAnimation(
      tag: 'sport-${sport['id']}',
      onTap: () {
        context.go('/leagues/${sport['id']}');
      },
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Theme.of(context).colorScheme.surface,
              (sport['color'] as Color).withOpacity(0.1),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(AppConstants.largeBorderRadius),
          boxShadow: [
            BoxShadow(
              color: (sport['color'] as Color).withOpacity(0.2),
              blurRadius: 15,
              spreadRadius: 3,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Sport icon with glow effect
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    (sport['color'] as Color).withOpacity(0.3),
                    Colors.transparent,
                  ],
                  stops: const [0.4, 1],
                ),
              ),
              child: Icon(
                sport['icon'] as IconData,
                size: 48,
                color: sport['color'] as Color,
              )
                  .animate()
                  .scale(
                    duration: 600.ms,
                    begin: const Offset(0, 0),
                    end: const Offset(1, 1),
                    curve: Curves.elasticOut,
                    delay: (index * 100).ms,
                  )
                  .then()
                  .shimmer(
                    duration: 2000.ms,
                    curve: Curves.easeInOut,
                    delay: (index * 100 + 600).ms,
                  ),
            ),
            
            const SizedBox(height: 16),
            
            // Sport name
            Text(
              sport['name'] as String,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
              textAlign: TextAlign.center,
            )
                .animate()
                .fadeIn(duration: 400.ms, delay: (index * 100 + 200).ms)
                .slideY(
                  duration: 400.ms,
                  begin: 0.3,
                  end: 0,
                  curve: Curves.easeOut,
                  delay: (index * 100 + 200).ms,
                ),
            
            const SizedBox(height: 8),
            
            // Live matches count
            Text(
              '${_getRandomMatchCount()} matches today',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.secondary,
                  ),
            )
                .animate()
                .fadeIn(duration: 400.ms, delay: (index * 100 + 300).ms)
                .slideY(
                  duration: 400.ms,
                  begin: 0.2,
                  end: 0,
                  curve: Curves.easeOut,
                  delay: (index * 100 + 300).ms,
                ),
          ],
        ),
      )
          .animate(
            target: 0,
          )
          .scale(
            duration: 200.ms,
            begin: const Offset(1, 1),
            end: const Offset(0.95, 0.95),
            curve: Curves.easeOut,
          )
          .then()
          .scale(
            duration: 200.ms,
            begin: const Offset(0.95, 0.95),
            end: const Offset(1, 1),
            curve: Curves.easeOut,
          ),
    );
  }

  int _getRandomMatchCount() {
    final random = Random();
    return random.nextInt(15) + 5;
  }
}