import 'package:flutter/foundation.dart';
import 'local_storage_service.dart';

/// Debug helper for development and testing
class DebugHelper {
  /// Reset onboarding state to show onboarding again
  static Future<void> resetOnboarding() async {
    if (kDebugMode) {
      await LocalStorageService.clearOnboardingData();
      debugPrint('🔄 Onboarding state reset - next app launch will show onboarding');
    } else {
      debugPrint('❌ DebugHelper.resetOnboarding() only works in debug mode');
    }
  }

  /// Show current onboarding state
  static void showOnboardingState() {
    if (kDebugMode) {
      final state = {
        'isFirstTimeUser': LocalStorageService.getFirstTimeUser(),
        'onboardingCompleted': LocalStorageService.getOnboardingCompleted(),
        'shouldShowOnboarding': LocalStorageService.shouldShowOnboarding(),
      };
      debugPrint('📊 Current onboarding state: $state');
    }
  }

  /// Reset all app data (useful for testing)
  static Future<void> resetAllData() async {
    if (kDebugMode) {
      await LocalStorageService.clearOnboardingData();
      // Add other data clearing here as needed
      debugPrint('🗑️ All app data reset - next app launch will be like first time');
    } else {
      debugPrint('❌ DebugHelper.resetAllData() only works in debug mode');
    }
  }
}
