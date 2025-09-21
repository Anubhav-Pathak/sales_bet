import 'data/datasources/admin_remote_datasource.dart';
import 'data/repositories/admin_repository_impl.dart';
import 'domain/repositories/admin_repository.dart';
import 'domain/usecases/seed_data_usecase.dart';
import 'presentation/bloc/admin_bloc.dart';

// Use the main GetIt instance from the core
import '../../../core/di/injection_container.dart' as core;

Future<void> initAdmin() async {
  // BLoC
  core.sl.registerFactory(
    () => AdminBloc(
      seedDataUseCase: core.sl(),
      checkDataExistsUseCase: core.sl(),
      clearAllDataUseCase: core.sl(),
    ),
  );

  // Use cases
  core.sl.registerLazySingleton(() => SeedDataUseCase(repository: core.sl()));
  core.sl.registerLazySingleton(() => CheckDataExistsUseCase(repository: core.sl()));
  core.sl.registerLazySingleton(() => ClearAllDataUseCase(repository: core.sl()));

  // Repository
  core.sl.registerLazySingleton<AdminRepository>(
    () => AdminRepositoryImpl(remoteDataSource: core.sl()),
  );

  // Data sources
  core.sl.registerLazySingleton<AdminRemoteDataSource>(
    () => AdminRemoteDataSourceImpl(),
  );
}
