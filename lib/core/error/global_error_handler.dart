import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../shared/common/presentation/widgets/global_toast.dart';

class GlobalErrorHandler {
  static void initialize() {
    // Handle Flutter framework errors
    FlutterError.onError = (FlutterErrorDetails details) {
      FlutterError.presentError(details);
      _logError('Flutter Error', details.exception, details.stack);
      _showErrorToast('Something went wrong. Please try again.');
    };

    // Handle platform errors
    PlatformDispatcher.instance.onError = (error, stack) {
      _logError('Platform Error', error, stack);
      _showErrorToast('A system error occurred. Please restart the app.');
      return true;
    };

    // Handle async errors
    // Note: runZonedGuarded would be used in main() for async error handling
  }

  static void handleError(
    dynamic error, {
    StackTrace? stackTrace,
    String? context,
    bool showToast = true,
    String? customMessage,
  }) {
    _logError(context ?? 'Unknown Error', error, stackTrace);
    
    if (showToast) {
      final message = customMessage ?? _getErrorMessage(error);
      _showErrorToast(message);
    }
  }

  static void handleAuthError(dynamic error) {
    _logError('Auth Error', error, null);
    
    String message;
    if (error.toString().contains('user-not-found')) {
      message = 'User not found. Please check your credentials.';
    } else if (error.toString().contains('wrong-password')) {
      message = 'Incorrect password. Please try again.';
    } else if (error.toString().contains('email-already-in-use')) {
      message = 'This email is already registered.';
    } else if (error.toString().contains('weak-password')) {
      message = 'Password is too weak. Please choose a stronger password.';
    } else if (error.toString().contains('invalid-email')) {
      message = 'Please enter a valid email address.';
    } else if (error.toString().contains('network-request-failed')) {
      message = 'Network error. Please check your connection.';
    } else {
      message = 'Authentication failed. Please try again.';
    }
    
    _showErrorToast(message);
  }

  static void handleFirestoreError(dynamic error) {
    _logError('Firestore Error', error, null);
    
    String message;
    if (error.toString().contains('permission-denied')) {
      message = 'Access denied. Please check your permissions.';
    } else if (error.toString().contains('unavailable')) {
      message = 'Service temporarily unavailable. Please try again later.';
    } else if (error.toString().contains('deadline-exceeded')) {
      message = 'Request timed out. Please try again.';
    } else if (error.toString().contains('resource-exhausted')) {
      message = 'Too many requests. Please wait a moment.';
    } else {
      message = 'Database error. Please try again.';
    }
    
    _showErrorToast(message);
  }

  static void handleNetworkError(dynamic error) {
    _logError('Network Error', error, null);
    
    String message;
    if (error.toString().contains('SocketException')) {
      message = 'No internet connection. Please check your network.';
    } else if (error.toString().contains('TimeoutException')) {
      message = 'Request timed out. Please try again.';
    } else if (error.toString().contains('HandshakeException')) {
      message = 'Connection error. Please try again.';
    } else {
      message = 'Network error. Please check your connection.';
    }
    
    _showErrorToast(message);
  }

  static void handleValidationError(String message) {
    _logError('Validation Error', message, null);
    _showErrorToast(message);
  }

  static void handleBusinessLogicError(String message) {
    _logError('Business Logic Error', message, null);
    _showErrorToast(message);
  }

  static void showSuccessMessage(String message) {
    if (kDebugMode) debugPrint('Success: $message');
    GlobalToast.success(message);
  }

  static void showWarningMessage(String message) {
    if (kDebugMode) debugPrint('Warning: $message');
    GlobalToast.warning(message);
  }

  static void showInfoMessage(String message) {
    if (kDebugMode) debugPrint('Info: $message');
    GlobalToast.info(message);
  }

  static void _logError(String context, dynamic error, StackTrace? stackTrace) {
    if (kDebugMode) {
      debugPrint('[$context] Error: $error');
      if (stackTrace != null) {
        debugPrint('Stack trace: $stackTrace');
      }
    }
  }

  static void _showErrorToast(String message) {
    GlobalToast.error(message);
  }

  static String _getErrorMessage(dynamic error) {
    if (error is String) {
      return error;
    }
    
    final errorString = error.toString();
    
    // Common error patterns
    if (errorString.contains('Exception')) {
      return 'An error occurred. Please try again.';
    }
    
    if (errorString.contains('Error')) {
      return 'Something went wrong. Please try again.';
    }
    
    return 'An unexpected error occurred.';
  }
}

// Error boundary widget for catching widget tree errors
class ErrorBoundary extends StatefulWidget {
  final Widget child;
  final Widget? fallback;
  final VoidCallback? onError;

  const ErrorBoundary({
    super.key,
    required this.child,
    this.fallback,
    this.onError,
  });

  @override
  State<ErrorBoundary> createState() => _ErrorBoundaryState();
}

class _ErrorBoundaryState extends State<ErrorBoundary> {
  bool _hasError = false;

  @override
  Widget build(BuildContext context) {
    if (_hasError) {
      return widget.fallback ?? _buildDefaultFallback();
    }

    return widget.child;
  }

  Widget _buildDefaultFallback() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.error_outline,
            size: 64,
            color: Colors.red,
          ),
          const SizedBox(height: 16),
          const Text(
            'Something went wrong',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Please try refreshing the page',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _hasError = false;
              });
            },
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    FlutterError.onError = (FlutterErrorDetails details) {
      setState(() {
        _hasError = true;
      });
      widget.onError?.call();
      GlobalErrorHandler.handleError(
        details.exception,
        stackTrace: details.stack,
        context: 'ErrorBoundary',
      );
    };
  }
}

// Error reporting service
class ErrorReportingService {
  static void reportError(
    dynamic error, {
    StackTrace? stackTrace,
    String? context,
    Map<String, dynamic>? additionalData,
  }) {
    // Log error locally
    if (kDebugMode) {
      debugPrint('Error reported: $error');
      if (stackTrace != null) {
        debugPrint('Stack trace: $stackTrace');
      }
    }

    // In production, you would send this to a crash reporting service
    // like Firebase Crashlytics, Sentry, or Bugsnag
    if (kReleaseMode) {
      _sendToCrashReportingService(error, stackTrace, context, additionalData);
    }
  }

  static void _sendToCrashReportingService(
    dynamic error,
    StackTrace? stackTrace,
    String? context,
    Map<String, dynamic>? additionalData,
  ) {
    // Implement crash reporting service integration here
    // Example: Firebase Crashlytics
    /*
    FirebaseCrashlytics.instance.recordError(
      error,
      stackTrace,
      context: context,
      information: additionalData?.entries
          .map((e) => DiagnosticsProperty(e.key, e.value))
          .toList(),
    );
    */
  }
}
