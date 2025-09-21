import 'package:firebase_core/firebase_core.dart';

import '../../firebase_options.dart';
import '../di/external_dependencies.dart';
import '../utils/utils.dart';
import '../../features/auth/auth_injection.dart';
import '../../features/home/home_injection.dart';
import '../../features/teams/teams_injection.dart';
import '../../features/streaming/streaming_injection.dart';
import '../../features/admin/admin_injection.dart';
import 'firebase_connectivity_test.dart';
import 'local_storage_service.dart';

class InitializationService {
  static bool _isInitialized = false;
  static String? _error;
  static double _progress = 0.0;

  static bool get isInitialized => _isInitialized;
  static String? get error => _error;
  static double get progress => _progress;

  static Future<void> initialize() async {
    if (_isInitialized) return;

    try {
      ModuleLogger.initStart();
      _progress = 0.0;
      
      // Allow UI to update
      await Future.delayed(Duration.zero);
      
      // Initialize Firebase (30% of progress)
      ModuleLogger.firebaseInitializationStart();
      
      try {
        await Firebase.initializeApp(
          options: DefaultFirebaseOptions.currentPlatform,
        );
        ModuleLogger.firebaseInitializationSuccess();
      } catch (e) {
        ModuleLogger.firebaseInitializationFailure(e.toString());
        throw Exception('Firebase initialization failed: $e');
      }
      
      _progress = 0.3;
      await Future.delayed(Duration.zero); // Allow UI to update
      
      // Test Firebase connectivity (10% of progress)
      ModuleLogger.firebaseConnectivityTestStart();
      
      final isConnected = await FirebaseConnectivityTest.testFirebaseConnection();
      if (!isConnected) {
        ModuleLogger.firebaseConnectivityTestFailure('Connectivity test failed');
        Logger.warning('Firebase connectivity test failed, but continuing...', 'INIT');
      } else {
        ModuleLogger.firebaseConnectivityTestSuccess();
      }
      
      await FirebaseConnectivityTest.printFirebaseStatus();
      _progress = 0.4;
      ModuleLogger.initProgress(_progress);
      await Future.delayed(Duration.zero); // Allow UI to update
      
      // Initialize external dependencies (10% of progress)
      ModuleLogger.initDependencyStart('External Dependencies');
      
      await initExternalDependencies();
      ModuleLogger.initDependencySuccess('External Dependencies');
      _progress = 0.5;
      ModuleLogger.initProgress(_progress);
      await Future.delayed(Duration.zero); // Allow UI to update
      
      // Initialize local storage (5% of progress)
      ModuleLogger.initDependencyStart('Local Storage');
      await LocalStorageService.init();
      ModuleLogger.initDependencySuccess('Local Storage');
      _progress = 0.55;
      ModuleLogger.initProgress(_progress);
      await Future.delayed(Duration.zero); // Allow UI to update
      
      // Initialize feature dependencies (45% of progress)
      ModuleLogger.initDependencyStart('Feature Dependencies');
      
      // Initialize features in parallel for better performance
      await Future.wait([
        initAuth(),
        initHome(),
        initTeams(),
        initStreaming(),
        initAdmin(),
      ]);
      
      ModuleLogger.initDependencySuccess('Feature Dependencies');
      _progress = 1.0;
      _isInitialized = true;
      ModuleLogger.initSuccess();
    } catch (e) {
      _error = e.toString();
      ModuleLogger.initFailure(e.toString());
      rethrow;
    }
  }

  static void reset() {
    _isInitialized = false;
    _error = null;
    _progress = 0.0;
  }
}
