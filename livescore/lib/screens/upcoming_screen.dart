import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:livefeed/services/api_service.dart';
import 'package:livefeed/utils/constants.dart';
import 'package:livefeed/utils/animations.dart';
import 'package:livefeed/widgets/bottom_nav.dart';

class UpcomingScreen extends StatefulWidget {
  const UpcomingScreen({super.key});

  @override
  State<UpcomingScreen> createState() => _UpcomingScreenState();
}

class _UpcomingScreenState extends State<UpcomingScreen> {
  final ApiService _apiService = ApiService();
  late Future<List<Map<String, dynamic>>> _upcomingMatchesFuture;
  String _selectedSort = 'date';

  @override
  void initState() {
    super.initState();
    _loadUpcomingMatches();
  }

  void _loadUpcomingMatches() {
    _upcomingMatchesFuture = _apiService.fetchUpcoming();
  }

  void _refreshData() {
    setState(() {
      _loadUpcomingMatches();
    });
  }

  List<Map<String, dynamic>> _sortMatches(List<Map<String, dynamic>> matches) {
    switch (_selectedSort) {
      case 'date':
        return matches..sort((a, b) => (a['date'] as DateTime).compareTo(b['date'] as DateTime));
      case 'league':
        return matches..sort((a, b) => (a['league'] as String).compareTo(b['league'] as String));
      default:
        return matches;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Upcoming Matches',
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
      body: Column(
        children: [
          // Sort options
          _buildSortOptions(),
          
          // Matches list
          Expanded(
            child: RefreshIndicator(
              onRefresh: () async {
                _refreshData();
                await Future.delayed(const Duration(seconds: 1));
              },
              child: FutureBuilder<List<Map<String, dynamic>>>(
                future: _upcomingMatchesFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return _buildLoadingList();
                  }
                  
                  if (snapshot.hasError) {
                    return _buildErrorState();
                  }
                  
                  final matches = snapshot.data ?? [];
                  final sortedMatches = _sortMatches(matches);
                  
                  if (sortedMatches.isEmpty) {
                    return _buildEmptyState();
                  }
                  
                  return _buildMatchesList(sortedMatches);
                },
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNav(
        currentRoute: GoRouter.of(context).location,
      ),
    );
  }

  Widget _buildSortOptions() {
    return Container(
      margin: const EdgeInsets.all(AppConstants.defaultPadding),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(AppConstants.borderRadius),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).colorScheme.primary.withOpacity(0.05),
            blurRadius: 8,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: Row(
          children: [
            _buildSortOption('Date', 'date', 0),
            _buildSortOption('League', 'league', 1),
          ],
        ),
      ),
    )
        .animate()
        .fadeIn(duration: 400.ms)
        .slideY(
          duration: 400.ms,
          begin: -0.2,
          end: 0,
          curve: Curves.easeOut,
        );
  }

  Widget _buildSortOption(String label, String sortType, int index) {
    final isSelected = _selectedSort == sortType;
    
    return Expanded(
      child: AppAnimations.rippleEffect(
        Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected
                ? Theme.of(context).colorScheme.secondary
                : Colors.transparent,
            borderRadius: BorderRadius.circular(AppConstants.borderRadius),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                sortType == 'date' ? Icons.calendar_today : Icons.list,
                size: 16,
                color: isSelected ? Colors.white : Theme.of(context).colorScheme.secondary,
              )
                  .animate()
                  .fadeIn(duration: 300.ms),
              
              const SizedBox(width: 8),
              
              Text(
                label,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: isSelected
                          ? Colors.white
                          : Theme.of(context).colorScheme.secondary,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
              )
                  .animate()
                  .fadeIn(duration: 300.ms, delay: 100.ms),
            ],
          ),
        ),
        onTap: () {
          setState(() {
            _selectedSort = sortType;
          });
        },
      ),
    );
  }

  Widget _buildMatchesList(List<Map<String, dynamic>> matches) {
    return ListView.builder(
      padding: const EdgeInsets.all(AppConstants.defaultPadding),
      itemCount: matches.length,
      itemBuilder: (context, index) {
        final match = matches[index];
        return _buildMatchCard(match, index);
      },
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

  Widget _buildMatchCard(Map<String, dynamic> match, int index) {
    final now = DateTime.now();
    final matchDate = match['date'] as DateTime;
    final duration = matchDate.difference(now);
    
    return Container(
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
        borderRadius: BorderRadius.circular(AppConstants.largeBorderRadius),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).colorScheme.primary.withOpacity(0.05),
            blurRadius: 10,
            spreadRadius: 2,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: AppAnimations.rippleEffect(
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // League and date
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.secondary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      match['league'] ?? '',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: Theme.of(context).colorScheme.secondary,
                            fontWeight: FontWeight.bold,
                          ),
                    )
                        .animate()
                        .fadeIn(duration: 400.ms, delay: (index * 100).ms),
                  ),
                  
                  Text(
                    '${matchDate.day}/${matchDate.month}/${matchDate.year}',
                    style: Theme.of(context).textTheme.bodySmall,
                  )
                      .animate()
                      .fadeIn(duration: 400.ms, delay: (index * 100 + 100).ms),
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
                                delay: (index * 100 + 200).ms,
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
                            .fadeIn(duration: 400.ms, delay: (index * 100 + 300).ms),
                      ],
                    ),
                  ),
                  
                  // VS
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      children: [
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
                              delay: (index * 100 + 400).ms,
                            ),
                        
                        const SizedBox(height: 8),
                        
                        Text(
                          '${matchDate.hour.toString().padLeft(2, '0')}:${matchDate.minute.toString().padLeft(2, '0')}',
                          style: Theme.of(context).textTheme.bodySmall,
                        )
                            .animate()
                            .fadeIn(duration: 400.ms, delay: (index * 100 + 500).ms),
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
                                delay: (index * 100 + 600).ms,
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
                            .fadeIn(duration: 400.ms, delay: (index * 100 + 700).ms),
                      ],
                    ),
                  ),
                ],
              ),
              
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
                  borderRadius: BorderRadius.circular(AppConstants.borderRadius),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.timer,
                      color: Colors.white,
                      size: 20,
                    )
                        .animate()
                        .fadeIn(duration: 400.ms, delay: (index * 100 + 800).ms),
                    
                    const SizedBox(width: 8),
                    
                    Text(
                      'Starts in ${_formatCountdown(duration)}',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                    )
                        .animate()
                        .fadeIn(duration: 400.ms, delay: (index * 100 + 900).ms)
                        .then()
                        .shimmer(
                          duration: 2000.ms,
                          curve: Curves.easeInOut,
                          delay: (index * 100 + 1300).ms,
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
                    delay: (index * 100 + 800).ms,
                  ),
            ],
          ),
        ),
        onTap: () {
          context.go('/match/${match['id']}');
        },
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

  Widget _buildLoadingList() {
    return ListView.builder(
      padding: const EdgeInsets.all(AppConstants.defaultPadding),
      itemCount: 5,
      itemBuilder: (context, index) {
        return Container(
          height: 180,
          margin: const EdgeInsets.only(bottom: 16),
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
        );
      },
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
            'Error loading upcoming matches',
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

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.calendar_today,
            size: 64,
            color: Theme.of(context).colorScheme.secondary,
          )
              .animate()
              .scale(
                duration: 600.ms,
                begin: const Offset(0, 0),
                end: const Offset(1, 1),
                curve: Curves.elasticOut,
              )
              .then()
              .shake(
                duration: 500.ms,
                curve: Curves.easeInOut,
                delay: 600.ms,
              ),
          
          const SizedBox(height: 16),
          
          Text(
            'No upcoming matches',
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
            'Check back later for new matches',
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
        ],
      ),
    );
  }

  String _formatCountdown(Duration duration) {
    if (duration.inDays > 0) {
      return '${duration.inDays}d ${duration.inHours.remainder(24)}h ${duration.inMinutes.remainder(60)}m';
    } else if (duration.inHours > 0) {
      return '${duration.inHours}h ${duration.inMinutes.remainder(60)}m';
    } else {
      return '${duration.inMinutes}m';
    }
  }
}