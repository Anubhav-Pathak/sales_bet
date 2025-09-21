# Next Era Sales Bet - Architecture Documentation

## 📋 Table of Contents
1. [Overview](#overview)
2. [Tech Stack](#tech-stack)
3. [Architecture Pattern](#architecture-pattern)
4. [Project Structure](#project-structure)
5. [Application Flow](#application-flow)
6. [Features](#features)
7. [Real-time Architecture](#real-time-architecture)
8. [State Management](#state-management)
9. [Dependency Injection](#dependency-injection)
10. [Theme System](#theme-system)
11. [Animation System](#animation-system)
12. [Error Handling](#error-handling)
13. [Testing Strategy](#testing-strategy)

## 🎯 Overview

**Next Era Sales Bet** is a Flutter-based mobile application that implements a revolutionary "no-loss" betting system for sports teams and athletes. The app combines real-time streaming, social features, and gamified betting mechanics to create an engaging user experience.

### Core Value Proposition
- **No-Loss Betting**: Users can win big but never lose their initial investment
- **Real-time Engagement**: Live streaming with interactive features
- **Social Features**: Follow teams, participate in challenges, earn rewards
- **Gamification**: Leaderboards, achievements, and reward systems

## 🛠 Tech Stack

### Frontend Framework
- **Flutter 3.9.2+**: Cross-platform mobile development
- **Dart**: Programming language

### State Management
- **flutter_bloc 8.1.6**: BLoC pattern for state management
- **RxDart 0.27.7**: Reactive programming for real-time features
- **Equatable 2.0.5**: Value equality for state objects

### Backend & Database
- **Firebase Core 3.6.0**: Backend-as-a-Service
- **Cloud Firestore 5.4.3**: NoSQL database for real-time data
- **Firebase Auth 5.3.1**: Authentication service
- **Firebase Storage 12.3.2**: File storage
- **Firebase Messaging 15.1.3**: Push notifications

### Dependency Injection
- **GetIt 8.0.0**: Service locator pattern

### Functional Programming
- **Dartz 0.10.1**: Functional programming utilities (Either, Option)

### Media & Streaming
- **Video Player 2.8.2**: Video playback
- **Chewie 1.7.4**: Video player wrapper with controls

### Local Storage
- **Shared Preferences 2.2.2**: Local data persistence

### Animations
- **Lottie 3.1.2**: Vector animations

### Development Tools
- **flutter_lints 5.0.0**: Code quality and style enforcement

## 🏗 Architecture Pattern

The application follows **Clean Architecture** principles with clear separation of concerns:

```
┌─────────────────────────────────────────────────────────────┐
│                    Presentation Layer                       │
│  ┌─────────────┐ ┌─────────────┐ ┌─────────────┐          │
│  │    Pages    │ │   Widgets   │ │    BLoCs    │          │
│  └─────────────┘ └─────────────┘ └─────────────┘          │
└─────────────────────────────────────────────────────────────┘
                              │
┌─────────────────────────────────────────────────────────────┐
│                     Domain Layer                           │
│  ┌─────────────┐ ┌─────────────┐ ┌─────────────┐          │
│  │  Entities   │ │  Use Cases  │ │ Repositories│          │
│  └─────────────┘ └─────────────┘ └─────────────┘          │
└─────────────────────────────────────────────────────────────┘
                              │
┌─────────────────────────────────────────────────────────────┐
│                      Data Layer                            │
│  ┌─────────────┐ ┌─────────────┐ ┌─────────────┐          │
│  │   Models    │ │ Data Sources│ │ Repositories│          │
│  └─────────────┘ └─────────────┘ └─────────────┘          │
└─────────────────────────────────────────────────────────────┘
```

### Layer Responsibilities

#### Presentation Layer
- **Pages**: UI screens and navigation
- **Widgets**: Reusable UI components
- **BLoCs**: State management and business logic coordination

#### Domain Layer
- **Entities**: Core business objects
- **Use Cases**: Application-specific business rules
- **Repositories**: Abstract data access interfaces

#### Data Layer
- **Models**: Data transfer objects with serialization
- **Data Sources**: External data access (Firebase, APIs)
- **Repository Implementations**: Concrete data access logic

## 📁 Project Structure

```
lib/
├── core/                           # Core application components
│   ├── constants/                  # App constants
│   ├── di/                        # Dependency injection
│   ├── error/                     # Error handling
│   ├── navigation/                # App routing
│   ├── services/                  # Core services
│   ├── theme/                     # Theme system
│   ├── usecases/                  # Base use case
│   └── utils/                     # Utilities
├── features/                      # Feature modules
│   ├── auth/                      # Authentication
│   ├── betting/                   # Betting system
│   ├── home/                      # Dashboard/Home
│   ├── streaming/                 # Live streaming
│   ├── teams/                     # Team management
│   └── admin/                     # Admin features
├── shared/                        # Shared components
│   └── common/
│       └── presentation/
│           ├── pages/             # Shared pages
│           └── widgets/           # Reusable widgets
└── main.dart                      # App entry point
```

### Feature Module Structure
Each feature follows the same structure:

```
feature/
├── data/
│   ├── datasources/              # Remote/Local data sources
│   ├── models/                   # Data models
│   └── repositories/             # Repository implementations
├── domain/
│   ├── entities/                 # Business entities
│   ├── repositories/             # Repository interfaces
│   └── usecases/                 # Business use cases
├── presentation/
│   ├── bloc/                     # BLoC state management
│   ├── pages/                    # Feature pages
│   └── widgets/                  # Feature-specific widgets
└── feature_injection.dart        # Dependency injection setup
```

## 🔄 Application Flow

### 1. App Initialization
```
SplashPage → InitializationService → AppWrapper → AuthWrapper
```

1. **SplashPage**: Shows loading screen during initialization
2. **InitializationService**: Initializes Firebase, dependencies, and services
3. **AppWrapper**: Main app container
4. **AuthWrapper**: Handles authentication state and onboarding

### 2. User Journey
```
First Time User:
Splash → Onboarding → Login/Register → Home

Returning User:
Splash → Login (if not authenticated) → Home

Authenticated User:
Splash → Home (direct access)
```

### 3. Navigation Flow
```
Home (Dashboard)
├── Teams
│   ├── Team Profile
│   └── Leaderboard
├── Live Streaming
│   └── Stream Details
├── Betting
│   └── Bet Placement
└── Profile
    └── Settings
```

## 🚀 Features

### 1. Authentication System
- **User Registration/Login**: Firebase Auth integration
- **Onboarding Flow**: 4-page animated walkthrough
- **Session Management**: Persistent authentication state

**Key Components:**
- `AuthBloc`: Manages authentication state
- `LoginPage`/`RegisterPage`: Authentication UI
- `OnboardingPage`: First-time user experience

### 2. Real-time Dashboard
- **Live Challenges**: Real-time challenge updates
- **Trending Teams**: Dynamic team rankings
- **Performance Metrics**: User statistics

**Key Components:**
- `DashboardRealtimeBloc`: Real-time state management
- `HomeRealtimePage`: Main dashboard
- `ChallengeCard`: Challenge display widget

### 3. Team Management
- **Team Following**: Follow/unfollow teams
- **Team Profiles**: Detailed team information
- **Leaderboards**: Team and user rankings

**Key Components:**
- `TeamsBloc`: Team state management
- `TeamProfilePage`: Team details
- `LeaderboardPage`: Rankings display

### 4. Live Streaming
- **Stream Management**: Start/stop streams
- **Chat Integration**: Real-time messaging
- **Stream Discovery**: Find active streams

**Key Components:**
- `StreamsBloc`: Stream state management
- `LiveStreamPage`: Stream viewer
- `StreamsRemoteDataSource`: Stream data access

### 5. Betting System
- **No-Loss Betting**: Revolutionary betting mechanics
- **Bet Placement**: Interactive bet creation
- **Bet History**: User bet tracking
- **Win Animations**: Celebratory animations

**Key Components:**
- `BettingBloc`: Betting state management
- `BettingPage`: Bet placement UI
- `ConfettiAnimation`: Win celebrations

### 6. Admin Features
- **Data Seeding**: Populate database with test data
- **Data Management**: Clear and manage app data
- **Debug Tools**: Development utilities

**Key Components:**
- `AdminBloc`: Admin state management
- `AdminPage`: Admin interface
- `SeedDataUseCase`: Data seeding logic

## ⚡ Real-time Architecture

### RxDart Integration
The app uses RxDart for reactive programming and real-time features:

```dart
// Real-time data streams
Stream<List<ChallengeEntity>> getChallengesRealtime() {
  return _firestore
    .collection('challenges')
    .where('status', isEqualTo: 'active')
    .snapshots()
    .map((snapshot) => snapshot.docs
        .map((doc) => ChallengeModel.fromFirestore(doc).toEntity())
        .toList());
}
```

### Real-time Features
1. **Live Challenge Updates**: Real-time challenge status changes
2. **Team Rankings**: Dynamic leaderboard updates
3. **Stream Status**: Live stream availability
4. **Chat Messages**: Real-time messaging
5. **Bet Results**: Instant bet outcome notifications

### Stream Management
- **Firestore Listeners**: Real-time database updates
- **Stream Controllers**: RxDart stream management
- **Error Handling**: Graceful stream error recovery
- **Memory Management**: Proper stream disposal

## 🎛 State Management

### BLoC Pattern Implementation
Each feature uses the BLoC pattern for state management:

```dart
class DashboardRealtimeBloc extends Bloc<DashboardRealtimeEvent, DashboardRealtimeState> {
  final GetChallengesRealtimeUseCase getChallengesRealtimeUseCase;
  final GetTrendingTeamsRealtimeUseCase getTrendingTeamsRealtimeUseCase;

  DashboardRealtimeBloc({
    required this.getChallengesRealtimeUseCase,
    required this.getTrendingTeamsRealtimeUseCase,
  }) : super(DashboardRealtimeInitial()) {
    on<StartRealtimeUpdates>(_onStartRealtimeUpdates);
    on<ChallengesUpdated>(_onChallengesUpdated);
    on<TeamsUpdated>(_onTeamsUpdated);
  }
}
```

### State Management Features
- **Immutable States**: Using Equatable for state comparison
- **Event-Driven**: Clear event-to-state mapping
- **Error Handling**: Comprehensive error state management
- **Loading States**: User feedback during async operations
- **Real-time Updates**: Stream-based state updates

## 🔧 Dependency Injection

### GetIt Service Locator
The app uses GetIt for dependency injection with a modular approach:

```dart
// Feature injection example
Future<void> initHome() async {
  // BLoCs
  sl.registerFactory(() => DashboardRealtimeBloc(
    getChallengesRealtimeUseCase: sl(),
    getTrendingTeamsRealtimeUseCase: sl(),
  ));

  // Use cases
  sl.registerLazySingleton(() => GetChallengesRealtimeUseCase(sl()));

  // Repository
  sl.registerLazySingleton<ChallengeRepository>(
    () => ChallengeRepositoryImpl(
      remoteDataSource: sl(),
      realtimeDataSource: sl(),
    ),
  );
}
```

### Injection Strategy
- **Factory Registration**: For BLoCs (new instance per use)
- **Lazy Singleton**: For use cases and repositories
- **Singleton**: For core services
- **Feature Modules**: Separate injection for each feature

## 🎨 Theme System

### Design System
The app implements a comprehensive design system:

```dart
// Color system
class AppColors {
  static const Color primary = Color(0xFF6750A4);
  static const Color secondary = Color(0xFF625B71);
  static const Color success = Color(0xFF2E7D32);
  // ... more colors
}

// Typography system
class AppTypography {
  static const String _fontFamily = 'Inter';
  static TextTheme get textTheme => TextTheme(
    headlineLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
    // ... more styles
  );
}
```

### Theme Features
- **Light/Dark Mode**: System-based theme switching
- **Material 3**: Modern Material Design implementation
- **Custom Tokens**: Consistent spacing, colors, typography
- **Accessibility**: Font scaling and contrast support
- **Responsive**: Adaptive layouts for different screen sizes

## 🎭 Animation System

### Lottie Integration
The app uses Lottie for smooth animations:

```dart
class ConfettiAnimation extends StatefulWidget {
  final bool isPlaying;
  final VoidCallback? onComplete;
  
  @override
  Widget build(BuildContext context) {
    return Lottie.asset(
      'assets/animations/confetti.json',
      controller: _controller,
      fit: BoxFit.contain,
      errorBuilder: (context, error, stackTrace) {
        return _buildFallbackConfetti();
      },
    );
  }
}
```

### Animation Features
- **Onboarding Animations**: Smooth page transitions
- **Confetti Effects**: Win celebrations
- **Wallet Animations**: Balance updates
- **Progress Indicators**: Animated progress bars
- **Fallback System**: Static icons when animations fail

## 🚨 Error Handling

### Global Error Management
```dart
class GlobalErrorHandler {
  static void initialize() {
    FlutterError.onError = (FlutterErrorDetails details) {
      _logError('Flutter Framework Error', details.exception, details.stack);
      _showErrorToast('An unexpected error occurred. Please try again.');
    };
  }
}
```

### Error Handling Strategy
- **Global Error Handler**: Catches unhandled errors
- **Toast Notifications**: User-friendly error messages
- **Error Boundaries**: Widget-level error containment
- **Logging**: Comprehensive error logging
- **Graceful Degradation**: Fallback UI for errors

## 🧪 Testing Strategy

### Testing Approach
- **Unit Tests**: Business logic and use cases
- **Widget Tests**: UI component testing
- **Integration Tests**: End-to-end user flows
- **Mock Services**: Isolated testing with mocks

### Test Structure
```
test/
├── unit/                          # Unit tests
│   ├── features/                  # Feature-specific tests
│   └── core/                      # Core functionality tests
├── widget/                        # Widget tests
└── integration/                   # Integration tests
```

## 📊 Performance Considerations

### Optimization Strategies
- **Lazy Loading**: On-demand data loading
- **Image Caching**: Efficient image management
- **Stream Management**: Proper disposal of streams
- **Memory Management**: Efficient state management
- **Build Optimization**: Minimal widget rebuilds

### Real-time Performance
- **Stream Debouncing**: Prevent excessive updates
- **Connection Management**: Efficient Firebase connections
- **Error Recovery**: Graceful handling of connection issues
- **Background Processing**: Non-blocking operations

## 🔒 Security

### Security Measures
- **Firebase Security Rules**: Database access control
- **Authentication**: Secure user authentication
- **Data Validation**: Input sanitization
- **Error Sanitization**: Safe error messages
- **API Security**: Secure data transmission

## 🚀 Deployment

### Build Configuration
- **Debug Builds**: Development and testing
- **Release Builds**: Production deployment
- **Firebase Configuration**: Environment-specific settings
- **Asset Optimization**: Efficient asset bundling

### CI/CD Pipeline
- **Automated Testing**: Pre-deployment validation
- **Code Quality**: Linting and formatting
- **Build Automation**: Automated build generation
- **Deployment**: Automated app store deployment

---

## 📝 Conclusion

The Next Era Sales Bet app demonstrates a well-architected Flutter application using Clean Architecture principles, real-time features with RxDart, and comprehensive state management with BLoC. The modular structure ensures maintainability, testability, and scalability while providing an engaging user experience through animations, real-time updates, and gamified features.

The architecture supports future enhancements and provides a solid foundation for a production-ready betting and streaming platform.
