import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:livefeed/services/api_service.dart';
import 'package:livefeed/utils/constants.dart';
import 'package:livefeed/utils/animations.dart';
import 'package:livefeed/widgets/bottom_nav.dart';

class MatchesScreen extends StatefulWidget {
  final String leagueId;
  
  const MatchesScreen({
    super.key,
    required this.leagueId,
  });

  @override
  State<MatchesScreen> createState() => _MatchesScreenState();
}

class _MatchesScreenState extends State<MatchesScreen> {
  final ApiService _apiService = ApiService();
  late Future<List<Map<String, dynamic>>> _matchesFuture;
  String _selectedFilter = 'all';

  @override
  void initState() {
    super.initState();
    _loadMatches();
  }

  void _loadMatches() {
    _matchesFuture = _apiService.fetchMatches(widget.leagueId);
  }

  void _refreshData() {
    setState(() {
      _loadMatches();
    });
  }

  List<Map<String, dynamic>> _filterMatches(List<Map<String, dynamic>> matches) {
    switch (_selectedFilter) {
      case 'live':
        return matches.where((match) => match['status'] == 'live').toList();
      case 'upcoming':
        return matches.where((match) => match['status'] == 'upcoming').toList();
      case 'completed':
        return matches.where((match) => match['status'] == 'completed').toList();
      default:
        return matches;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          '${widget.leagueId.replaceAll('-', ' ').toUpperCase()}',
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
          // Filter tabs
          _buildFilterTabs(),
          
          // Matches list
          Expanded(
            child: RefreshIndicator(
              onRefresh: () async {
                _refreshData();
                await Future.delayed(const Duration(seconds: 1));
              },
              child: FutureBuilder<List<Map<String, dynamic>>>(
                future: _matchesFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return _buildLoadingList();
                  }
                  
                  if (snapshot.hasError) {
                    return _buildErrorState();
                  }
                  
                  final allMatches = snapshot.data ?? [];
                  final filteredMatches = _filterMatches(allMatches);
                  
                  if (filteredMatches.isEmpty) {
                    return _buildEmptyState();
                  }
                  
                  return _buildMatchesList(filteredMatches);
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

  Widget _buildFilterTabs() {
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
      child: Row(
        children: [
          _buildFilterTab('All', 'all', 0),
          _buildFilterTab('Live', 'live', 1),
          _buildFilterTab('Upcoming', 'upcoming', 2),
          _buildFilterTab('Completed', 'completed', 3),
        ],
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

  Widget _buildFilterTab(String label, String filter, int index) {
    final isSelected = _selectedFilter == filter;
    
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
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: isSelected
                      ? Colors.white
                      : Theme.of(context).colorScheme.secondary,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
          )
              .animate(
                target: isSelected ? 1 : 0,
              )
              .scale(
                duration: 200.ms,
                begin: const Offset(1, 1),
                end: const Offset(1.05, 1.05),
                curve: Curves.easeOut,
              ),
        ),
        onTap: () {
          setState(() {
            _selectedFilter = filter;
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
              // Match status
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (match['status'] == 'live')
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          AppAnimations.pulseAnimation(
                            Container(
                              width: 6,
                              height: 6,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'LIVE',
                            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                        ],
                      ),
                    )
                        .animate()
                        .fadeIn(duration: 400.ms, delay: (index * 100).ms),
                  
                  if (match['status'] == 'upcoming')
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.secondary.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        'UPCOMING',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              color: Theme.of(context).colorScheme.secondary,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                    )
                        .animate()
                        .fadeIn(duration: 400.ms, delay: (index * 100).ms),
                  
                  if (match['status'] == 'completed')
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.surfaceVariant,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        'FT',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              color: Theme.of(context).colorScheme.secondary,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                    )
                        .animate()
                        .fadeIn(duration: 400.ms, delay: (index * 100).ms),
                  
                  if (match['status'] == 'live')
                    Text(
                      match['time'],
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Theme.of(context).colorScheme.secondary,
                            fontWeight: FontWeight.bold,
                          ),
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
                            backgroundImage: NetworkImage(match['homeLogo']),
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
                          match['homeTeam'],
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
                  
                  // Score
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      children: [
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
                              delay: (index * 100 + 400).ms,
                            ),
                        
                        if (match['status'] == 'upcoming')
                          Text(
                            '${match['date'].day}/${match['date'].month} ${match['date'].hour.toString().padLeft(2, '0')}:${match['date'].minute.toString().padLeft(2, '0')}',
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
                            backgroundImage: NetworkImage(match['awayLogo']),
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
                          match['awayTeam'],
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
          height: 150,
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
            'Error loading matches',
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
            Icons.sports_soccer,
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
            'No matches found',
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
            'Try selecting a different filter',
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
}