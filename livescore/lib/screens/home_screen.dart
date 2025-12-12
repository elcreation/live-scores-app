import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:livefeed/services/api_service.dart';
import 'package:livefeed/widgets/bottom_nav.dart';
import 'package:livefeed/utils/animations.dart';
import 'package:livefeed/utils/constants.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ApiService _apiService = ApiService();
  late Future<List<Map<String, dynamic>>> _liveMatchesFuture;
  late Future<List<Map<String, dynamic>>> _upcomingMatchesFuture;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() {
    _liveMatchesFuture = _apiService.fetchMatches('premier-league');
    _upcomingMatchesFuture = _apiService.fetchUpcoming();
  }

  void _refreshData() {
    setState(() {
      _loadData();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'LiveFeed – Real-Time Sports Updates',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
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
          child: Padding(
            padding: const EdgeInsets.all(AppConstants.defaultPadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Live matches carousel
                _buildLiveMatchesSection(),
                const SizedBox(height: 24),
                
                // Quick access sports
                _buildQuickAccessSports(),
                const SizedBox(height: 24),
                
                // Upcoming matches
                _buildUpcomingMatchesSection(),
                const SizedBox(height: 24),
                
                // Bonus banner
                _buildBonusBanner(),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: BottomNav(
        currentRoute: GoRouter.of(context).location,
      ),
    );
  }

  Widget _buildLiveMatchesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Live Matches',
          style: Theme.of(context).textTheme.headlineMedium,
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
        
        FutureBuilder<List<Map<String, dynamic>>>(
          future: _liveMatchesFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return _buildLoadingCarousel();
            }
            
            if (snapshot.hasError) {
              return _buildErrorCarousel();
            }
            
            final matches = snapshot.data ?? [];
            return _buildLiveMatchesCarousel(matches);
          },
        ),
      ],
    );
  }

  Widget _buildLiveMatchesCarousel(List<Map<String, dynamic>> matches) {
    return CarouselSlider.builder(
      itemCount: matches.length,
      options: CarouselOptions(
        height: 200,
        autoPlay: true,
        autoPlayInterval: const Duration(seconds: 5),
        autoPlayAnimationDuration: const Duration(milliseconds: 800),
        viewportFraction: 0.85,
        enlargeCenterPage: true,
        enableInfiniteScroll: true,
      ),
      itemBuilder: (context, index, realIndex) {
        final match = matches[index];
        return _buildLiveMatchCard(match);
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

  Widget _buildLiveMatchCard(Map<String, dynamic> match) {
    return AppAnimations.rippleEffect(
      Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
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
              blurRadius: 10,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Live indicator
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
                          width: 8,
                          height: 8,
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
                ),
              
              const SizedBox(height: 16),
              
              // Teams
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 24,
                          backgroundImage: NetworkImage(match['homeLogo']),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          match['homeTeam'],
                          style: Theme.of(context).textTheme.bodyMedium,
                          textAlign: TextCenter,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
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
                        ),
                        if (match['status'] == 'live')
                          Text(
                            match['time'],
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: Theme.of(context).colorScheme.secondary,
                                ),
                          ),
                      ],
                    ),
                  ),
                  
                  Expanded(
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 24,
                          backgroundImage: NetworkImage(match['awayLogo']),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          match['awayTeam'],
                          style: Theme.of(context).textTheme.bodyMedium,
                          textAlign: TextCenter,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      onTap: () {
        context.go('/match/${match['id']}');
      },
    );
  }

  Widget _buildLoadingCarousel() {
    return SizedBox(
      height: 200,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 3,
        itemBuilder: (context, index) {
          return Container(
            width: MediaQuery.of(context).size.width * 0.85,
            margin: const EdgeInsets.symmetric(horizontal: 4),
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
      ),
    );
  }

  Widget _buildErrorCarousel() {
    return Container(
      height: 200,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(AppConstants.largeBorderRadius),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 48,
              color: Theme.of(context).colorScheme.error,
            ),
            const SizedBox(height: 16),
            Text(
              'Error loading matches',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: _refreshData,
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickAccessSports() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quick Access',
          style: Theme.of(context).textTheme.headlineMedium,
        )
            .animate()
            .fadeIn(duration: 400.ms, delay: 400.ms)
            .slideX(
              duration: 400.ms,
              begin: -0.2,
              end: 0,
              curve: Curves.easeOut,
              delay: 400.ms,
            ),
        
        const SizedBox(height: 16),
        
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1,
          ),
          itemCount: 8,
          itemBuilder: (context, index) {
            final sport = AppConstants.sports[index];
            return _buildSportQuickAccess(sport);
          },
        )
            .animate()
            .fadeIn(duration: 600.ms, delay: 600.ms)
            .slideY(
              duration: 600.ms,
              begin: 0.3,
              end: 0,
              curve: Curves.easeOut,
              delay: 600.ms,
            ),
      ],
    );
  }

  Widget _buildSportQuickAccess(Map<String, dynamic> sport) {
    return AppAnimations.rippleEffect(
      Container(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(AppConstants.borderRadius),
          boxShadow: [
            BoxShadow(
              color: (sport['color'] as Color).withOpacity(0.2),
              blurRadius: 8,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              sport['icon'] as IconData,
              size: 32,
              color: sport['color'] as Color,
            )
                .animate()
                .scale(
                  duration: 400.ms,
                  begin: const Offset(0, 0),
                  end: const Offset(1, 1),
                  curve: Curves.elasticOut,
                ),
            const SizedBox(height: 8),
            Text(
              sport['name'] as String,
              style: Theme.of(context).textTheme.bodySmall,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            )
                .animate()
                .fadeIn(duration: 400.ms, delay: 200.ms),
          ],
        ),
      ),
      onTap: () {
        context.go('/leagues/${sport['id']}');
      },
    );
  }

  Widget _buildUpcomingMatchesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Upcoming Matches',
              style: Theme.of(context).textTheme.headlineMedium,
            )
                .animate()
                .fadeIn(duration: 400.ms, delay: 800.ms)
                .slideX(
                  duration: 400.ms,
                  begin: -0.2,
                  end: 0,
                  curve: Curves.easeOut,
                  delay: 800.ms,
                ),
            
            TextButton(
              onPressed: () {
                context.go('/upcoming');
              },
              child: const Text('View All'),
            )
                .animate()
                .fadeIn(duration: 400.ms, delay: 800.ms),
          ],
        ),
        
        const SizedBox(height: 16),
        
        FutureBuilder<List<Map<String, dynamic>>>(
          future: _upcomingMatchesFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return _buildUpcomingMatchesLoading();
            }
            
            if (snapshot.hasError) {
              return _buildUpcomingMatchesError();
            }
            
            final matches = snapshot.data?.take(5).toList() ?? [];
            return _buildUpcomingMatchesList(matches);
          },
        ),
      ],
    );
  }

  Widget _buildUpcomingMatchesList(List<Map<String, dynamic>> matches) {
    return Column(
      children: matches.map((match) {
        final now = DateTime.now();
        final matchDate = match['date'] as DateTime;
        final duration = matchDate.difference(now);
        
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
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
          child: AppAnimations.rippleEffect(
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  // Team logos
                  CircleAvatar(
                    radius: 20,
                    backgroundImage: NetworkImage(match['homeLogo']),
                  ),
                  const SizedBox(width: 12),
                  
                  // Match info
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${match['homeTeam']} vs ${match['awayTeam']}',
                          style: Theme.of(context).textTheme.bodyMedium,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          match['league'],
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: Theme.of(context).colorScheme.secondary,
                              ),
                        ),
                      ],
                    ),
                  ),
                  
                  // Countdown
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        _formatCountdown(duration),
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: Theme.of(context).colorScheme.secondary,
                            ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${matchDate.day}/${matchDate.month} ${matchDate.hour.toString().padLeft(2, '0')}:${matchDate.minute.toString().padLeft(2, '0')}',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                  
                  CircleAvatar(
                    radius: 20,
                    backgroundImage: NetworkImage(match['awayLogo']),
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
      }).toList(),
    );
  }

  Widget _buildUpcomingMatchesLoading() {
    return Column(
      children: List.generate(3, (index) {
        return Container(
          height: 80,
          margin: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surfaceVariant,
            borderRadius: BorderRadius.circular(AppConstants.borderRadius),
          ),
          child: AppAnimations.shimmerLoading(
            Container(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(AppConstants.borderRadius),
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget _buildUpcomingMatchesError() {
    return Container(
      height: 200,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(AppConstants.borderRadius),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 48,
              color: Theme.of(context).colorScheme.error,
            ),
            const SizedBox(height: 16),
            Text(
              'Error loading upcoming matches',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: _refreshData,
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBonusBanner() {
    return Container(
      height: 120,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Theme.of(context).colorScheme.secondary,
            Theme.of(context).colorScheme.secondary.withOpacity(0.8),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(AppConstants.largeBorderRadius),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).colorScheme.secondary.withOpacity(0.3),
            blurRadius: 15,
            spreadRadius: 5,
          ),
        ],
      ),
      child: AppAnimations.rippleEffect(
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Special Offer!',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            color: Colors.white,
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
                    
                    const SizedBox(height: 4),
                    
                    Text(
                      'Get 200% bonus with code ${AppConstants.bonusCode}',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Colors.white,
                          ),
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
                  ],
                ),
              ),
              
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.2),
                ),
                child: const Icon(
                  Icons.card_giftcard,
                  size: 32,
                  color: Colors.white,
                )
                    .animate()
                    .scale(
                      duration: 400.ms,
                      begin: const Offset(0, 0),
                      end: const Offset(1, 1),
                      curve: Curves.elasticOut,
                      delay: 400.ms,
                    )
                    .then()
                    .shake(
                      duration: 500.ms,
                      curve: Curves.easeInOut,
                      delay: 800.ms,
                    ),
              ),
            ],
          ),
        ),
        onTap: () {
          context.go('/bonus');
        },
      ),
    )
        .animate()
        .fadeIn(duration: 600.ms, delay: 1000.ms)
        .slideY(
          duration: 600.ms,
          begin: 0.3,
          end: 0,
          curve: Curves.easeOut,
          delay: 1000.ms,
        );
  }

  String _formatCountdown(Duration duration) {
    if (duration.inDays > 0) {
      return '${duration.inDays}d ${duration.inHours.remainder(24)}h';
    } else if (duration.inHours > 0) {
      return '${duration.inHours}h ${duration.inMinutes.remainder(60)}m';
    } else {
      return '${duration.inMinutes}m';
    }
  }
}