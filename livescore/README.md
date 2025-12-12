# LiveFeed - Premium Sports App

A premium Flutter application for real-time sports updates, live scores, and match statistics. Built with a focus on premium design, smooth animations, and excellent user experience.

## 🏆 Features

- **Real-time Sports Updates**: Live scores, match statistics, and event updates
- **20+ Sports Categories**: Football, Basketball, Tennis, MMA, and more
- **Premium UI/UX**: Dark mode first design with smooth animations
- **Live Match Tracking**: Real-time score updates and match events
- **Upcoming Matches**: Countdown timers and match schedules
- **Bonus Integration**: 1xBet promotional features with animated logo
- **Multi-language Support**: English, Russian, Spanish
- **Responsive Design**: Optimized for all screen sizes

## 🎨 Design Philosophy

LiveFeed follows a premium design philosophy inspired by top-tier sports apps like LiveScore and 1xBet:

- **Dark Mode First**: Sophisticated dark theme with strategic color accents
- **Smooth Animations**: Flutter Animate library for premium transitions
- **Professional Typography**: Inter and Poppins fonts for readability
- **Gradient Accents**: Strategic use of gradients for premium feel
- **Micro-interactions**: Subtle animations that enhance user experience

## 🛠 Technical Stack

### Core Technologies
- **Flutter**: Latest stable version with Material 3 support
- **Dart**: Modern language features and null safety
- **Go Router**: Advanced navigation and routing

### UI & Animations
- **Flutter Animate**: Smooth animations and transitions
- **Shimmer**: Loading state animations
- **Carousel Slider**: Smooth image carousels
- **Hero Animations**: Seamless screen transitions

### State Management
- **Provider**: Lightweight state management
- **FutureBuilder**: Async data handling

### Services
- **HTTP/Dio**: API communication
- **Shared Preferences**: Local storage
- **URL Launcher**: External link handling

## 📱 Screens

### 1. Splash Screen
- Animated LiveFeed logo with loading indicators
- Particle effects and smooth transitions
- App version display

### 2. Home Screen
- Live matches carousel with auto-play
- Quick access sports grid (8 categories)
- Upcoming matches with countdown timers
- Bonus promotional banner

### 3. Sports Screen
- All 20 sports categories in animated grid
- Each sport with custom icons and colors
- Match count indicators
- Hero animations for navigation

### 4. Leagues Screen
- Country flags and league information
- Match count per league
- Smooth scrolling list
- Search functionality ready

### 5. Matches Screen
- Filter tabs (All, Live, Upcoming, Completed)
- Live match indicators with pulse animation
- Team logos and scores
- Match status chips

### 6. Match Details Screen
- Comprehensive match information
- Live statistics with progress bars
- Match events timeline
- Team lineups
- Auto-refresh every 30 seconds

### 7. Upcoming Screen
- Sortable match list (Date, League)
- Countdown timers
- Match scheduling information
- League filtering

### 8. Bonus Screen
- Animated 1xBet logo
- 200% bonus promotion
- Promo code: 1x200p
- Copy code functionality
- Terms and conditions

### 9. Settings Screen
- Language selection (EN, RU, ES)
- Notification preferences
- Dark mode toggle
- App information
- Support contact

### 10. Privacy Policy Screen
- Comprehensive privacy information
- Legal compliance
- Contact information
- Animated sections

## 🎨 Color Palette

- **Primary**: Royal Blue (#1E3A8A)
- **Secondary**: Orange (#EA580C)
- **Accent**: Purple (#7C3AED)
- **Success**: Green (#059669)
- **Warning**: Amber (#D97706)
- **Error**: Red (#DC2626)

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (>=3.0.0)
- Dart SDK (>=3.0.0)
- Android Studio / Xcode
- Git

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/yourusername/livefeed.git
   cd livefeed
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

### Building for Production

```bash
# Android
flutter build apk --release

# iOS
flutter build ios --release
```

## 📁 Project Structure

```
lib/
├── main.dart                 # App entry point and routing
├── screens/                  # All app screens
│   ├── splash_screen.dart
│   ├── home_screen.dart
│   ├── sports_screen.dart
│   ├── leagues_screen.dart
│   ├── matches_screen.dart
│   ├── match_details_screen.dart
│   ├── upcoming_screen.dart
│   ├── bonus_screen.dart
│   ├── settings_screen.dart
│   └── privacy_policy_screen.dart
├── widgets/                  # Reusable UI components
│   ├── bottom_nav.dart
│   ├── sport_button.dart
│   ├── league_card.dart
│   ├── match_card.dart
│   ├── match_event_tile.dart
│   ├── animated_logo.dart
│   └── animated_1xbet_logo.dart
├── services/                 # Business logic and API
│   ├── api_service.dart
│   └── language_service.dart
├── themes/                   # App theming
│   └── app_theme.dart
├── utils/                    # Utilities and helpers
│   ├── constants.dart
│   └── animations.dart
```

## 🔧 Configuration

### API Configuration
Update the base URL in `lib/services/api_service.dart`:
```dart
static const String apiBaseUrl = 'https://your-api-endpoint.com/v1';
```

### Bonus Code Configuration
Update the promo code in `lib/utils/constants.dart`:
```dart
static const String bonusCode = 'your-promo-code';
static const String bonusUrl = 'https://your-affiliate-url.com';
```

## 🎯 Key Features Implementation

### Animations
- **Fade and Scale**: Smooth entrance animations
- **Slide Transitions**: Screen navigation animations
- **Pulse Effects**: Live indicators and notifications
- **Shimmer**: Loading states and premium effects
- **Hero Animations**: Seamless image transitions

### Data Management
- **Mock API Service**: Complete dummy data for all features
- **FutureBuilder**: Async data handling
- **State Management**: Provider pattern for simplicity
- **Error Handling**: Comprehensive error states

### Navigation
- **Go Router**: Advanced routing with parameters
- **Bottom Navigation**: Fixed navigation with animations
- **Hero Transitions**: Smooth screen transitions
- **Deep Linking**: Ready for deep link implementation

## 📱 Responsive Design

The app is fully responsive and optimized for:
- **Mobile Phones**: iOS and Android
- **Tablets**: Optimized layouts for larger screens
- **Different Orientations**: Portrait and landscape support

## 🔒 Privacy & Compliance

- **GDPR Compliant**: No personal data collection
- **Age Restrictions**: 18+ for betting promotions
- **Transparent Policies**: Clear privacy policy
- **External Links**: Clearly marked affiliate links

## 🚀 Performance Optimizations

- **Lazy Loading**: Efficient list rendering
- **Image Caching**: Network image optimization
- **Animation Performance**: Hardware-accelerated animations
- **Memory Management**: Proper disposal of controllers
- **Network Efficiency**: Optimized API calls

## 🧪 Testing

The app is ready for testing with:
- Unit test structure in place
- Widget testing framework
- Integration testing capabilities
- Mock services for testing

## 📈 Future Enhancements

Potential features for future versions:
- Push notifications for match updates
- User authentication and profiles
- Favorite teams and leagues
- Social sharing capabilities
- Advanced statistics and analytics
- Betting odds integration
- Live streaming support

## 🤝 Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- Material Design team for design guidelines
- Sports data providers for API inspiration
- Open source community for packages and tools

---

**LiveFeed** - Premium sports experience in your pocket! 🏆⚽🏀