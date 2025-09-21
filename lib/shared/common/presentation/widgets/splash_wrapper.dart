import 'package:flutter/material.dart';

import 'package:next_era_sales_bet/core/services/initialization_service.dart';
import 'package:next_era_sales_bet/core/navigation/app_router.dart';
import '../pages/splash_page.dart';

class SplashWrapper extends StatefulWidget {
  const SplashWrapper({super.key});

  @override
  State<SplashWrapper> createState() => _SplashWrapperState();
}

class _SplashWrapperState extends State<SplashWrapper> {
  @override
  void initState() {
    super.initState();
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    try {
      await InitializationService.initialize();
      
      if (mounted) {
        // Navigate to onboarding after successful initialization
        Navigator.of(context).pushReplacementNamed(AppRouter.onboarding);
      }
    } catch (e) {
      if (mounted) {
        _showErrorDialog(e.toString());
      }
    }
  }

  void _showErrorDialog(String error) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('Initialization Error'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Failed to initialize the app. Please try again.'),
            const SizedBox(height: 16),
            const Text(
              'Error Details:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              error,
              style: const TextStyle(
                fontSize: 12,
                fontFamily: 'monospace',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              _retryInitialization();
            },
            child: const Text('Retry'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              // Exit app
              Navigator.of(context).pop();
            },
            child: const Text('Exit'),
          ),
        ],
      ),
    );
  }

  void _retryInitialization() {
    InitializationService.reset();
    _initializeApp();
  }

  @override
  Widget build(BuildContext context) {
    return const SplashPage();
  }
}
