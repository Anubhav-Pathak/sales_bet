import 'package:flutter/material.dart';

import 'package:next_era_sales_bet/core/services/initialization_service.dart';
import 'package:next_era_sales_bet/core/navigation/app_router.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    try {
      // Start initialization in background
      final initFuture = InitializationService.initialize();
      
      // Update UI while initializing
      while (!InitializationService.isInitialized && InitializationService.error == null) {
        await Future.delayed(const Duration(milliseconds: 100));
        if (mounted) {
          setState(() {}); // Update progress
        }
      }
      
      // Wait for completion
      await initFuture;
      
      if (mounted) {
        // Navigate to onboarding route which will handle the logic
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

  String _getLoadingText() {
    final progress = InitializationService.progress;
    if (progress < 0.3) {
      return 'Initializing Firebase...';
    } else if (progress < 0.5) {
      return 'Setting up dependencies...';
    } else if (progress < 1.0) {
      return 'Loading features...';
    } else {
      return 'Almost ready...';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // App Logo/Icon
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: const Icon(
                Icons.sports_esports,
                size: 60,
                color: Colors.blue,
              ),
            ),
            
            const SizedBox(height: 40),
            
            // App Name
            const Text(
              'Next Era Sales Bet',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: 1.2,
              ),
            ),
            
            const SizedBox(height: 8),
            
            // Tagline
            const Text(
              'Win but never lose',
              style: TextStyle(
                fontSize: 16,
                color: Colors.white70,
                fontStyle: FontStyle.italic,
              ),
            ),
            
            const SizedBox(height: 60),
            
                // Loading Indicator with Progress
                SizedBox(
                  width: 60,
                  height: 60,
                  child: Stack(
                    children: [
                      CircularProgressIndicator(
                        value: InitializationService.progress,
                        valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                        strokeWidth: 3,
                        backgroundColor: Colors.white.withOpacity(0.3),
                      ),
                      Center(
                        child: Text(
                          '${(InitializationService.progress * 100).toInt()}%',
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Loading Text with Status
                Text(
                  _getLoadingText(),
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.white70,
                  ),
                ),
          ],
        ),
      ),
    );
  }
}
