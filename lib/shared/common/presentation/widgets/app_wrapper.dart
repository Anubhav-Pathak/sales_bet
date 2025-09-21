import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:next_era_sales_bet/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:next_era_sales_bet/features/auth/presentation/pages/onboarding_page.dart';
import 'package:next_era_sales_bet/features/home/presentation/pages/home_realtime_page.dart';
import 'package:next_era_sales_bet/features/home/presentation/bloc/dashboard_realtime_bloc.dart';
import 'package:next_era_sales_bet/features/teams/presentation/bloc/teams_bloc.dart';
import 'package:next_era_sales_bet/core/services/local_storage_service.dart';
import 'package:next_era_sales_bet/core/navigation/app_router.dart';
import 'package:next_era_sales_bet/core/di/injection_container.dart' as di;

class AppWrapper extends StatelessWidget {
  const AppWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return const AuthWrapper();
  }
}

class AuthWrapper extends StatefulWidget {
  const AuthWrapper({super.key});

  @override
  State<AuthWrapper> createState() => _AuthWrapperState();
}

class _AuthWrapperState extends State<AuthWrapper> {
  bool _isCheckingOnboarding = true;
  bool _shouldShowOnboarding = false;

  @override
  void initState() {
    super.initState();
    _checkOnboardingStatus();
  }

  Future<void> _checkOnboardingStatus() async {
    final shouldShow = LocalStorageService.shouldShowOnboarding();
    if (mounted) {
      setState(() {
        _shouldShowOnboarding = shouldShow;
        _isCheckingOnboarding = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isCheckingOnboarding) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        if (state is AuthLoading) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        } else if (state is AuthSuccess) {
          // TEMPORARY: Always show onboarding for testing, even for authenticated users
          if (_shouldShowOnboarding) {
            return const OnboardingPage();
          }
          
          // Authenticated user - go to home with required providers
          return MultiBlocProvider(
            providers: [
              BlocProvider<DashboardRealtimeBloc>(
                create: (context) => di.sl<DashboardRealtimeBloc>(),
              ),
              BlocProvider<TeamsBloc>(
                create: (context) => di.sl<TeamsBloc>(),
              ),
            ],
            child: const HomeRealtimePage(),
          );
        } else {
          // Not authenticated - check if should show onboarding
          if (_shouldShowOnboarding) {
            return const OnboardingPage();
          } else {
            // Returning user who has completed onboarding - go to login
            WidgetsBinding.instance.addPostFrameCallback((_) {
              Navigator.of(context).pushReplacementNamed(AppRouter.login);
            });
            return const Scaffold(
              body: Center(
                child: CircularProgressIndicator(),
              ),
            );
          }
        }
      },
    );
  }
}
