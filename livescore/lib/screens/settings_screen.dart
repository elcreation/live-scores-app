import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:livefeed/utils/constants.dart';
import 'package:livefeed/utils/animations.dart';
import 'package:livefeed/widgets/bottom_nav.dart';
import 'package:livefeed/services/language_service.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String _selectedLanguage = 'en';

  @override
  void initState() {
    super.initState();
    _loadLanguage();
  }

  void _loadLanguage() {
    final languageService = LanguageService();
    _selectedLanguage = languageService.currentLocale.languageCode;
  }

  void _changeLanguage(String languageCode) {
    final languageService = LanguageService();
    languageService.setLocale(Locale(languageCode));
    setState(() {
      _selectedLanguage = languageCode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Settings',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.defaultPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Profile section
              _buildProfileSection(),
              
              const SizedBox(height: 24),
              
              // Settings sections
              _buildSettingsSection(),
              
              const SizedBox(height: 24),
              
              // App info section
              _buildAppInfoSection(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNav(
        currentRoute: GoRouter.of(context).location,
      ),
    );
  }

  Widget _buildProfileSection() {
    return Container(
      padding: const EdgeInsets.all(20),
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
            blurRadius: 15,
            spreadRadius: 3,
          ),
        ],
      ),
      child: Row(
        children: [
          // Avatar
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [
                  Theme.of(context).colorScheme.primary,
                  Theme.of(context).colorScheme.secondary,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: Theme.of(context).colorScheme.primary.withOpacity(0.3),
                  blurRadius: 15,
                  spreadRadius: 3,
                ),
              ],
            ),
            child: const Icon(
              Icons.person,
              size: 40,
              color: Colors.white,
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
          
          const SizedBox(width: 20),
          
          // User info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Sports Fan',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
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
                
                const SizedBox(height: 4),
                
                Text(
                  'LiveFeed Premium User',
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
                
                const SizedBox(height: 8),
                
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.secondary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'Pro Member',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: Theme.of(context).colorScheme.secondary,
                          fontWeight: FontWeight.bold,
                        ),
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

  Widget _buildSettingsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Preferences',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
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
        
        const SizedBox(height: 16),
        
        // Language setting
        _buildSettingItem(
          icon: Icons.language,
          title: 'Language',
          subtitle: 'Choose your preferred language',
          trailing: _buildLanguageSelector(),
          onTap: () {
            _showLanguageDialog();
          },
        ),
        
        const SizedBox(height: 12),
        
        // Notifications
        _buildSettingItem(
          icon: Icons.notifications,
          title: 'Notifications',
          subtitle: 'Match alerts and updates',
          trailing: Switch(
            value: true,
            onChanged: (value) {
              // Handle notification toggle
            },
            activeColor: Theme.of(context).colorScheme.secondary,
          ),
          onTap: () {},
        ),
        
        const SizedBox(height: 12),
        
        // Dark mode
        _buildSettingItem(
          icon: Icons.dark_mode,
          title: 'Dark Mode',
          subtitle: 'Always on for premium experience',
          trailing: Switch(
            value: true,
            onChanged: (value) {
              // Handle dark mode toggle
            },
            activeColor: Theme.of(context).colorScheme.secondary,
          ),
          onTap: () {},
        ),
        
        const SizedBox(height: 12),
        
        // Auto refresh
        _buildSettingItem(
          icon: Icons.refresh,
          title: 'Auto Refresh',
          subtitle: 'Update live scores automatically',
          trailing: Switch(
            value: true,
            onChanged: (value) {
              // Handle auto refresh toggle
            },
            activeColor: Theme.of(context).colorScheme.secondary,
          ),
          onTap: () {},
        ),
      ],
    );
  }

  Widget _buildSettingItem({
    required IconData icon,
    required String title,
    required String subtitle,
    Widget? trailing,
    required VoidCallback onTap,
  }) {
    return AppAnimations.rippleEffect(
      Container(
        padding: const EdgeInsets.all(16),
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
            // Icon
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Theme.of(context).colorScheme.secondary.withOpacity(0.1),
              ),
              child: Icon(
                icon,
                color: Theme.of(context).colorScheme.secondary,
                size: 24,
              )
                  .animate()
                  .scale(
                    duration: 400.ms,
                    begin: const Offset(0, 0),
                    end: const Offset(1, 1),
                    curve: Curves.elasticOut,
                  )
                  .then()
                  .shake(
                    duration: 500.ms,
                    curve: Curves.easeInOut,
                    delay: 400.ms,
                  ),
            ),
            
            const SizedBox(width: 16),
            
            // Text content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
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
                  
                  const SizedBox(height: 4),
                  
                  Text(
                    subtitle,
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
            
            // Trailing widget
            if (trailing != null)
              trailing
                  .animate()
                  .fadeIn(duration: 400.ms, delay: 400.ms)
                  .slideX(
                    duration: 400.ms,
                    begin: 0.2,
                    end: 0,
                    curve: Curves.easeOut,
                    delay: 400.ms,
                  ),
          ],
        ),
      ),
      onTap: onTap,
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

  Widget _buildLanguageSelector() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.secondary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            _selectedLanguage.toUpperCase(),
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: Theme.of(context).colorScheme.secondary,
                  fontWeight: FontWeight.bold,
                ),
          )
              .animate()
              .fadeIn(duration: 200.ms),
          
          const SizedBox(width: 4),
          
          Icon(
            Icons.arrow_drop_down,
            color: Theme.of(context).colorScheme.secondary,
            size: 16,
          )
              .animate()
              .fadeIn(duration: 200.ms, delay: 100.ms),
        ],
      ),
    );
  }

  void _showLanguageDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Choose Language',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildLanguageOption('English', 'en'),
            _buildLanguageOption('Русский', 'ru'),
            _buildLanguageOption('Español', 'es'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
        ],
      ),
    );
  }

  Widget _buildLanguageOption(String name, String code) {
    return AppAnimations.rippleEffect(
      Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        decoration: BoxDecoration(
          color: _selectedLanguage == code
              ? Theme.of(context).colorScheme.secondary.withOpacity(0.1)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Text(
              _getFlagEmoji(code),
              style: const TextStyle(fontSize: 24),
            )
                .animate()
                .scale(
                  duration: 300.ms,
                  curve: Curves.easeOut,
                ),
            
            const SizedBox(width: 12),
            
            Text(
              name,
              style: Theme.of(context).textTheme.bodyLarge,
            )
                .animate()
                .fadeIn(duration: 300.ms, delay: 100.ms)
                .slideX(
                  duration: 300.ms,
                  begin: -0.2,
                  end: 0,
                  curve: Curves.easeOut,
                  delay: 100.ms,
                ),
            
            if (_selectedLanguage == code)
              const Spacer()
            else
              const SizedBox(),
            
            if (_selectedLanguage == code)
              Icon(
                Icons.check,
                color: Theme.of(context).colorScheme.secondary,
              )
                  .animate()
                  .scale(
                    duration: 300.ms,
                    begin: const Offset(0, 0),
                    end: const Offset(1, 1),
                    curve: Curves.elasticOut,
                    delay: 200.ms,
                  ),
          ],
        ),
      ),
      onTap: () {
        _changeLanguage(code);
        Navigator.pop(context);
      },
    );
  }

  String _getFlagEmoji(String code) {
    switch (code) {
      case 'en':
        return '🇺🇸';
      case 'ru':
        return '🇷🇺';
      case 'es':
        return '🇪🇸';
      default:
        return '🏴';
    }
  }

  Widget _buildAppInfoSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'App Information',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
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
        
        // About
        _buildSettingItem(
          icon: Icons.info,
          title: 'About LiveFeed',
          subtitle: 'Version ${AppConstants.appVersion}',
          onTap: () {
            _showAboutDialog();
          },
        ),
        
        const SizedBox(height: 12),
        
        // Privacy Policy
        _buildSettingItem(
          icon: Icons.privacy_tip,
          title: 'Privacy Policy',
          subtitle: 'How we protect your data',
          onTap: () {
            context.go('/privacy');
          },
        ),
        
        const SizedBox(height: 12),
        
        // Terms of Use
        _buildSettingItem(
          icon: Icons.description,
          title: 'Terms of Use',
          subtitle: 'App usage terms and conditions',
          onTap: () {
            // Navigate to terms screen
          },
        ),
        
        const SizedBox(height: 12),
        
        // Contact Support
        _buildSettingItem(
          icon: Icons.support,
          title: 'Contact Support',
          subtitle: 'Get help and report issues',
          onTap: () {
            _showSupportDialog();
          },
        ),
      ],
    );
  }

  void _showAboutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'About LiveFeed',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.sports_soccer,
              size: 64,
              color: Colors.blue,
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
              'LiveFeed',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            )
                .animate()
                .fadeIn(duration: 400.ms, delay: 300.ms),
            
            const SizedBox(height: 8),
            
            Text(
              'Version ${AppConstants.appVersion}',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.secondary,
                  ),
            )
                .animate()
                .fadeIn(duration: 400.ms, delay: 400.ms),
            
            const SizedBox(height: 16),
            
            Text(
              'Your ultimate sports companion for real-time updates, live scores, and match statistics. Stay connected with your favorite sports and teams.',
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            )
                .animate()
                .fadeIn(duration: 400.ms, delay: 500.ms)
                .slideY(
                  duration: 400.ms,
                  begin: 0.3,
                  end: 0,
                  curve: Curves.easeOut,
                  delay: 500.ms,
                ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showSupportDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Contact Support',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.support_agent,
              size: 64,
              color: Theme.of(context).colorScheme.secondary,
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
              'Need Help?',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            )
                .animate()
                .fadeIn(duration: 400.ms, delay: 300.ms),
            
            const SizedBox(height: 8),
            
            Text(
              'For support, please visit our website or contact us through the app. Our team is available 24/7 to help you.',
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            )
                .animate()
                .fadeIn(duration: 400.ms, delay: 400.ms)
                .slideY(
                  duration: 400.ms,
                  begin: 0.3,
                  end: 0,
                  curve: Curves.easeOut,
                  delay: 400.ms,
                ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}