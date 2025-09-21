import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService {
  static const String _onboardingCompletedKey = 'onboarding_completed';
  static const String _firstTimeUserKey = 'first_time_user';

  static SharedPreferences? _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static SharedPreferences get prefs {
    if (_prefs == null) {
      throw Exception('LocalStorageService not initialized. Call init() first.');
    }
    return _prefs!;
  }

  // Onboarding completion
  static Future<bool> setOnboardingCompleted(bool completed) async {
    return await prefs.setBool(_onboardingCompletedKey, completed);
  }

  static bool getOnboardingCompleted() {
    return prefs.getBool(_onboardingCompletedKey) ?? false;
  }

  // First time user detection
  static Future<bool> setFirstTimeUser(bool isFirstTime) async {
    return await prefs.setBool(_firstTimeUserKey, isFirstTime);
  }

  static bool getFirstTimeUser() {
    return prefs.getBool(_firstTimeUserKey) ?? true;
  }

  // Clear all onboarding data (useful for testing or reset)
  static Future<void> clearOnboardingData() async {
    await prefs.remove(_onboardingCompletedKey);
    await prefs.remove(_firstTimeUserKey);
  }

  // Check if user should see onboarding
  static bool shouldShowOnboarding() {
    // TEMPORARY: Always show onboarding for testing
    return true;
    // Original logic: return getFirstTimeUser() && !getOnboardingCompleted();
  }
}
