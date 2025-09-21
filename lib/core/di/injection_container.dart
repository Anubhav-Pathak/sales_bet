import 'package:get_it/get_it.dart';

// External dependencies
import 'external_dependencies.dart' as external_deps;

// Feature-specific injection containers
import '../../features/auth/auth_injection.dart';
import '../../features/home/home_injection.dart';
import '../../features/teams/teams_injection.dart';
import '../../features/streaming/streaming_injection.dart';
import '../../features/admin/admin_injection.dart';
import '../../features/betting/betting_injection.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Initialize external dependencies first
  await external_deps.initExternalDependencies();
  
  // Initialize feature-specific dependency injection
  await initAuth();
  await initHome();
  await initTeams();
  await initStreaming();
  await initAdmin();
  setupBettingDependencies(sl);
}

// Export external dependencies function for direct access
Future<void> initExternalDependencies() => external_deps.initExternalDependencies();