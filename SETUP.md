# Project Setup Guide

This guide will help you set up the project securely for development and deployment.

## Environment Configuration

### 1. Firebase Configuration

The project uses environment variables to securely manage Firebase credentials. Follow these steps:

#### For Development:
1. Copy the example environment file:
   ```bash
   cp .env.example .env
   ```

2. Update the `.env` file with your actual Firebase credentials:
   ```env
   # Firebase Project Configuration
   FIREBASE_PROJECT_ID=your-project-id
   FIREBASE_STORAGE_BUCKET=your-project-id.firebasestorage.app
   FIREBASE_MESSAGING_SENDER_ID=your-messaging-sender-id

   # Firebase API Keys (Platform Specific)
   FIREBASE_WEB_API_KEY=your-web-api-key
   FIREBASE_ANDROID_API_KEY=your-android-api-key
   FIREBASE_IOS_API_KEY=your-ios-api-key

   # Firebase App IDs (Platform Specific)
   FIREBASE_WEB_APP_ID=your-web-app-id
   FIREBASE_ANDROID_APP_ID=your-android-app-id
   FIREBASE_IOS_APP_ID=your-ios-app-id
   FIREBASE_MACOS_APP_ID=your-macos-app-id
   FIREBASE_WINDOWS_APP_ID=your-windows-app-id

   # Firebase Auth Domain
   FIREBASE_AUTH_DOMAIN=your-project-id.firebaseapp.com

   # iOS Bundle ID
   IOS_BUNDLE_ID=com.example.nextEraSalesBet

   # Android Package Name
   ANDROID_PACKAGE_NAME=com.example.next_era_sales_bet
   ```

#### For Android:
1. Copy the example Google Services file:
   ```bash
   cp android/app/google-services.json.example android/app/google-services.json
   ```

2. Update `android/app/google-services.json` with your actual Firebase Android configuration.

#### For iOS:
1. Add your `GoogleService-Info.plist` file to `ios/Runner/` directory.

### 2. Building with Environment Variables

#### For Development:
```bash
flutter run --dart-define=FIREBASE_PROJECT_ID=your-project-id --dart-define=FIREBASE_WEB_API_KEY=your-web-api-key
```

#### For Production:
```bash
flutter build apk --dart-define=FIREBASE_PROJECT_ID=your-project-id --dart-define=FIREBASE_ANDROID_API_KEY=your-android-api-key
```

### 3. CI/CD Configuration

For automated builds, set the environment variables in your CI/CD system:

#### GitHub Actions Example:
```yaml
env:
  FIREBASE_PROJECT_ID: ${{ secrets.FIREBASE_PROJECT_ID }}
  FIREBASE_WEB_API_KEY: ${{ secrets.FIREBASE_WEB_API_KEY }}
  FIREBASE_ANDROID_API_KEY: ${{ secrets.FIREBASE_ANDROID_API_KEY }}
  FIREBASE_IOS_API_KEY: ${{ secrets.FIREBASE_IOS_API_KEY }}
```

#### GitLab CI Example:
```yaml
variables:
  FIREBASE_PROJECT_ID: $FIREBASE_PROJECT_ID
  FIREBASE_WEB_API_KEY: $FIREBASE_WEB_API_KEY
  FIREBASE_ANDROID_API_KEY: $FIREBASE_ANDROID_API_KEY
  FIREBASE_IOS_API_KEY: $FIREBASE_IOS_API_KEY
```

## Security Best Practices

1. **Never commit sensitive files:**
   - `.env` files
   - `google-services.json`
   - `GoogleService-Info.plist`
   - Any files containing API keys or secrets

2. **Use environment variables:**
   - Store sensitive configuration in environment variables
   - Use different values for development, staging, and production

3. **Rotate credentials regularly:**
   - Update API keys periodically
   - Revoke unused keys

4. **Monitor access:**
   - Review Firebase project access logs
   - Set up alerts for unusual activity

## Getting Firebase Credentials

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Select your project
3. Go to Project Settings (gear icon)
4. In the "General" tab, scroll down to "Your apps"
5. For each platform (Web, Android, iOS), copy the configuration values

## Troubleshooting

### Common Issues:

1. **Firebase not initializing:**
   - Check that all environment variables are set correctly
   - Verify the Firebase project ID matches your actual project

2. **Build failures:**
   - Ensure all required environment variables are provided
   - Check that the API keys are valid and have the correct permissions

3. **Platform-specific issues:**
   - For Android: Verify `google-services.json` is in the correct location
   - For iOS: Ensure `GoogleService-Info.plist` is added to the Xcode project

## Support

If you encounter issues:
1. Check the Firebase documentation
2. Verify your environment configuration
3. Review the build logs for specific error messages
