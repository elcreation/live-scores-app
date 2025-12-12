import 'package:flutter/material.dart';
import 'package:livefeed/themes/app_theme.dart';
import 'package:livefeed/screens/splash_screen.dart';
import 'package:livefeed/screens/home_screen.dart';
import 'package:livefeed/screens/sports_screen.dart';
import 'package:livefeed/screens/leagues_screen.dart';
import 'package:livefeed/screens/matches_screen.dart';
import 'package:livefeed/screens/match_details_screen.dart';
import 'package:livefeed/screens/upcoming_screen.dart';
import 'package:livefeed/screens/bonus_screen.dart';
import 'package:livefeed/screens/settings_screen.dart';
import 'package:livefeed/screens/privacy_policy_screen.dart';
import 'package:go_router/go_router.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const LiveFeedApp());
}

class LiveFeedApp extends StatelessWidget {
  const LiveFeedApp({super.key});

  @override
  Widget build(BuildContext context) {
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const SplashScreen(),
        ),
        GoRoute(
          path: '/home',
          builder: (context, state) => const HomeScreen(),
        ),
        GoRoute(
          path: '/sports',
          builder: (context, state) => const SportsScreen(),
        ),
        GoRoute(
          path: '/leagues/:sport',
          builder: (context, state) => LeaguesScreen(
            sport: state.pathParameters['sport']!,
          ),
        ),
        GoRoute(
          path: '/matches/:leagueId',
          builder: (context, state) => MatchesScreen(
            leagueId: state.pathParameters['leagueId']!,
          ),
        ),
        GoRoute(
          path: '/match/:matchId',
          builder: (context, state) => MatchDetailsScreen(
            matchId: state.pathParameters['matchId']!,
          ),
        ),
        GoRoute(
          path: '/upcoming',
          builder: (context, state) => const UpcomingScreen(),
        ),
        GoRoute(
          path: '/bonus',
          builder: (context, state) => const BonusScreen(),
        ),
        GoRoute(
          path: '/settings',
          builder: (context, state) => const SettingsScreen(),
        ),
        GoRoute(
          path: '/privacy',
          builder: (context, state) => const PrivacyPolicyScreen(),
        ),
      ],
    );

    return MaterialApp.router(
      title: 'LiveFeed',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.dark,
      routerConfig: router,
    );
  }
}