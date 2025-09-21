import 'logger.dart';

/// Specialized loggers for different modules
class ModuleLogger {
  // Auth module logger
  static void authLoginAttempt(String email) => Logger.auth('Login attempt for: $email');
  static void authLoginSuccess(String userId) => Logger.auth('Login successful for user: $userId');
  static void authLoginFailure(String error) => Logger.authError('Login failed: $error');
  static void authLoginTimeout() => Logger.authError('Login timeout after 20 seconds');
  
  static void authRegisterAttempt(String email) => Logger.auth('Registration attempt for: $email');
  static void authRegisterSuccess(String userId) => Logger.auth('Registration successful for user: $userId');
  static void authRegisterFailure(String error) => Logger.authError('Registration failed: $error');
  
  static void authLogoutAttempt() => Logger.auth('Logout attempt');
  static void authLogoutSuccess() => Logger.auth('Logout successful');
  static void authLogoutFailure(String error) => Logger.authError('Logout failed: $error');
  
  static void authGetCurrentUserAttempt() => Logger.auth('Getting current user');
  static void authGetCurrentUserSuccess(String? userId) => Logger.auth('Current user: ${userId ?? 'None'}');
  static void authGetCurrentUserFailure(String error) => Logger.authError('Get current user failed: $error');
  
  static void authPasswordResetAttempt(String email) => Logger.auth('Password reset attempt for: $email');
  static void authPasswordResetSuccess(String email) => Logger.auth('Password reset email sent to: $email');
  static void authPasswordResetFailure(String error) => Logger.authError('Password reset failed: $error');
  
  static void authProfileUpdateAttempt() => Logger.auth('Profile update attempt');
  static void authProfileUpdateSuccess() => Logger.auth('Profile update successful');
  static void authProfileUpdateFailure(String error) => Logger.authError('Profile update failed: $error');
  
  // Firebase module logger
  static void firebaseInitializationStart() => Logger.firebase('Initializing Firebase...');
  static void firebaseInitializationSuccess() => Logger.firebase('Firebase initialized successfully');
  static void firebaseInitializationFailure(String error) => Logger.firebaseError('Firebase initialization failed: $error');
  
  static void firebaseConnectivityTestStart() => Logger.firebase('Testing Firebase connectivity...');
  static void firebaseConnectivityTestSuccess() => Logger.firebase('Firebase connectivity test passed');
  static void firebaseConnectivityTestFailure(String error) => Logger.firebaseError('Firebase connectivity test failed: $error');
  
  static void firebaseAuthInstanceCheck(String? userId) => Logger.firebase('Firebase Auth current user: ${userId ?? 'None'}');
  static void firebaseFirestoreInstanceCheck() => Logger.firebase('Firestore instance available');
  
  static void firebaseFirestoreSaveAttempt(String collection, String docId) => 
      Logger.database('Saving to Firestore: $collection/$docId');
  static void firebaseFirestoreSaveSuccess(String collection, String docId) => 
      Logger.database('Successfully saved to Firestore: $collection/$docId');
  static void firebaseFirestoreSaveFailure(String collection, String docId, String error) => 
      Logger.databaseError('Failed to save to Firestore $collection/$docId: $error');
  
  static void firebaseFirestoreReadAttempt(String collection, String docId) => 
      Logger.database('Reading from Firestore: $collection/$docId');
  static void firebaseFirestoreReadSuccess(String collection, String docId) => 
      Logger.database('Successfully read from Firestore: $collection/$docId');
  static void firebaseFirestoreReadFailure(String collection, String docId, String error) => 
      Logger.databaseError('Failed to read from Firestore $collection/$docId: $error');
  
  // Network module logger
  static void networkRequestStart(String url, String method) => 
      Logger.network('$method request to: $url');
  static void networkRequestSuccess(String url, int statusCode) => 
      Logger.network('Request successful: $url (${statusCode})');
  static void networkRequestFailure(String url, String error) => 
      Logger.networkError('Request failed: $url - $error');
  static void networkRequestTimeout(String url) => 
      Logger.networkError('Request timeout: $url');
  
  // BLoC module logger
  static void blocEventReceived(String blocName, String eventName) => 
      Logger.bloc('$blocName received event: $eventName');
  static void blocStateEmitted(String blocName, String stateName) => 
      Logger.bloc('$blocName emitted state: $stateName');
  static void blocTransition(String blocName, String fromState, String toState) => 
      Logger.bloc('$blocName transition: $fromState -> $toState');
  static void blocError(String blocName, String error) => 
      Logger.blocError('$blocName error: $error');
  
  // UI module logger
  static void uiPageLoad(String pageName) => Logger.ui('Loading page: $pageName');
  static void uiPageLoaded(String pageName) => Logger.ui('Page loaded: $pageName');
  static void uiNavigation(String from, String to) => Logger.ui('Navigation: $from -> $to');
  static void uiButtonPress(String buttonName) => Logger.ui('Button pressed: $buttonName');
  static void uiFormSubmit(String formName) => Logger.ui('Form submitted: $formName');
  static void uiFormValidation(String formName, String field, String error) => 
      Logger.ui('Form validation error in $formName.$field: $error');
  
  // Stream module logger
  static void streamStart(String streamId) => Logger.stream('Starting stream: $streamId');
  static void streamEnd(String streamId) => Logger.stream('Ending stream: $streamId');
  static void streamJoin(String streamId, String userId) => 
      Logger.stream('User $userId joined stream: $streamId');
  static void streamLeave(String streamId, String userId) => 
      Logger.stream('User $userId left stream: $streamId');
  static void streamChatMessage(String streamId, String userId) => 
      Logger.stream('Chat message in stream $streamId from user $userId');
  static void streamViewerCountUpdate(String streamId, int count) => 
      Logger.stream('Viewer count updated for stream $streamId: $count');
  
  // Initialization module logger
  static void initStart() => Logger.init('Starting app initialization...');
  static void initProgress(double progress) => Logger.init('Initialization progress: ${(progress * 100).toInt()}%');
  static void initSuccess() => Logger.init('App initialization completed successfully');
  static void initFailure(String error) => Logger.initError('App initialization failed: $error');
  static void initDependencyStart(String dependency) => Logger.init('Initializing dependency: $dependency');
  static void initDependencySuccess(String dependency) => Logger.init('Dependency initialized: $dependency');
  static void initDependencyFailure(String dependency, String error) => 
      Logger.initError('Dependency initialization failed: $dependency - $error');
  
  // Performance module logger
  static void performanceStartOperation(String operation) => Logger.performance('Starting: $operation');
  static void performanceEndOperation(String operation, Duration duration) => 
      Logger.performance('Completed: $operation in ${duration.inMilliseconds}ms');
  static void performanceSlowOperation(String operation, Duration duration) => 
      Logger.warning('Slow operation: $operation took ${duration.inMilliseconds}ms', 'PERF');
  static void performanceMemoryUsage(int bytes) => Logger.performance('Memory usage: ${(bytes / 1024 / 1024).toStringAsFixed(2)}MB');
  
  // Security module logger
  static void securityAuthAttempt(String email) => Logger.security('Authentication attempt: $email');
  static void securityAuthSuccess(String userId) => Logger.security('Authentication success: $userId');
  static void securityAuthFailure(String email, String reason) => 
      Logger.securityError('Authentication failure: $email - $reason');
  static void securitySuspiciousActivity(String activity) => 
      Logger.securityError('Suspicious activity detected: $activity');
  static void securityPermissionDenied(String resource) => 
      Logger.security('Permission denied for resource: $resource');
}