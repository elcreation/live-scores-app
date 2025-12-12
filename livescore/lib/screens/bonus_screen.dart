import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:livefeed/utils/constants.dart';
import 'package:livefeed/utils/animations.dart';
import 'package:livefeed/widgets/animated_1xbet_logo.dart';
import 'package:livefeed/widgets/bottom_nav.dart';
import 'package:url_launcher/url_launcher.dart';

class BonusScreen extends StatefulWidget {
  const BonusScreen({super.key});

  @override
  State<BonusScreen> createState() => _BonusScreenState();
}

class _BonusScreenState extends State<BonusScreen> {
  bool _codeCopied = false;

  Future<void> _copyCode() async {
    await Clipboard.setData(const ClipboardData(text: AppConstants.bonusCode));
    setState(() {
      _codeCopied = true;
    });
    
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _codeCopied = false;
        });
      }
    });
  }

  Future<void> _claimBonus() async {
    final uri = Uri.parse(AppConstants.bonusUrl);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Could not open ${AppConstants.bonusUrl}'),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Bonus Offer',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.defaultPadding),
          child: Column(
            children: [
              // 1xBet logo with animation
              const Animated1xBetLogo(size: 250)
                  .animate()
                  .fadeIn(duration: 800.ms)
                  .slideY(
                    duration: 800.ms,
                    begin: -0.3,
                    end: 0,
                    curve: Curves.easeOut,
                  )
                  .then()
                  .shimmer(
                    duration: 3000.ms,
                    curve: Curves.easeInOut,
                    delay: 1000.ms,
                  ),
              
              const SizedBox(height: 32),
              
              // Main bonus card
              _buildBonusCard(),
              
              const SizedBox(height: 24),
              
              // Features list
              _buildFeaturesList(),
              
              const SizedBox(height: 24),
              
              // Promo code section
              _buildPromoCodeSection(),
              
              const SizedBox(height: 32),
              
              // Action buttons
              _buildActionButtons(),
              
              const SizedBox(height: 24),
              
              // Disclaimer
              _buildDisclaimer(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNav(
        currentRoute: GoRouter.of(context).location,
      ),
    );
  }

  Widget _buildBonusCard() {
    return Container(
      padding: const EdgeInsets.all(24),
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
            blurRadius: 20,
            spreadRadius: 5,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            '200% BONUS',
            style: Theme.of(context).textTheme.displayMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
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
          
          const SizedBox(height: 8),
          
          Text(
            'on your first deposit',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: Colors.white.withOpacity(0.9),
                ),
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
          
          const SizedBox(height: 16),
          
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(30),
            ),
            child: Text(
              'UP TO \$100',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 1.5,
                  ),
            )
                .animate()
                .fadeIn(duration: 400.ms, delay: 600.ms)
                .slideY(
                  duration: 400.ms,
                  begin: 0.2,
                  end: 0,
                  curve: Curves.easeOut,
                  delay: 600.ms,
                ),
          ),
        ],
      ),
    )
        .animate()
        .scale(
          duration: 800.ms,
          begin: const Offset(0.8, 0.8),
          end: const Offset(1, 1),
          curve: Curves.easeOutBack,
        )
        .then()
        .custom(
          duration: 3000.ms,
          builder: (context, value, child) {
            return Transform(
              transform: Matrix4.identity()
                ..setEntry(3, 2, 0.001)
                ..rotateY(value * 0.05),
              alignment: Alignment.center,
              child: child,
            );
          },
        );
  }

  Widget _buildFeaturesList() {
    final features = [
      {
        'icon': Icons.sports_soccer,
        'title': 'Sports Betting',
        'description': 'Perfect for sports enthusiasts',
      },
      {
        'icon': Icons.casino,
        'title': 'Casino Games',
        'description': 'Slots, table games, and live dealers',
      },
      {
        'icon': Icons.live_tv,
        'title': 'Live Streaming',
        'description': 'Watch matches while betting',
      },
      {
        'icon': Icons.phone_android,
        'title': 'Mobile App',
        'description': 'Bet anywhere, anytime',
      },
    ];
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'What You Get',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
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
        
        ...features.map((feature) => _buildFeatureItem(feature)).toList(),
      ],
    );
  }

  Widget _buildFeatureItem(Map<String, dynamic> feature) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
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
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Theme.of(context).colorScheme.secondary.withOpacity(0.1),
            ),
            child: Icon(
              feature['icon'] as IconData,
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
          
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  feature['title'] as String,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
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
                
                const SizedBox(height: 4),
                
                Text(
                  feature['description'] as String,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context).colorScheme.secondary,
                      ),
                )
                    .animate()
                    .fadeIn(duration: 400.ms, delay: 300.ms)
                    .slideX(
                      duration: 400.ms,
                      begin: 0.2,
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
        .fadeIn(duration: 300.ms)
        .slideY(
          duration: 300.ms,
          begin: 0.2,
          end: 0,
          curve: Curves.easeOut,
        );
  }

  Widget _buildPromoCodeSection() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(AppConstants.largeBorderRadius),
        border: Border.all(
          color: Theme.of(context).colorScheme.secondary.withOpacity(0.3),
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).colorScheme.secondary.withOpacity(0.1),
            blurRadius: 15,
            spreadRadius: 3,
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            'Your Promo Code',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          )
              .animate()
              .fadeIn(duration: 400.ms)
              .slideY(
                duration: 400.ms,
                begin: -0.3,
                end: 0,
                curve: Curves.easeOut,
              ),
          
          const SizedBox(height: 16),
          
          // Promo code display
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Theme.of(context).colorScheme.primary,
                  Theme.of(context).colorScheme.primary.withOpacity(0.8),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Theme.of(context).colorScheme.primary.withOpacity(0.3),
                  blurRadius: 10,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  AppConstants.bonusCode,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 2,
                      ),
                )
                    .animate()
                    .fadeIn(duration: 600.ms, delay: 200.ms)
                    .scale(
                      duration: 600.ms,
                      begin: const Offset(0.8, 0.8),
                      end: const Offset(1, 1),
                      curve: Curves.elasticOut,
                      delay: 200.ms,
                    )
                    .then()
                    .shimmer(
                      duration: 2000.ms,
                      curve: Curves.easeInOut,
                      delay: 800.ms,
                    ),
                
                const SizedBox(width: 16),
                
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withOpacity(0.2),
                  ),
                  child: Icon(
                    Icons.confirmation_number,
                    color: Colors.white,
                    size: 20,
                  )
                      .animate()
                      .rotate(
                        duration: 1000.ms,
                        curve: Curves.easeInOut,
                        delay: 400.ms,
                      )
                      .then()
                      .shake(
                        duration: 500.ms,
                        curve: Curves.easeInOut,
                        delay: 1400.ms,
                      ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Copy instructions
          Text(
            'Copy this code and use it during registration',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.secondary,
                ),
            textAlign: TextAlign.center,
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
    )
        .animate()
        .scale(
          duration: 600.ms,
          begin: const Offset(0.9, 0.9),
          end: const Offset(1, 1),
          curve: Curves.easeOutBack,
        )
        .then()
        .custom(
          duration: 4000.ms,
          builder: (context, value, child) {
            return Transform(
              transform: Matrix4.identity()
                ..setEntry(3, 2, 0.001)
                ..rotateY(value * 0.03),
              alignment: Alignment.center,
              child: child,
            );
          },
        );
  }

  Widget _buildActionButtons() {
    return Column(
      children: [
        // Copy Code Button
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.secondary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: _copyCode,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  _codeCopied ? Icons.check : Icons.content_copy,
                  size: 20,
                )
                    .animate(
                      target: _codeCopied ? 1 : 0,
                    )
                    .scale(
                      duration: 200.ms,
                      curve: Curves.easeOut,
                    ),
                
                const SizedBox(width: 8),
                
                Text(
                  _codeCopied ? 'Code Copied!' : 'Copy Code',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                )
                    .animate(
                      target: _codeCopied ? 1 : 0,
                    )
                    .fadeIn(duration: 200.ms)
                    .scale(
                      duration: 200.ms,
                      curve: Curves.easeOut,
                    ),
              ],
            ),
          )
              .animate()
              .scale(
                duration: 600.ms,
                begin: const Offset(0.9, 0.9),
                end: const Offset(1, 1),
                curve: Curves.easeOutBack,
              )
              .then()
              .shimmer(
                duration: 2000.ms,
                curve: Curves.easeInOut,
                delay: 600.ms,
              ),
        ),
        
        const SizedBox(height: 16),
        
        // Claim Bonus Button
        SizedBox(
          width: double.infinity,
          child: OutlinedButton(
            style: OutlinedButton.styleFrom(
              foregroundColor: Theme.of(context).colorScheme.secondary,
              side: BorderSide(
                color: Theme.of(context).colorScheme.secondary,
                width: 2,
              ),
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: _claimBonus,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Claim Bonus Now',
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
                
                const SizedBox(width: 8),
                
                Icon(Icons.arrow_forward)
                    .animate()
                    .fadeIn(duration: 400.ms, delay: 300.ms)
                    .slideX(
                      duration: 400.ms,
                      begin: -0.2,
                      end: 0,
                      curve: Curves.easeOut,
                      delay: 300.ms,
                    )
                    .then()
                    .slideX(
                      duration: 1000.ms,
                      begin: 0,
                      end: 0.2,
                      curve: Curves.easeInOut,
                      delay: 700.ms,
                    )
                    .then()
                    .slideX(
                      duration: 1000.ms,
                      begin: 0.2,
                      end: 0,
                      curve: Curves.easeInOut,
                    ),
              ],
            ),
          )
              .animate()
              .scale(
                duration: 600.ms,
                begin: const Offset(0.9, 0.9),
                end: const Offset(1, 1),
                curve: Curves.easeOutBack,
                delay: 200.ms,
              ),
        ),
      ],
    );
  }

  Widget _buildDisclaimer() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceVariant.withOpacity(0.5),
        borderRadius: BorderRadius.circular(AppConstants.borderRadius),
      ),
      child: Column(
        children: [
          Icon(
            Icons.info_outline,
            color: Theme.of(context).colorScheme.secondary,
            size: 24,
          )
              .animate()
              .fadeIn(duration: 400.ms)
              .scale(
                duration: 400.ms,
                begin: const Offset(0, 0),
                end: const Offset(1, 1),
                curve: Curves.easeOut,
              ),
          
          const SizedBox(height: 8),
          
          Text(
            'Terms & Conditions',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          )
              .animate()
              .fadeIn(duration: 400.ms, delay: 200.ms)
              .slideY(
                duration: 400.ms,
                begin: 0.2,
                end: 0,
                curve: Curves.easeOut,
                delay: 200.ms,
              ),
          
          const SizedBox(height: 8),
          
          Text(
            '18+ only. Terms and conditions apply. Please gamble responsibly. This promotion is subject to 1xBet terms and conditions.',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.secondary,
                ),
            textAlign: TextAlign.center,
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
}