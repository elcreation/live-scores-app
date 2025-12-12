import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:livefeed/services/api_service.dart';
import 'package:livefeed/utils/constants.dart';
import 'package:livefeed/utils/animations.dart';
import 'package:livefeed/widgets/bottom_nav.dart';

class LeaguesScreen extends StatefulWidget {
  final String sport;
  
  const LeaguesScreen({
    super.key,
    required this.sport,
  });

  @override
  State<LeaguesScreen> createState() => _LeaguesScreenState();
}

class _LeaguesScreenState extends State<LeaguesScreen> {
  final ApiService _apiService = ApiService();
  late Future<List<Map<String, dynamic>>> _leaguesFuture;

  @override
  void initState() {
    super.initState();
    _loadLeagues();
  }

  void _loadLeagues() {
    _leaguesFuture = _apiService.fetchLeagues(widget.sport);
  }

  void _refreshData() {
    setState(() {
      _loadLeagues();
    });
  }

  @override
  Widget build(BuildContext context) {
    final sportData = AppConstants.sports.firstWhere(
      (s) => s['id'] == widget.sport,
      orElse: () => AppConstants.sports.first,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(
          '${sportData['name']} Leagues',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        centerTitle: true,
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          _refreshData();
          await Future.delayed(const Duration(seconds: 1));
        },
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.defaultPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header section
              _buildHeader(sportData),
              const SizedBox(height: 24),
              
              // Leagues list
              Expanded(
                child: FutureBuilder<List<Map<String, dynamic>>>(
                  future: _leaguesFuture,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return _buildLoadingList();
                    }
                    
                    if (snapshot.hasError) {
                      return _buildErrorState();
                    }
                    
                    final leagues = snapshot.data ?? [];
                    return _buildLeaguesList(leagues);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNav(
        currentRoute: GoRouter.of(context).location,
      ),
    );
  }

  Widget _buildHeader(Map<String, dynamic> sportData) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Theme.of(context).colorScheme.surface,
            (sportData['color'] as Color).withOpacity(0.1),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(AppConstants.largeBorderRadius),
        boxShadow: [
          BoxShadow(
            color: (sportData['color'] as Color).withOpacity(0.2),
            blurRadius: 15,
            spreadRadius: 3,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          // Sport icon
          Hero(
            tag: 'sport-${sportData['id']}',
            child: Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    (sportData['color'] as Color).withOpacity(0.3),
                    Colors.transparent,
                  ],
                  stops: const [0.4, 1],
                ),
              ),
              child: Icon(
                sportData['icon'] as IconData,
                size: 48,
                color: sportData['color'] as Color,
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
            ),
          ),
          
          const SizedBox(width: 20),
          
          // Sport info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  sportData['name'] as String,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                )
                    .animate()
                    .fadeIn(duration: 400.ms, delay: 200.ms)
                    .slideX(
                      duration: 400.ms,
                      begin: -0.3,
                      end: 0,
                      curve: Curves.easeOut,
                      delay: 200.ms,
                    ),
                
                const SizedBox(height: 8),
                
                Text(
                  'Select a league to view matches',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context).colorScheme.secondary,
                      ),
                )
                    .animate()
                    .fadeIn(duration: 400.ms, delay: 300.ms)
                    .slideX(
                      duration: 400.ms,
                      begin: -0.2,
                      end: 0,
                      curve: Curves.easeOut,
                      delay: 300.ms,
                    ),
              ],
            ),
          ),
        ],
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

  Widget _buildLeaguesList(List<Map<String, dynamic>> leagues) {
    return ListView.builder(
      itemCount: leagues.length,
      itemBuilder: (context, index) {
        final league = leagues[index];
        return _buildLeagueCard(league, index);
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

  Widget _buildLeagueCard(Map<String, dynamic> league, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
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
          child: Row(
            children: [
              // Country flag
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Theme.of(context).colorScheme.surfaceVariant,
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
                        delay: (index * 100).ms,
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
                        .fadeIn(duration: 400.ms, delay: (index * 100 + 100).ms)
                        .slideX(
                          duration: 400.ms,
                          begin: -0.2,
                          end: 0,
                          curve: Curves.easeOut,
                          delay: (index * 100 + 100).ms,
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
                            .fadeIn(duration: 400.ms, delay: (index * 100 + 200).ms),
                        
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
                          ),
                        )
                            .animate()
                            .fadeIn(duration: 400.ms, delay: (index * 100 + 300).ms)
                            .slideX(
                              duration: 400.ms,
                              begin: 0.2,
                              end: 0,
                              curve: Curves.easeOut,
                              delay: (index * 100 + 300).ms,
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
                    .fadeIn(duration: 400.ms, delay: (index * 100 + 400).ms)
                    .slideX(
                      duration: 400.ms,
                      begin: 0.3,
                      end: 0,
                      curve: Curves.easeOut,
                      delay: (index * 100 + 400).ms,
                    ),
              ),
            ],
          ),
        ),
        onTap: () {
          context.go('/matches/${league['id']}');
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
      itemCount: 6,
      itemBuilder: (context, index) {
        return Container(
          height: 100,
          margin: const EdgeInsets.only(bottom: 12),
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
            'Error loading leagues',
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