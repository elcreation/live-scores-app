import 'dart:async';
import 'dart:math';

class ApiService {
  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;
  ApiService._internal();

  final Random _random = Random();

  // Simulate network delay
  Future<void> _simulateDelay() async {
    await Future.delayed(const Duration(seconds: 1));
  }

  // Fetch sports
  Future<List<Map<String, dynamic>>> fetchSports() async {
    await _simulateDelay();
    
    return [
      {
        'id': 'football',
        'name': 'Football',
        'icon': 'soccer',
        'color': '#10B981',
        'activeMatches': _random.nextInt(50) + 20,
      },
      {
        'id': 'basketball',
        'name': 'Basketball',
        'icon': 'basketball',
        'color': '#F59E0B',
        'activeMatches': _random.nextInt(30) + 10,
      },
      {
        'id': 'tennis',
        'name': 'Tennis',
        'icon': 'tennis',
        'color': '#EF4444',
        'activeMatches': _random.nextInt(20) + 5,
      },
    ];
  }

  // Fetch leagues by sport
  Future<List<Map<String, dynamic>>> fetchLeagues(String sport) async {
    await _simulateDelay();
    
    final leagues = {
      'football': [
        {
          'id': 'premier-league',
          'name': 'Premier League',
          'country': 'England',
          'flag': '🇬🇧',
          'matchesCount': 10,
        },
        {
          'id': 'la-liga',
          'name': 'La Liga',
          'country': 'Spain',
          'flag': '🇪🇸',
          'matchesCount': 8,
        },
        {
          'id': 'serie-a',
          'name': 'Serie A',
          'country': 'Italy',
          'flag': '🇮🇹',
          'matchesCount': 6,
        },
        {
          'id': 'bundesliga',
          'name': 'Bundesliga',
          'country': 'Germany',
          'flag': '🇩🇪',
          'matchesCount': 7,
        },
        {
          'id': 'ligue-1',
          'name': 'Ligue 1',
          'country': 'France',
          'flag': '🇫🇷',
          'matchesCount': 5,
        },
      ],
      'basketball': [
        {
          'id': 'nba',
          'name': 'NBA',
          'country': 'USA',
          'flag': '🇺🇸',
          'matchesCount': 12,
        },
        {
          'id': 'euroleague',
          'name': 'EuroLeague',
          'country': 'Europe',
          'flag': '🇪🇺',
          'matchesCount': 8,
        },
      ],
      'tennis': [
        {
          'id': 'atp-tour',
          'name': 'ATP Tour',
          'country': 'International',
          'flag': '🌍',
          'matchesCount': 15,
        },
        {
          'id': 'wta-tour',
          'name': 'WTA Tour',
          'country': 'International',
          'flag': '🌍',
          'matchesCount': 12,
        },
      ],
    };
    
    return leagues[sport] ?? [];
  }

  // Fetch matches by league
  Future<List<Map<String, dynamic>>> fetchMatches(String leagueId) async {
    await _simulateDelay();
    
    final teams = [
      'Manchester United', 'Liverpool', 'Chelsea', 'Arsenal',
      'Real Madrid', 'Barcelona', 'Atletico Madrid', 'Sevilla',
      'Bayern Munich', 'Borussia Dortmund', 'RB Leipzig', 'Bayer Leverkusen',
      'Juventus', 'AC Milan', 'Inter Milan', 'Napoli',
      'PSG', 'Marseille', 'Lyon', 'Monaco',
    ];
    
    final matches = List.generate(10, (index) {
      final homeTeam = teams[_random.nextInt(teams.length)];
      final awayTeam = teams[_random.nextInt(teams.length)];
      
      return {
        'id': 'match-$index',
        'homeTeam': homeTeam,
        'awayTeam': awayTeam,
        'homeScore': _random.nextInt(5),
        'awayScore': _random.nextInt(5),
        'status': _random.nextBool() ? 'live' : 'upcoming',
        'time': '${_random.nextInt(90)}\'',
        'date': DateTime.now().add(Duration(hours: _random.nextInt(24))),
        'league': leagueId,
        'homeLogo': 'https://via.placeholder.com/40x40/1E3A8A/FFFFFF?text=${homeTeam.substring(0, 2)}',
        'awayLogo': 'https://via.placeholder.com/40x40/EA580C/FFFFFF?text=${awayTeam.substring(0, 2)}',
      };
    });
    
    return matches;
  }

