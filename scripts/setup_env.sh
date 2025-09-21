#!/bin/bash

# Setup script for Next Era Sales Bet project
# This script helps set up the environment configuration

echo "🚀 Setting up Next Era Sales Bet project environment..."

# Check if .env file exists
if [ ! -f ".env" ]; then
    echo "📝 Creating .env file from template..."
    cp .env.example .env
    echo "✅ .env file created. Please update it with your actual Firebase credentials."
else
    echo "⚠️  .env file already exists. Skipping creation."
fi

# Check if google-services.json exists
if [ ! -f "android/app/google-services.json" ]; then
    echo "📝 Creating google-services.json from template..."
    cp android/app/google-services.json.example android/app/google-services.json
    echo "✅ google-services.json created. Please update it with your actual Firebase Android configuration."
else
    echo "⚠️  google-services.json already exists. Skipping creation."
fi

# Check if GoogleService-Info.plist exists for iOS
if [ ! -f "ios/Runner/GoogleService-Info.plist" ]; then
    echo "⚠️  GoogleService-Info.plist not found in ios/Runner/"
    echo "   Please add your Firebase iOS configuration file to ios/Runner/GoogleService-Info.plist"
fi

echo ""
echo "🔧 Next steps:"
echo "1. Update .env file with your Firebase credentials"
echo "2. Update android/app/google-services.json with your Firebase Android configuration"
echo "3. Add GoogleService-Info.plist to ios/Runner/ for iOS support"
echo "4. Run 'flutter pub get' to install dependencies"
echo "5. Run 'flutter run' to start the app"
echo ""
echo "📚 For detailed instructions, see SETUP.md"
echo "🔒 Remember: Never commit .env, google-services.json, or GoogleService-Info.plist files!"
