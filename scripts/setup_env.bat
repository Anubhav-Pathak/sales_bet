@echo off
REM Setup script for Next Era Sales Bet project
REM This script helps set up the environment configuration

echo 🚀 Setting up Next Era Sales Bet project environment...

REM Check if .env file exists
if not exist ".env" (
    echo 📝 Creating .env file from template...
    copy ".env.example" ".env" >nul
    echo ✅ .env file created. Please update it with your actual Firebase credentials.
) else (
    echo ⚠️  .env file already exists. Skipping creation.
)

REM Check if google-services.json exists
if not exist "android\app\google-services.json" (
    echo 📝 Creating google-services.json from template...
    copy "android\app\google-services.json.example" "android\app\google-services.json" >nul
    echo ✅ google-services.json created. Please update it with your actual Firebase Android configuration.
) else (
    echo ⚠️  google-services.json already exists. Skipping creation.
)

REM Check if GoogleService-Info.plist exists for iOS
if not exist "ios\Runner\GoogleService-Info.plist" (
    echo ⚠️  GoogleService-Info.plist not found in ios\Runner\
    echo    Please add your Firebase iOS configuration file to ios\Runner\GoogleService-Info.plist
)

echo.
echo 🔧 Next steps:
echo 1. Update .env file with your Firebase credentials
echo 2. Update android\app\google-services.json with your Firebase Android configuration
echo 3. Add GoogleService-Info.plist to ios\Runner\ for iOS support
echo 4. Run 'flutter pub get' to install dependencies
echo 5. Run 'flutter run' to start the app
echo.
echo 📚 For detailed instructions, see SETUP.md
echo 🔒 Remember: Never commit .env, google-services.json, or GoogleService-Info.plist files!
pause
