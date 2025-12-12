import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:livefeed/utils/constants.dart';
import 'package:livefeed/utils/animations.dart';

class PrivacyPolicyScreen extends StatefulWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  State<PrivacyPolicyScreen> createState() => _PrivacyPolicyScreenState();
}

class _PrivacyPolicyScreenState extends State<PrivacyPolicyScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Privacy Policy',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            context.pop();
          },
        )
            .animate()
            .scale(
              duration: 200.ms,
              curve: Curves.easeOut,
            ),
      ),
      body: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.defaultPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              _buildHeader(),
              
              const SizedBox(height: 24),
              
              // Policy content
              _buildPolicyContent(),
              
              const SizedBox(height: 32),
              
              // Contact section
              _buildContactSection(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(24),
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
      child: Column(
        children: [
          Icon(
            Icons.privacy_tip,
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
              .shimmer(
                duration: 2000.ms,
                curve: Curves.easeInOut,
                delay: 600.ms,
              ),
          
          const SizedBox(height: 16),
          
          Text(
            'Privacy Policy',
            style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                  fontWeight: FontWeight.bold,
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
          
          const SizedBox(height: 8),
          
          Text(
            'Last updated: December 2025',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.secondary,
                ),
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
        .fadeIn(duration: 600.ms)
        .slideY(
          duration: 600.ms,
          begin: -0.3,
          end: 0,
          curve: Curves.easeOut,
        );
  }

  Widget _buildPolicyContent() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(AppConstants.borderRadius),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).colorScheme.primary.withOpacity(0.05),
            blurRadius: 10,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Main policy text
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceVariant.withOpacity(0.5),
              borderRadius: BorderRadius.circular(AppConstants.borderRadius),
              border: Border.all(
                color: Theme.of(context).colorScheme.secondary.withOpacity(0.2),
                width: 1,
              ),
            ),
            child: Text(
              AppConstants.privacyPolicy,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    height: 1.6,
                  ),
              textAlign: TextAlign.center,
            )
                .animate()
                .fadeIn(duration: 600.ms, delay: 200.ms)
                .slideY(
                  duration: 600.ms,
                  begin: 0.3,
                  end: 0,
                  curve: Curves.easeOut,
                  delay: 200.ms,
                )
                .then()
                .shimmer(
                  duration: 3000.ms,
                  curve: Curves.easeInOut,
                  delay: 800.ms,
                ),
          ),
          
          const SizedBox(height: 32),
          
          // Data Collection Section
          _buildSection(
            title: 'Data Collection',
            content:
                'LiveFeed does not collect, store, or process any personal data from users. The app functions as a display interface for sports data obtained from external APIs.',
            icon: Icons.data_usage,
          ),
          
          const SizedBox(height: 24),
          
          // External Links Section
          _buildSection(
            title: 'External Links',
            content:
                'This app contains affiliate links to external betting websites. These links are clearly marked and users click them at their own discretion. We are not responsible for the content or practices of external websites.',
            icon: Icons.link,
          ),
          
          const SizedBox(height: 24),
          
          // Age Restriction Section
          _buildSection(
            title: 'Age Restriction',
            content:
                'Users must be 18 years or older to access betting promotions and affiliate links. We encourage responsible gambling and compliance with local laws.',
            icon: Icons.warning,
          ),
          
          const SizedBox(height: 24),
          
          // Third Party Services Section
          _buildSection(
            title: 'Third Party Services',
            content:
                'LiveFeed uses external sports data APIs to provide match information, scores, and statistics. We do not control or own this data.',
            icon: Icons.cloud,
          ),
          
          const SizedBox(height: 24),
          
          // Security Section
          _buildSection(
            title: 'Security',
            content:
                'We implement appropriate security measures to protect against unauthorized access to the app. However, no method of transmission over the Internet is 100% secure.',
            icon: Icons.security,
          ),
          
          const SizedBox(height: 24),
          
          // Changes Section
          _buildSection(
            title: 'Changes to This Policy',
            content:
                'We may update our privacy policy from time to time. We will notify you of any changes by posting the new policy on this page.',
            icon: Icons.update,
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

  Widget _buildSection({
    required String title,
    required String content,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceVariant.withOpacity(0.3),
        borderRadius: BorderRadius.circular(AppConstants.borderRadius),
        border: Border.all(
          color: Theme.of(context).colorScheme.secondary.withOpacity(0.1),
          width: 1,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Theme.of(context).colorScheme.secondary.withOpacity(0.1),
            ),
            child: Icon(
              icon,
              color: Theme.of(context).colorScheme.secondary,
              size: 20,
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
                  title,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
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
                
                const SizedBox(height: 8),
                
                Text(
                  content,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        height: 1.6,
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
        .fadeIn(duration: 300.ms)
        .slideY(
          duration: 300.ms,
          begin: 0.2,
          end: 0,
          curve: Curves.easeOut,
        );
  }

  Widget _buildContactSection() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Theme.of(context).colorScheme.primary.withOpacity(0.1),
            Theme.of(context).colorScheme.secondary.withOpacity(0.1),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(AppConstants.largeBorderRadius),
        border: Border.all(
          color: Theme.of(context).colorScheme.secondary.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          Icon(
            Icons.contact_support,
            size: 48,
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
              .bounce(
                duration: 1000.ms,
                curve: Curves.easeInOut,
                delay: 600.ms,
              ),
          
          const SizedBox(height: 16),
          
          Text(
            'Questions?',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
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
          
          const SizedBox(height: 8),
          
          Text(
            'If you have any questions about this Privacy Policy, please contact us through the app settings.',
            style: Theme.of(context).textTheme.bodyMedium,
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
          
          const SizedBox(height: 16),
          
          ElevatedButton(
            onPressed: () {
              context.go('/settings');
            },
            child: const Text('Contact Support'),
          )
              .animate()
              .scale(
                duration: 400.ms,
                begin: const Offset(0.8, 0.8),
                end: const Offset(1, 1),
                curve: Curves.easeOutBack,
                delay: 500.ms,
              ),
        ],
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
}