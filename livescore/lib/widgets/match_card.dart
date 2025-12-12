import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:livefeed/utils/animations.dart';

class MatchCard extends StatelessWidget {
  final Map<String, dynamic> match;
  final VoidCallback onTap;
  final bool showCountdown;
  
  const MatchCard({
    super.key,
    required this.match,
    required this.onTap,
    this.showCountdown = false,
  });

  @override
  Widget build(BuildContext context) {
    return AppAnimations.rippleEffect(
      Container(
        margin: const EdgeInsets.only(bottom: 16),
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
          child: Column(
            children: [
              // Match status
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildStatusChip(),
                  
                  if (match['status'] == 'live')
                    Text(
                      match['time'],
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Theme.of(context).colorScheme.secondary,
                            fontWeight: FontWeight.bold,
                          ),
                    )
                        .animate()
                        .fadeIn(duration: 400.ms, delay: 100.ms),
                ],
              ),
              
              const SizedBox(height: 16),
              
              // Teams
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Home team
                  Expanded(
                    child: Column(
                      children: [
                        Hero(
                          tag: 'home-logo-${match['id']}',
                          child: CircleAvatar(
                            radius: 30,
                            backgroundImage: NetworkImage(match['homeLogo'] ?? ''),
                          )
                              .animate()
                              .scale(
                                duration: 400.ms,
                                begin: const Offset(0, 0),
                                end: const Offset(1, 1),
                                curve: Curves.elasticOut,
                                delay: 200.ms,
                              ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          match['homeTeam'] ?? '',
                          style: Theme.of(context).textTheme.bodyMedium,
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        )
                            .animate()
                            .fadeIn(duration: 400.ms, delay: 300.ms),
                      ],
                    ),
                  ),
                  
                  // Score or VS
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      children: [
                        if (match['status'] == 'live' || match['status'] == 'completed')
                          Text(
                            '${match['homeScore']} - ${match['awayScore']}',
                            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                          )
                              .animate()
                              .scale(
                                duration: 400.ms,
                                begin: const Offset(0.5, 0.5),
                                end: const Offset(1, 1),
                                curve: Curves.elasticOut,
                                delay: 400.ms,
                              )
                        else
                          Text(
                            'VS',
                            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: Theme.of(context).colorScheme.secondary,
                                ),
                          )
                              .animate()
                              .scale(
                                duration: 400.ms,
                                begin: const Offset(0.5, 0.5),
                                end: const Offset(1, 1),
                                curve: Curves.elasticOut,
                                delay: 400.ms,
                              ),
                        
                        if (showCountdown && match['status'] == 'upcoming')
                          Column(
                            children: [
                              const SizedBox(height: 4),
                              Text(
                                _formatDate(match['date']),
                                style: Theme.of(context).textTheme.bodySmall,
                              )
                                  .animate()
                                  .fadeIn(duration: 400.ms, delay: 500.ms),
                            ],
                          ),
                      ],
                    ),
                  ),
                  
                  // Away team
                  Expanded(
                    child: Column(
                      children: [
                        Hero(
                          tag: 'away-logo-${match['id']}',
                          child: CircleAvatar(
                            radius: 30,
                            backgroundImage: NetworkImage(match['awayLogo'] ?? ''),
                          )
                              .animate()
                              .scale(
                                duration: 400.ms,
                                begin: const Offset(0, 0),
                                end: const Offset(1, 1),
                                curve: Curves.elasticOut,
                                delay: 600.ms,
                              ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          match['awayTeam'] ?? '',
                          style: Theme.of(context).textTheme.bodyMedium,
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        )
                            .animate()
                            .fadeIn(duration: 400.ms, delay: 700.ms),
                      ],
                    ),
                  ),
                ],
              ),
              
              if (showCountdown && match['status'] == 'upcoming') ...[
                const SizedBox(height: 16),
                
                // Countdown
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Theme.of(context).colorScheme.secondary,
                        Theme.of(context).colorScheme.secondary.withOpacity(0.8),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.timer,
                        color: Colors.white,
                        size: 16,
                      )
                          .animate()
                          .fadeIn(duration: 400.ms, delay: 800.ms),
                      
                      const SizedBox(width: 8),
                      
                      Text(
                        'Starts in ${_formatCountdown(match['date'])}',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                      )
                          .animate()
                          .fadeIn(duration: 400.ms, delay: 900.ms)
                          .then()
                          .shimmer(
                            duration: 2000.ms,
                            curve: Curves.easeInOut,
                            delay: 1300.ms,
                          ),
                    ],
                  ),
                )
                    .animate()
                    .scale(
                      duration: 400.ms,
                      begin: const Offset(0.8, 0.8),
                      end: const Offset(1, 1),
                      curve: Curves.easeOut,
                      delay: 800.ms,
                    ),
              ],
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

  Widget _buildStatusChip() {
    Color backgroundColor;
    Color textColor;
    String text;
    IconData icon;
    
    switch (match['status']) {
      case 'live':
        backgroundColor = Colors.red;
        textColor = Colors.white;
        text = 'LIVE';
        icon = Icons.circle;
        break;
      case 'upcoming':
        backgroundColor = Theme.of(context).colorScheme.secondary.withOpacity(0.2);
        textColor = Theme.of(context).colorScheme.secondary;
        text = 'UPCOMING';
        icon = Icons.schedule;
        break;
      case 'completed':
        backgroundColor = Theme.of(context).colorScheme.surfaceVariant;
        textColor = Theme.of(context).colorScheme.secondary;
        text = 'FT';
        icon = Icons.check_circle;
        break;
      default:
        backgroundColor = Colors.grey;
        textColor = Colors.white;
        text = 'UNKNOWN';
        icon = Icons.help;
    }
    
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (match['status'] == 'live')
            AppAnimations.pulseAnimation(
              Icon(
                icon,
                size: 12,
                color: textColor,
              ),
            )
          else
            Icon(
              icon,
              size: 12,
              color: textColor,
            )
                .animate()
                .fadeIn(duration: 300.ms),
          
          const SizedBox(width: 6),
          
          Text(
            text,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: textColor,
                  fontWeight: FontWeight.bold,
                ),
          )
              .animate()
              .fadeIn(duration: 300.ms, delay: 100.ms),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month} ${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
  }

  String _formatCountdown(DateTime date) {
    final now = DateTime.now();
    final duration = date.difference(now);
    
    if (duration.inDays > 0) {
      return '${duration.inDays}d ${duration.inHours.remainder(24)}h ${duration.inMinutes.remainder(60)}m';
    } else if (duration.inHours > 0) {
      return '${duration.inHours}h ${duration.inMinutes.remainder(60)}m';
    } else {
      return '${duration.inMinutes}m';
    }
  }
}