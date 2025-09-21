import 'package:flutter/foundation.dart';

/// Firebase configuration loaded from environment variables
class FirebaseConfig {
  // Firebase Project Configuration
  static const String projectId = String.fromEnvironment('FIREBASE_PROJECT_ID');
  
  static const String storageBucket = String.fromEnvironment('FIREBASE_STORAGE_BUCKET');
  
  static const String messagingSenderId = String.fromEnvironment('FIREBASE_MESSAGING_SENDER_ID');

  // Firebase API Keys (Platform Specific)
  static const String webApiKey = String.fromEnvironment('FIREBASE_WEB_API_KEY');
  
  static const String androidApiKey = String.fromEnvironment('FIREBASE_ANDROID_API_KEY');
  
  static const String iosApiKey = String.fromEnvironment('FIREBASE_IOS_API_KEY');

  // Firebase App IDs (Platform Specific)
  static const String webAppId = String.fromEnvironment('FIREBASE_WEB_APP_ID');
  
  static const String androidAppId = String.fromEnvironment('FIREBASE_ANDROID_APP_ID');
  
  static const String iosAppId = String.fromEnvironment('FIREBASE_IOS_APP_ID');
  
  static const String macosAppId = String.fromEnvironment('FIREBASE_MACOS_APP_ID');
  
  static const String windowsAppId = String.fromEnvironment('FIREBASE_WINDOWS_APP_ID');

  // Firebase Auth Domain
  static const String authDomain = String.fromEnvironment('FIREBASE_AUTH_DOMAIN');

  // iOS Bundle ID
  static const String iosBundleId = String.fromEnvironment('IOS_BUNDLE_ID');

  /// Get the appropriate API key for the current platform
  static String get apiKey {
    if (kIsWeb) {
      return webApiKey;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return androidApiKey;
      case TargetPlatform.iOS:
      case TargetPlatform.macOS:
        return iosApiKey;
      case TargetPlatform.windows:
        return webApiKey;
      default:
        return webApiKey;
    }
  }

  /// Get the appropriate App ID for the current platform
  static String get appId {
    if (kIsWeb) {
      return webAppId;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return androidAppId;
      case TargetPlatform.iOS:
        return iosAppId;
      case TargetPlatform.macOS:
        return macosAppId;
      case TargetPlatform.windows:
        return windowsAppId;
      default:
        return webAppId;
    }
  }
}
