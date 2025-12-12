import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class MatchEventTile extends StatelessWidget {
  final Map<String, dynamic> event;
  
  const MatchEventTile({
    super.key,
    required this.event,
  });

  @override
  Widget build(BuildContext context) {
    final iconData = _getIconData();
    final color = _getColor();
    final description = _getDescription();
    
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          // Minute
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
                '${event['minute']}\'',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              )
                  .animate()
                  .fadeIn(duration: 300.ms)
                  .scale(
                    duration: 300.ms,
                    begin: const Offset(0.5, 0.5),
                    end: const Offset(1, 1),
                    curve: Curves.easeOut,
                  ),
            ),
          ),
          
          const SizedBox(width: 16),
          
          // Event icon
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color.withOpacity(0.1),
              border: Border.all(
                color: color.withOpacity(0.3),
                width: 2,
              ),
            ),
            child: Icon(
              iconData,
              color: color,
              size: 24,
            )
                .animate()
                .fadeIn(duration: 300.ms, delay: 100.ms)
                .scale(
                  duration: 300.ms,
                  begin: const Offset(0.5, 0.5),
                  end: const Offset(1, 1),
                  curve: Curves.easeOut,
                  delay: 100.ms,
                )
                .then()
                .shake(
                  duration: 500.ms,
                  curve: Curves.easeInOut,
                  delay: 400.ms,
                ),
          ),
          
          const SizedBox(width: 16),
          
          // Event details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  description,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                )
                    .animate()
                    .fadeIn(duration: 400.ms, delay: 200.ms)
                    .slideX(
                      duration: 400.ms,
                      begin: 0.2,
                      end: 0,
                      curve: Curves.easeOut,
                      delay: 200.ms,
                    ),
                
                if (event['type'] == 'substitution') ...[
                  const SizedBox(height: 4),
                  Text(
                    '${event['playerOut']} ↔ ${event['playerIn']}',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.secondary,
                        ),
                  )
                      .animate()
                      .fadeIn(duration: 300.ms, delay: 300.ms)
                      .slideX(
                        duration: 300.ms,
                        begin: 0.2,
                        end: 0,
                        curve: Curves.easeOut,
                        delay: 300.ms,
                      ),
                ],
                
                if (event['team'] != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    event['team'] == 'home' ? 'Home Team' : 'Away Team',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.secondary,
                        ),
                  )
                      .animate()
                      .fadeIn(duration: 300.ms, delay: 400.ms)
                      .slideX(
                        duration: 300.ms,
                        begin: 0.2,
                        end: 0,
                        curve: Curves.easeOut,
                        delay: 400.ms,
                      ),
                ],
              ],
            ),
          ),
          
          // Team indicator
          if (event['team'] != null)
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: event['team'] == 'home'
                    ? Theme.of(context).colorScheme.primary
                    : Theme.of(context).colorScheme.secondary,
              ),
            )
                .animate()
                .fadeIn(duration: 300.ms, delay: 500.ms)
                .scale(
                  duration: 300.ms,
                  begin: const Offset(0, 0),
                  end: const Offset(1, 1),
                  curve: Curves.elasticOut,
                  delay: 500.ms,
                ),
        ],
      ),
    )
        .animate()
        .fadeIn(duration: 300.ms)
        .slideY(
          duration: 300.ms,
          begin: 0.2,
          end: 0,
          curve: Curves.easeOut,
        );
  }

  IconData _getIconData() {
    switch (event['type']) {
      case 'goal':
        return Icons.sports_soccer;
      case 'yellow':
        return Icons.square;
      case 'red':
        return Icons.square;
      case 'substitution':
        return Icons.swap_horiz;
      case 'var':
        return Icons.video_call;
      case 'injury':
        return Icons.medical_services;
      default:
        return Icons.circle;
    }
  }

  Color _getColor() {
    switch (event['type']) {
      case 'goal':
        return Colors.green;
      case 'yellow':
        return Colors.yellow;
      case 'red':
        return Colors.red;
      case 'substitution':
        return Colors.blue;
      case 'var':
        return Colors.purple;
      case 'injury':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  String _getDescription() {
    switch (event['type']) {
      case 'goal':
        return 'Goal - ${event['player']}';
      case 'yellow':
        return 'Yellow Card - ${event['player']}';
      case 'red':
        return 'Red Card - ${event['player']}';
      case 'substitution':
        return 'Substitution';
      case 'var':
        return 'VAR Review - ${event['player']}';
      case 'injury':
        return 'Injury - ${event['player']}';
      default:
        return '${event['player']}';
    }
  }
}