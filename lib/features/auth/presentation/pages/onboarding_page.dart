import 'package:flutter/material.dart';

import '../../../../core/navigation/app_router.dart';
import '../../../../core/services/local_storage_service.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/common/presentation/widgets/animations/onboarding_animations.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<OnboardingData> _onboardingData = [
    OnboardingData(
      title: 'No-Loss Betting System',
      description: 'Experience revolutionary betting where you can win big but never lose your initial investment. Our smart system protects your capital while maximizing your earning potential.',
      image: Icons.shield,
      color: AppColors.success,
      animationAsset: OnboardingAnimations.noLossBetting,
    ),
    OnboardingData(
      title: 'Follow Your Teams',
      description: 'Stay connected with your favorite teams and athletes. Get real-time updates, performance insights, and exclusive content from the players you support.',
      image: Icons.sports_esports,
      color: AppColors.info,
      animationAsset: OnboardingAnimations.followTeams,
    ),
    OnboardingData(
      title: 'Earn Rewards',
      description: 'Turn your knowledge into earnings! Participate in challenges, make accurate predictions, and earn rewards based on your performance and engagement.',
      image: Icons.monetization_on,
      color: AppColors.warning,
      animationAsset: OnboardingAnimations.earnRewards,
    ),
    OnboardingData(
      title: 'Ready to Start?',
      description: 'Join thousands of users who are already winning with our no-loss betting system. Create your account and begin your journey today!',
      image: Icons.rocket_launch,
      color: AppColors.primary,
      animationAsset: OnboardingAnimations.welcome,
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentPage < _onboardingData.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _navigateToAuth();
    }
  }

  void _previousPage() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _navigateToAuth() async {
    // Mark onboarding as completed
    await LocalStorageService.setOnboardingCompleted(true);
    await LocalStorageService.setFirstTimeUser(false);
    
    Navigator.of(context).pushReplacementNamed(AppRouter.login);
  }

  void _skipOnboarding() async {
    // Mark onboarding as completed even when skipped
    await LocalStorageService.setOnboardingCompleted(true);
    await LocalStorageService.setFirstTimeUser(false);
    
    Navigator.of(context).pushReplacementNamed(AppRouter.login);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Skip button
            Padding(
              padding: const EdgeInsets.all(AppSpacing.spacingLarge),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (_currentPage > 0)
                    TextButton(
                      onPressed: _previousPage,
                      style: TextButton.styleFrom(
                        foregroundColor: Theme.of(context).colorScheme.primary,
                      ),
                      child: Text(
                        'Back',
                        style: AppTypography.textTheme.labelLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    )
                  else
                    const SizedBox(width: 60),
                  TextButton(
                    onPressed: _skipOnboarding,
                    style: TextButton.styleFrom(
                      foregroundColor: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                    child: Text(
                      'Skip',
                      style: AppTypography.textTheme.labelLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Page content
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemCount: _onboardingData.length,
                itemBuilder: (context, index) {
                  return _buildOnboardingPage(_onboardingData[index]);
                },
              ),
            ),

            // Page indicators and navigation
            Padding(
              padding: const EdgeInsets.all(AppSpacing.spacingXLarge),
              child: Column(
                children: [
                  // Page indicators
                  OnboardingAnimations.buildProgressIndicator(
                    currentPage: _currentPage,
                    totalPages: _onboardingData.length,
                    pageColors: _onboardingData.map((data) => data.color).toList(),
                  ),
                  const SizedBox(height: AppSpacing.spacingXLarge),

                  // Next/Get Started button
                  SizedBox(
                    width: double.infinity,
                    height: AppSpacing.buttonHeight,
                    child: ElevatedButton(
                      onPressed: _nextPage,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _onboardingData[_currentPage].color,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppSpacing.radiusMedium),
                        ),
                        elevation: 2,
                      ),
                      child: Text(
                        _currentPage == _onboardingData.length - 1
                            ? 'Get Started'
                            : 'Next',
                        style: AppTypography.textTheme.labelLarge?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOnboardingPage(OnboardingData data) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          minHeight: MediaQuery.of(context).size.height - 
                    MediaQuery.of(context).padding.top - 
                    MediaQuery.of(context).padding.bottom - 200, // Account for skip button and navigation
        ),
        child: IntrinsicHeight(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Animated Icon/Animation
              data.animationAsset != null
                  ? OnboardingAnimations.buildLottieAnimation(
                      assetPath: data.animationAsset!,
                      width: 200,
                      height: 200,
                    )
                  : OnboardingAnimations.buildAnimatedIcon(
                      icon: data.image,
                      color: data.color,
                      size: 60,
                    ),
              const SizedBox(height: AppSpacing.spacingXXLarge),

              // Title
              Text(
                data.title,
                style: AppTypography.textTheme.headlineMedium?.copyWith(
                  color: data.color,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.spacingLarge),

              // Description
              Text(
                data.description,
                style: AppTypography.textTheme.bodyLarge?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class OnboardingData {
  final String title;
  final String description;
  final IconData image;
  final Color color;
  final String? animationAsset;

  OnboardingData({
    required this.title,
    required this.description,
    required this.image,
    required this.color,
    this.animationAsset,
  });
}
