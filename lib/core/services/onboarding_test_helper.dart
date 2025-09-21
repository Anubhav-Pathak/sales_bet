import 'local_storage_service.dart';

/// Helper class for testing onboarding functionality
class OnboardingTestHelper {
  /// Reset onboarding state to simulate first-time user
  static Future<void> resetOnboarding() async {
    await LocalStorageService.clearOnboardingData();
  }

  /// Simulate completed onboarding
  static Future<void> completeOnboarding() async {
    await LocalStorageService.setOnboardingCompleted(true);
    await LocalStorageService.setFirstTimeUser(false);
  }

  /// Check current onboarding state
  static Map<String, bool> getOnboardingState() {
    return {
      'isFirstTimeUser': LocalStorageService.getFirstTimeUser(),
      'onboardingCompleted': LocalStorageService.getOnboardingCompleted(),
      'shouldShowOnboarding': LocalStorageService.shouldShowOnboarding(),
    };
  }
}