  // Fetch match details
  Future<Map<String, dynamic>> fetchMatchDetails(String matchId) async {
    await _simulateDelay();
    
    return {
      'id': matchId,
      'homeTeam': 'Manchester United',
      'awayTeam': 'Liverpool',
      'homeScore': 2,
      'awayScore': 1,
      'status': 'live',
      'minute': 67,
      'date': DateTime.now(),
      'venue': 'Old Trafford',
      'attendance': 74140,
      'referee': 'Michael Oliver',
      'homePossession': 52,
      'awayPossession': 48,
      'homeShots': 16,
      'awayShots': 12,
      'homeShotsOnTarget': 6,
      'awayShotsOnTarget': 4,
      'homeCorners': 8,
      'awayCorners': 5,
      'homeFouls': 12,
      'awayFouls': 8,
      'homeYellowCards': 2,
      'awayYellowCards': 1,
      'homeRedCards': 0,
      'awayRedCards': 0,
      'goalScorers': [
        {
          'player': 'Bruno Fernandes',
          'team': 'home',
          'minute': 23,
          'type': 'goal',
        },
        {
          'player': 'Mohamed Salah',
          'team': 'away',
          'minute': 45,
          'type': 'goal',
        },
        {
          'player': 'Marcus Rashford',
          'team': 'home',
          'minute': 67,
          'type': 'goal',
        },
      ],
      'cards': [
        {
          'player': 'Casemiro',
          'team': 'home',
          'minute': 34,
          'type': 'yellow',
        },
        {
          'player': 'Virgil van Dijk',
          'team': 'away',
          'minute': 56,
          'type': 'yellow',
        },
      ],
      'substitutions': [
        {
          'playerOut': 'Christian Eriksen',
          'playerIn': 'Scott McTominay',
          'team': 'home',
          'minute': 65,
        },
      ],
      'lineups': {
        'home': [
          'Andre Onana',
          'Diogo Dalot',
          'Raphael Varane',
          'Lisandro Martinez',
          'Luke Shaw',
          'Casemiro',
          'Christian Eriksen',
          'Bruno Fernandes',
          'Antony',
          'Marcus Rashford',
          'Rasmus Hojlund',
        ],
        'away': [
          'Alisson Becker',
          'Trent Alexander-Arnold',
          'Ibrahima Konate',
          'Virgil van Dijk',
          'Andy Robertson',
          'Fabinho',
          'Thiago Alcantara',
          'Mohamed Salah',
          'Darwin Nunez',
          'Luis Diaz',
          'Cody Gakpo',
        ],
      },
    };
  }

  // Fetch upcoming matches
  Future<List<Map<String, dynamic>>> fetchUpcoming() async {
    await _simulateDelay();
    
    final upcomingMatches = List.generate(15, (index) {
      final teams = [
        'Manchester City', 'Arsenal', 'Chelsea', 'Tottenham',
        'Real Madrid', 'Barcelona', 'Atletico Madrid', 'Sevilla',
        'Bayern Munich', 'Borussia Dortmund', 'RB Leipzig', 'Bayer Leverkusen',
        'Juventus', 'AC Milan', 'Inter Milan', 'Napoli',
        'PSG', 'Marseille', 'Lyon', 'Monaco',
      ];
      
      final homeTeam = teams[_random.nextInt(teams.length)];
      final awayTeam = teams[_random.nextInt(teams.length)];
      
      return {
        'id': 'upcoming-$index',
        'homeTeam': homeTeam,
        'awayTeam': awayTeam,
        'date': DateTime.now().add(Duration(days: index + 1, hours: _random.nextInt(24))),
        'league': 'Premier League',
        'status': 'upcoming',
        'homeLogo': 'https://via.placeholder.com/40x40/1E3A8A/FFFFFF?text=${homeTeam.substring(0, 2)}',
        'awayLogo': 'https://via.placeholder.com/40x40/EA580C/FFFFFF?text=${awayTeam.substring(0, 2)}',
      };
    });
    
    return upcomingMatches;
  }
}