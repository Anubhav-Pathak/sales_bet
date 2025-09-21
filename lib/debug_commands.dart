import 'package:flutter/foundation.dart';
import 'core/services/debug_helper.dart';

/// Debug commands that can be called from the terminal or debug console
class DebugCommands {
  /// Reset onboarding state
  static Future<void> resetOnboarding() async {
    if (kDebugMode) {
      await DebugHelper.resetOnboarding();
      debugPrint('✅ Onboarding reset complete! Restart the app to see onboarding.');
    }
  }

  /// Show current state
  static void showState() {
    if (kDebugMode) {
      DebugHelper.showOnboardingState();
    }
  }

  /// Reset all data
  static Future<void> resetAll() async {
    if (kDebugMode) {
      await DebugHelper.resetAllData();
      debugPrint('✅ All data reset complete! Restart the app.');
    }
  }
}
