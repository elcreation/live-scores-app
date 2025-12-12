import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:livefeed/utils/animations.dart';

class LeagueCard extends StatelessWidget {
  final Map<String, dynamic> league;
  final VoidCallback onTap;
  
  const LeagueCard({
    super.key,
    required this.league,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppAnimations.rippleEffect(
      Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Theme.of(context).colorScheme.surface,
              Theme.of(context).colorScheme.surfaceVariant,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Theme.of(context).colorScheme.primary.withOpacity(0.05),
              blurRadius: 10,
              spreadRadius: 2,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // Country flag
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Theme.of(context).colorScheme.surfaceVariant,
                  boxShadow: [
                    BoxShadow(
                      color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                      blurRadius: 8,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    league['flag'] as String,
                    style: const TextStyle(fontSize: 24),
                  )
                      .animate()
                      .scale(
                        duration: 400.ms,
                        begin: const Offset(0, 0),
                        end: const Offset(1, 1),
                        curve: Curves.elasticOut,
                      )
                      .then()
                      .shake(
                        duration: 500.ms,
                        curve: Curves.easeInOut,
                        delay: 400.ms,
                      ),
                ),
              ),
              
              const SizedBox(width: 16),
              
              // League info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      league['name'] as String,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    )
                        .animate()
                        .fadeIn(duration: 400.ms, delay: 200.ms)
                        .slideX(
                          duration: 400.ms,
                          begin: -0.2,
                          end: 0,
                          curve: Curves.easeOut,
                          delay: 200.ms,
                        ),
                    
                    const SizedBox(height: 4),
                    
                    Row(
                      children: [
                        Text(
                          league['country'] as String,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: Theme.of(context).colorScheme.secondary,
                              ),
                        )
                            .animate()
                            .fadeIn(duration: 400.ms, delay: 300.ms),
                        
                        const SizedBox(width: 12),
                        
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.secondary.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            '${league['matchesCount']} matches',
                            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                  color: Theme.of(context).colorScheme.secondary,
                                  fontWeight: FontWeight.bold,
                                ),
                          )
                              .animate()
                              .fadeIn(duration: 400.ms, delay: 400.ms)
                              .slideX(
                                duration: 400.ms,
                                begin: 0.2,
                                end: 0,
                                curve: Curves.easeOut,
                                delay: 400.ms,
                              ),
                      ],
                    ),
                  ],
                ),
              ),
              
              // Arrow
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Theme.of(context).colorScheme.secondary.withOpacity(0.1),
                ),
                child: Icon(
                  Icons.chevron_right,
                  color: Theme.of(context).colorScheme.secondary,
                )
                    .animate()
                    .fadeIn(duration: 400.ms, delay: 500.ms)
                    .slideX(
                      duration: 400.ms,
                      begin: 0.3,
                      end: 0,
                      curve: Curves.easeOut,
                      delay: 500.ms,
                    )
                    .then()
                    .slideX(
                      duration: 1000.ms,
                      begin: 0,
                      end: 0.1,
                      curve: Curves.easeInOut,
                      delay: 900.ms,
                    )
                    .then()
                    .slideX(
                      duration: 1000.ms,
                      begin: 0.1,
                      end: 0,
                      curve: Curves.easeInOut,
                    ),
              ),
            ],
          ),
        ),
      )
          .animate()
          .fadeIn(duration: 300.ms)
          .slideY(
            duration: 300.ms,
            begin: 0.2,
            end: 0,
            curve: Curves.easeOut,
          ),
      onTap: onTap,
    );
  }
}