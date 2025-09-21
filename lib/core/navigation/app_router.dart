import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/register_page.dart';
import '../../features/home/presentation/pages/home_realtime_page.dart';
import '../../features/home/presentation/pages/challenge_details_page.dart';
import '../../features/teams/presentation/pages/team_profile_page.dart';
import '../../features/teams/presentation/pages/leaderboard_page.dart';
import 'package:next_era_sales_bet/shared/common/presentation/pages/splash_page.dart';
import 'package:next_era_sales_bet/shared/common/presentation/widgets/app_wrapper.dart';
import '../di/injection_container.dart' as di;
import '../../features/auth/presentation/bloc/auth_bloc.dart';
import '../../features/home/presentation/bloc/dashboard_bloc.dart';
import '../../features/home/presentation/bloc/dashboard_realtime_bloc.dart';
import '../../features/teams/presentation/bloc/teams_bloc.dart';
import '../../features/streaming/presentation/bloc/streams_bloc.dart';
import '../../features/streaming/presentation/pages/live_stream_page.dart';
import '../../features/admin/presentation/pages/admin_page.dart';
import '../../features/admin/presentation/bloc/admin_bloc.dart';

class AppRouter {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/home';
  static const String challengeDetails = '/challenge-details';
  static const String teamProfile = '/team-profile';
  static const String leaderboard = '/leaderboard';
  static const String liveStream = '/live-stream';
  static const String admin = '/admin';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(
          builder: (_) => const SplashPage(),
          settings: settings,
        );

      case onboarding:
        return MaterialPageRoute(
          builder: (_) => MultiBlocProvider(
            providers: [
              BlocProvider<AuthBloc>(
                create: (context) => di.sl<AuthBloc>()..add(GetCurrentUserRequested()),
              ),
              BlocProvider<DashboardBloc>(
                create: (context) => di.sl<DashboardBloc>(),
              ),
              BlocProvider<TeamsBloc>(
                create: (context) => di.sl<TeamsBloc>(),
              ),
            ],
            child: const AppWrapper(),
          ),
          settings: settings,
        );

      case login:
        return MaterialPageRoute(
          builder: (_) => MultiBlocProvider(
            providers: [
              BlocProvider<AuthBloc>(
                create: (context) => di.sl<AuthBloc>(),
              ),
            ],
            child: const LoginPage(),
          ),
          settings: settings,
        );

      case register:
        return MaterialPageRoute(
          builder: (_) => MultiBlocProvider(
            providers: [
              BlocProvider<AuthBloc>(
                create: (context) => di.sl<AuthBloc>(),
              ),
            ],
            child: const RegisterPage(),
          ),
          settings: settings,
        );

      case home:
        return MaterialPageRoute(
          builder: (_) => MultiBlocProvider(
            providers: [
              BlocProvider<AuthBloc>(
                create: (context) => di.sl<AuthBloc>(),
              ),
              BlocProvider<DashboardBloc>(
                create: (context) => di.sl<DashboardBloc>(),
              ),
              BlocProvider<DashboardRealtimeBloc>(
                create: (context) => di.sl<DashboardRealtimeBloc>(),
              ),
              BlocProvider<TeamsBloc>(
                create: (context) => di.sl<TeamsBloc>(),
              ),
            ],
            child: const HomeRealtimePage(),
          ),
          settings: settings,
        );

      case challengeDetails:
        final challenge = settings.arguments as Map<String, dynamic>?;
        if (challenge == null) {
          return _errorRoute(settings, 'Challenge data is required');
        }
        return MaterialPageRoute(
          builder: (_) => MultiBlocProvider(
            providers: [
              BlocProvider<AuthBloc>(
                create: (context) => di.sl<AuthBloc>(),
              ),
              BlocProvider<DashboardBloc>(
                create: (context) => di.sl<DashboardBloc>(),
              ),
              BlocProvider<StreamsBloc>(
                create: (context) => di.sl<StreamsBloc>(),
              ),
            ],
            child: ChallengeDetailsPage(
              challenge: challenge['challenge'],
            ),
          ),
          settings: settings,
        );

      case teamProfile:
        final teamId = settings.arguments as String?;
        if (teamId == null) {
          return _errorRoute(settings, 'Team ID is required');
        }
        return MaterialPageRoute(
          builder: (_) => MultiBlocProvider(
            providers: [
              BlocProvider<AuthBloc>(
                create: (context) => di.sl<AuthBloc>(),
              ),
              BlocProvider<TeamsBloc>(
                create: (context) => di.sl<TeamsBloc>(),
              ),
              BlocProvider<StreamsBloc>(
                create: (context) => di.sl<StreamsBloc>(),
              ),
            ],
            child: TeamProfilePage(teamId: teamId),
          ),
          settings: settings,
        );

          case leaderboard:
            return MaterialPageRoute(
              builder: (_) => MultiBlocProvider(
                providers: [
                  BlocProvider<AuthBloc>(
                    create: (context) => di.sl<AuthBloc>(),
                  ),
                  BlocProvider<TeamsBloc>(
                    create: (context) => di.sl<TeamsBloc>(),
                  ),
                ],
                child: const LeaderboardPage(),
              ),
              settings: settings,
            );

          case liveStream:
            final streamId = settings.arguments as String?;
            if (streamId == null) {
              return _errorRoute(settings, 'Stream ID is required');
            }
            return MaterialPageRoute(
              builder: (_) => MultiBlocProvider(
                providers: [
                  BlocProvider<AuthBloc>(
                    create: (context) => di.sl<AuthBloc>(),
                  ),
                  BlocProvider<StreamsBloc>(
                    create: (context) => di.sl<StreamsBloc>(),
                  ),
                ],
                child: LiveStreamPage(streamId: streamId),
              ),
              settings: settings,
            );

          case admin:
            return MaterialPageRoute(
              builder: (_) => BlocProvider<AdminBloc>(
                create: (context) => di.sl<AdminBloc>(),
                child: const AdminPage(),
              ),
              settings: settings,
            );

          default:
            return _errorRoute(settings, 'Route not found');
    }
  }

  static Route<dynamic> _errorRoute(RouteSettings settings, String message) {
    return MaterialPageRoute(
      builder: (context) => Scaffold(
        appBar: AppBar(
          title: const Text('Error'),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.error_outline,
                size: 64,
                color: Colors.red,
              ),
              const SizedBox(height: 16),
              Text(
                message,
                style: const TextStyle(fontSize: 16),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pushNamedAndRemoveUntil(
                    home,
                    (route) => false,
                  );
                },
                child: const Text('Go Home'),
              ),
            ],
          ),
        ),
      ),
      settings: settings,
    );
  }
}
