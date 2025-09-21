import 'package:get_it/get_it.dart';
import 'data/datasources/challenge_remote_datasource.dart';
import 'data/datasources/challenge_realtime_datasource.dart';
import 'data/repositories/challenge_repository_impl.dart';
import 'domain/repositories/challenge_repository.dart';
import 'domain/usecases/get_challenges_usecase.dart';
import 'domain/usecases/get_challenges_realtime_usecase.dart';
import 'presentation/bloc/dashboard_bloc.dart';
import 'presentation/bloc/dashboard_realtime_bloc.dart';
import '../teams/domain/usecases/get_trending_teams_usecase.dart';

final sl = GetIt.instance;

Future<void> initHome() async {
  // Blocs
  sl.registerFactory(
    () => DashboardBloc(
      getChallengesUseCase: sl(),
      getTrendingTeamsUseCase: sl<GetTrendingTeamsUseCase>(),
    ),
  );

  sl.registerFactory(
    () => DashboardRealtimeBloc(
      getChallengesRealtimeUseCase: sl(),
      getTrendingTeamsRealtimeUseCase: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => GetChallengesUseCase(sl()));
  sl.registerLazySingleton(() => GetChallengesRealtimeUseCase(sl()));

  // Repository
  sl.registerLazySingleton<ChallengeRepository>(
    () => ChallengeRepositoryImpl(
      remoteDataSource: sl(),
      realtimeDataSource: sl(),
    ),
  );

  // Data sources
  sl.registerLazySingleton<ChallengeRemoteDataSource>(
    () => ChallengeRemoteDataSourceImpl(firestore: sl()),
  );

  sl.registerLazySingleton<ChallengeRealtimeDataSource>(
    () => ChallengeRealtimeDataSourceImpl(firestore: sl()),
  );
}
