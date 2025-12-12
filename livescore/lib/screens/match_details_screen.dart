import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'dart:async';
import 'package:livefeed/services/api_service.dart';
import 'package:livefeed/utils/constants.dart';
import 'package:livefeed/utils/animations.dart';

class MatchDetailsScreen extends StatefulWidget {
  final String matchId;
  
  const MatchDetailsScreen({
    super.key,
    required this.matchId,
  });

  @override
  State<MatchDetailsScreen> createState() => _MatchDetailsScreenState();
}

class _MatchDetailsScreenState extends State<MatchDetailsScreen> {
  final ApiService _apiService = ApiService();
  late Future<Map<String, dynamic>> _matchDetailsFuture;
  Timer? _refreshTimer;

  @override
  void initState() {
    super.initState();
    _loadMatchDetails();
    _startAutoRefresh();
  }

  @override
  void dispose() {
    _refreshTimer?.cancel();
    super.dispose();
  }

  void _loadMatchDetails() {
    _matchDetailsFuture = _apiService.fetchMatchDetails(widget.matchId);
  }

  void _startAutoRefresh() {
    _refreshTimer = Timer.periodic(const Duration(seconds: 30), (timer) {
      setState(() {
        _loadMatchDetails();
      });
    });
  }

  void _refreshData() {
    setState(() {
      _loadMatchDetails();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Match Details',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _refreshData,
          )
              .animate()
              .scale(
                duration: 200.ms,
                curve: Curves.easeOut,
              ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          _refreshData();
          await Future.delayed(const Duration(seconds: 1));
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: FutureBuilder<Map<String, dynamic>>(
            future: _matchDetailsFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return _buildLoadingState();
              }
              
              if (snapshot.hasError) {
                return _buildErrorState();
              }
              
              final match = snapshot.data ?? {};
              return _buildMatchDetails(match);
            },
          ),
        ),
      ),
    );
  }

  Widget _buildMatchDetails(Map<String, dynamic> match) {
    return Column(
      children: [
        // Match header
        _buildMatchHeader(match),
        
        const SizedBox(height: 16),
        
        // Live stats
        if (match['status'] == 'live')
          _buildLiveStats(match),
        
        const SizedBox(height: 16),
        
        // Match events
        _buildMatchEvents(match),
        
        const SizedBox(height: 16),
        
        // Statistics
        _buildStatistics(match),
        
        const SizedBox(height: 16),
        
        // Lineups
        _buildLineups(match),
      ],
    );
  }

  Widget _buildMatchHeader(Map<String, dynamic> match) {
    return Container(
      margin: const EdgeInsets.all(AppConstants.defaultPadding),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Theme.of(context).colorScheme.surface,
            Theme.of(context).colorScheme.surfaceVariant,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(AppConstants.largeBorderRadius),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
            blurRadius: 15,
            spreadRadius: 3,
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Status and time
            if (match['status'] == 'live')
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AppAnimations.pulseAnimation(
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '${match['minute']}\'',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ],
                ),
              )
                  .animate()
                  .scale(
                    duration: 600.ms,
                    begin: const Offset(0, 0),
                    end: const Offset(1, 1),
                    curve: Curves.elasticOut,
                  )
                  .then()
                  .shimmer(
                    duration: 2000.ms,
                    curve: Curves.easeInOut,
                    delay: 600.ms,
                  ),
            
            const SizedBox(height: 20),
            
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
                          radius: 40,
                          backgroundImage: NetworkImage(match['homeLogo'] ?? ''),
                        )
                            .animate()
                            .scale(
                              duration: 600.ms,
                              begin: const Offset(0, 0),
                              end: const Offset(1, 1),
                              curve: Curves.elasticOut,
                              delay: 200.ms,
                            ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        match['homeTeam'] ?? '',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      )
                          .animate()
                          .fadeIn(duration: 400.ms, delay: 300.ms)
                          .slideY(
                            duration: 400.ms,
                            begin: 0.3,
                            end: 0,
                            curve: Curves.easeOut,
                            delay: 300.ms,
                          ),
                    ],
                  ),
                ),
                
                // Score
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      Text(
                        '${match['homeScore']} - ${match['awayScore']}',
                        style: Theme.of(context).textTheme.displayMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: Theme.of(context).colorScheme.secondary,
                            ),
                      )
                          .animate()
                          .scale(
                            duration: 600.ms,
                            begin: const Offset(0.5, 0.5),
                            end: const Offset(1, 1),
                            curve: Curves.elasticOut,
                            delay: 400.ms,
                          )
                          .then()
                          .shimmer(
                            duration: 2000.ms,
                            curve: Curves.easeInOut,
                            delay: 1000.ms,
                          ),
                      
                      const SizedBox(height: 8),
                      
                      Text(
                        'VS',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Theme.of(context).colorScheme.secondary,
                            ),
                      )
                          .animate()
                          .fadeIn(duration: 400.ms, delay: 500.ms),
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
                          radius: 40,
                          backgroundImage: NetworkImage(match['awayLogo'] ?? ''),
                        )
                            .animate()
                            .scale(
                              duration: 600.ms,
                              begin: const Offset(0, 0),
                              end: const Offset(1, 1),
                              curve: Curves.elasticOut,
                              delay: 600.ms,
                            ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        match['awayTeam'] ?? '',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      )
                          .animate()
                          .fadeIn(duration: 400.ms, delay: 700.ms)
                          .slideY(
                            duration: 400.ms,
                            begin: 0.3,
                            end: 0,
                            curve: Curves.easeOut,
                            delay: 700.ms,
                          ),
                    ],
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 20),
            
            // Match info
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  children: [
                    Icon(
                      Icons.location_on,
                      color: Theme.of(context).colorScheme.secondary,
                    )
                        .animate()
                        .fadeIn(duration: 400.ms, delay: 800.ms),
                    const SizedBox(height: 4),
                    Text(
                      match['venue'] ?? '',
                      style: Theme.of(context).textTheme.bodySmall,
                    )
                        .animate()
                        .fadeIn(duration: 400.ms, delay: 900.ms),
                  ],
                ),
                Column(
                  children: [
                    Icon(
                      Icons.people,
                      color: Theme.of(context).colorScheme.secondary,
                    )
                        .animate()
                        .fadeIn(duration: 400.ms, delay: 1000.ms),
                    const SizedBox(height: 4),
                    Text(
                      '${match['attendance']?.toString() ?? '0'}',
                      style: Theme.of(context).textTheme.bodySmall,
                    )
                        .animate()
                        .fadeIn(duration: 400.ms, delay: 1100.ms),
                  ],
                ),
                Column(
                  children: [
                    Icon(
                      Icons.person,
                      color: Theme.of(context).colorScheme.secondary,
                    )
                        .animate()
                        .fadeIn(duration: 400.ms, delay: 1200.ms),
                    const SizedBox(height: 4),
                    Text(
                      match['referee'] ?? '',
                      style: Theme.of(context).textTheme.bodySmall,
                      overflow: TextOverflow.ellipsis,
                    )
                        .animate()
                        .fadeIn(duration: 400.ms, delay: 1300.ms),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    )
        .animate()
        .fadeIn(duration: 600.ms)
        .slideY(
          duration: 600.ms,
          begin: -0.3,
          end: 0,
          curve: Curves.easeOut,
        );
  }

  Widget _buildLiveStats(Map<String, dynamic> match) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: AppConstants.defaultPadding),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(AppConstants.largeBorderRadius),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).colorScheme.primary.withOpacity(0.05),
            blurRadius: 10,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Live Statistics',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            )
                .animate()
                .fadeIn(duration: 400.ms)
                .slideX(
                  duration: 400.ms,
                  begin: -0.2,
                  end: 0,
                  curve: Curves.easeOut,
                ),
            
            const SizedBox(height: 16),
            
            // Possession
            _buildStatBar(
              'Possession',
              match['homePossession'] ?? 0,
              match['awayPossession'] ?? 0,
              Icons.sports_soccer,
            ),
            
            const SizedBox(height: 12),
            
            // Shots
            _buildStatBar(
              'Shots',
              match['homeShots'] ?? 0,
              match['awayShots'] ?? 0,
              Icons.adjust,
            ),
            
            const SizedBox(height: 12),
            
            // Shots on target
            _buildStatBar(
              'Shots on Target',
              match['homeShotsOnTarget'] ?? 0,
              match['awayShotsOnTarget'] ?? 0,
              Icons.circle,
            ),
            
            const SizedBox(height: 12),
            
            // Corners
            _buildStatBar(
              'Corners',
              match['homeCorners'] ?? 0,
              match['awayCorners'] ?? 0,
              Icons.flag,
            ),
          ],
        ),
      ),
    )
        .animate()
        .fadeIn(duration: 600.ms, delay: 200.ms)
        .slideY(
          duration: 600.ms,
          begin: 0.3,
          end: 0,
          curve: Curves.easeOut,
          delay: 200.ms,
        );
  }

  Widget _buildStatBar(String label, int homeValue, int awayValue, IconData icon) {
    final total = homeValue + awayValue;
    final homePercentage = total > 0 ? (homeValue / total) * 100 : 0;
    final awayPercentage = total > 0 ? (awayValue / total) * 100 : 0;
    
    return Column(
      children: [
        Row(
          children: [
            Icon(icon, size: 16, color: Theme.of(context).colorScheme.secondary)
                .animate()
                .fadeIn(duration: 300.ms),
            const SizedBox(width: 8),
            Text(
              label,
              style: Theme.of(context).textTheme.bodyMedium,
            )
                .animate()
                .fadeIn(duration: 300.ms, delay: 100.ms),
          ],
        ),
        
        const SizedBox(height: 8),
        
        Row(
          children: [
            Expanded(
              child: Text(
                homeValue.toString(),
                textAlign: TextAlign.right,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              )
                  .animate()
                  .fadeIn(duration: 300.ms, delay: 200.ms),
            ),
            
            const SizedBox(width: 16),
            
            // Progress bar
            Expanded(
              flex: 2,
              child: Container(
                height: 8,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surfaceVariant,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Row(
                  children: [
                    Expanded(
                      flex: homePercentage.toInt(),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.primary,
                          borderRadius: const BorderRadius.horizontal(
                            left: Radius.circular(4),
                          ),
                        ),
                      )
                          .animate()
                          .scaleX(
                            duration: 800.ms,
                            begin: 0,
                            end: 1,
                            curve: Curves.easeOut,
                            delay: 300.ms,
                          ),
                    ),
                    
                    Expanded(
                      flex: awayPercentage.toInt(),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.secondary,
                          borderRadius: const BorderRadius.horizontal(
                            right: Radius.circular(4),
                          ),
                        ),
                      )
                          .animate()
                          .scaleX(
                            duration: 800.ms,
                            begin: 0,
                            end: 1,
                            curve: Curves.easeOut,
                            delay: 300.ms,
                          ),
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(width: 16),
            
            Expanded(
              child: Text(
                awayValue.toString(),
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              )
                  .animate()
                  .fadeIn(duration: 300.ms, delay: 200.ms),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildMatchEvents(Map<String, dynamic> match) {
    final events = [
      ...match['goalScorers'] ?? [],
      ...match['cards'] ?? [],
      ...match['substitutions'] ?? [],
    ];
    
    events.sort((a, b) => (a['minute'] as int).compareTo(b['minute'] as int));
    
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: AppConstants.defaultPadding),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(AppConstants.largeBorderRadius),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).colorScheme.primary.withOpacity(0.05),
            blurRadius: 10,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Match Events',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            )
                .animate()
                .fadeIn(duration: 400.ms)
                .slideX(
                  duration: 400.ms,
                  begin: -0.2,
                  end: 0,
                  curve: Curves.easeOut,
                ),
            
            const SizedBox(height: 16),
            
            if (events.isEmpty)
              Center(
                child: Text(
                  'No events yet',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context).colorScheme.secondary,
                      ),
                )
                    .animate()
                    .fadeIn(duration: 400.ms, delay: 200.ms),
              )
            else
              ...events.map((event) => _buildEventItem(event)).toList(),
          ],
        ),
      ),
    )
        .animate()
        .fadeIn(duration: 600.ms, delay: 400.ms)
        .slideY(
          duration: 600.ms,
          begin: 0.3,
          end: 0,
          curve: Curves.easeOut,
          delay: 400.ms,
        );
  }

  Widget _buildEventItem(Map<String, dynamic> event) {
    IconData icon;
    Color color;
    String description;
    
    switch (event['type']) {
      case 'goal':
        icon = Icons.sports_soccer;
        color = Colors.green;
        description = 'Goal - ${event['player']}';
        break;
      case 'yellow':
        icon = Icons.square;
        color = Colors.yellow;
        description = 'Yellow Card - ${event['player']}';
        break;
      case 'red':
        icon = Icons.square;
        color = Colors.red;
        description = 'Red Card - ${event['player']}';
        break;
      case 'substitution':
        icon = Icons.swap_horiz;
        color = Colors.blue;
        description = '${event['playerOut']} ↔ ${event['playerIn']}';
        break;
      default:
        icon = Icons.circle;
        color = Colors.grey;
        description = '${event['player']}';
    }
    
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          // Minute
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Theme.of(context).colorScheme.surfaceVariant,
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
          
          // Icon
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color.withOpacity(0.1),
            ),
            child: Icon(
              icon,
              color: color,
              size: 20,
            )
                .animate()
                .fadeIn(duration: 300.ms, delay: 100.ms)
                .scale(
                  duration: 300.ms,
                  begin: const Offset(0.5, 0.5),
                  end: const Offset(1, 1),
                  curve: Curves.easeOut,
                  delay: 100.ms,
                ),
          ),
          
          const SizedBox(width: 16),
          
          // Description
          Expanded(
            child: Text(
              description,
              style: Theme.of(context).textTheme.bodyMedium,
            )
                .animate()
                .fadeIn(duration: 300.ms, delay: 200.ms)
                .slideX(
                  duration: 300.ms,
                  begin: 0.2,
                  end: 0,
                  curve: Curves.easeOut,
                  delay: 200.ms,
                ),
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

  Widget _buildStatistics(Map<String, dynamic> match) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: AppConstants.defaultPadding),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(AppConstants.largeBorderRadius),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).colorScheme.primary.withOpacity(0.05),
            blurRadius: 10,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Match Statistics',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            )
                .animate()
                .fadeIn(duration: 400.ms)
                .slideX(
                  duration: 400.ms,
                  begin: -0.2,
                  end: 0,
                  curve: Curves.easeOut,
                ),
            
            const SizedBox(height: 16),
            
            _buildStatRow('Fouls', match['homeFouls'] ?? 0, match['awayFouls'] ?? 0),
            _buildStatRow('Yellow Cards', match['homeYellowCards'] ?? 0, match['awayYellowCards'] ?? 0),
            _buildStatRow('Red Cards', match['homeRedCards'] ?? 0, match['awayRedCards'] ?? 0),
          ],
        ),
      ),
    )
        .animate()
        .fadeIn(duration: 600.ms, delay: 600.ms)
        .slideY(
          duration: 600.ms,
          begin: 0.3,
          end: 0,
          curve: Curves.easeOut,
          delay: 600.ms,
        );
  }

  Widget _buildStatRow(String label, int homeValue, int awayValue) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            homeValue.toString(),
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          )
              .animate()
              .fadeIn(duration: 300.ms),
          
          Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium,
          )
              .animate()
              .fadeIn(duration: 300.ms, delay: 100.ms),
          
          Text(
            awayValue.toString(),
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          )
              .animate()
              .fadeIn(duration: 300.ms, delay: 200.ms),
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

  Widget _buildLineups(Map<String, dynamic> match) {
    final homeLineup = match['lineups']?['home'] as List<dynamic>? ?? [];
    final awayLineup = match['lineups']?['away'] as List<dynamic>? ?? [];
    
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: AppConstants.defaultPadding),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(AppConstants.largeBorderRadius),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).colorScheme.primary.withOpacity(0.05),
            blurRadius: 10,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Lineups',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            )
                .animate()
                .fadeIn(duration: 400.ms)
                .slideX(
                  duration: 400.ms,
                  begin: -0.2,
                  end: 0,
                  curve: Curves.easeOut,
                ),
            
            const SizedBox(height: 16),
            
            Row(
              children: [
                // Home team lineup
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        match['homeTeam'] ?? '',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      )
                          .animate()
                          .fadeIn(duration: 400.ms, delay: 200.ms),
                      
                      const SizedBox(height: 12),
                      
                      ...homeLineup.take(11).map((player) => Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4),
                            child: Text(
                              player as String,
                              style: Theme.of(context).textTheme.bodyMedium,
                            )
                                .animate()
                                .fadeIn(duration: 300.ms)
                                .slideX(
                                  duration: 300.ms,
                                  begin: -0.2,
                                  end: 0,
                                  curve: Curves.easeOut,
                                ),
                          )),
                    ],
                  ),
                ),
                
                const SizedBox(width: 20),
                
                // Away team lineup
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        match['awayTeam'] ?? '',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      )
                          .animate()
                          .fadeIn(duration: 400.ms, delay: 400.ms),
                      
                      const SizedBox(height: 12),
                      
                      ...awayLineup.take(11).map((player) => Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4),
                            child: Text(
                              player as String,
                              style: Theme.of(context).textTheme.bodyMedium,
                            )
                                .animate()
                                .fadeIn(duration: 300.ms, delay: 100.ms)
                                .slideX(
                                  duration: 300.ms,
                                  begin: 0.2,
                                  end: 0,
                                  curve: Curves.easeOut,
                                  delay: 100.ms,
                                ),
                          )),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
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
        );
  }

  Widget _buildLoadingState() {
    return Column(
      children: [
        // Loading header
        Container(
          height: 300,
          margin: const EdgeInsets.all(AppConstants.defaultPadding),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surfaceVariant,
            borderRadius: BorderRadius.circular(AppConstants.largeBorderRadius),
          ),
          child: AppAnimations.shimmerLoading(
            Container(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(AppConstants.largeBorderRadius),
              ),
            ),
          ),
        ),
        
        // Loading sections
        ...List.generate(3, (index) => Container(
              height: 200,
              margin: const EdgeInsets.symmetric(
                horizontal: AppConstants.defaultPadding,
                vertical: 8,
              ),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceVariant,
                borderRadius: BorderRadius.circular(AppConstants.largeBorderRadius),
              ),
              child: AppAnimations.shimmerLoading(
                Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surface,
                    borderRadius: BorderRadius.circular(AppConstants.largeBorderRadius),
                  ),
                ),
              ),
            )),
      ],
    );
  }

  Widget _buildErrorState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline,
            size: 64,
            color: Theme.of(context).colorScheme.error,
          )
              .animate()
              .scale(
                duration: 600.ms,
                begin: const Offset(0, 0),
                end: const Offset(1, 1),
                curve: Curves.elasticOut,
              ),
          
          const SizedBox(height: 16),
          
          Text(
            'Error loading match details',
            style: Theme.of(context).textTheme.headlineSmall,
          )
              .animate()
              .fadeIn(duration: 400.ms, delay: 200.ms)
              .slideY(
                duration: 400.ms,
                begin: 0.3,
                end: 0,
                curve: Curves.easeOut,
                delay: 200.ms,
              ),
          
          const SizedBox(height: 8),
          
          Text(
            'Please check your connection and try again',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.secondary,
                ),
          )
              .animate()
              .fadeIn(duration: 400.ms, delay: 300.ms)
              .slideY(
                duration: 400.ms,
                begin: 0.2,
                end: 0,
                curve: Curves.easeOut,
                delay: 300.ms,
              ),
          
          const SizedBox(height: 24),
          
          ElevatedButton(
            onPressed: _refreshData,
            child: const Text('Retry'),
          )
              .animate()
              .fadeIn(duration: 400.ms, delay: 400.ms)
              .slideY(
                duration: 400.ms,
                begin: 0.2,
                end: 0,
                curve: Curves.easeOut,
                delay: 400.ms,
              ),
        ],
      ),
    );
  }
}