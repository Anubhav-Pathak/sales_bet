import 'package:get_it/get_it.dart';
import 'data/datasources/teams_remote_datasource.dart';
import 'data/datasources/teams_realtime_datasource.dart';
import 'data/repositories/teams_repository_impl.dart';
import 'domain/repositories/teams_repository.dart';
import 'domain/usecases/get_trending_teams_usecase.dart';
import 'domain/usecases/get_team_details_usecase.dart';
import 'domain/usecases/follow_team_usecase.dart';
import 'domain/usecases/unfollow_team_usecase.dart';
import 'domain/usecases/get_leaderboard_usecase.dart';
import 'domain/usecases/check_follow_status_usecase.dart';
import 'domain/usecases/get_teams_realtime_usecase.dart';
import 'presentation/bloc/teams_bloc.dart';

final sl = GetIt.instance;

Future<void> initTeams() async {
  // Bloc
  sl.registerFactory(
    () => TeamsBloc(
      getTeamDetailsUseCase: sl(),
      followTeamUseCase: sl(),
      unfollowTeamUseCase: sl(),
      getLeaderboardUseCase: sl(),
      checkFollowStatusUseCase: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => GetTrendingTeamsUseCase(sl()));
  sl.registerLazySingleton(() => GetTeamDetailsUseCase(sl()));
  sl.registerLazySingleton(() => FollowTeamUseCase(sl()));
  sl.registerLazySingleton(() => UnfollowTeamUseCase(sl()));
  sl.registerLazySingleton(() => GetLeaderboardUseCase(sl()));
  sl.registerLazySingleton(() => CheckFollowStatusUseCase(sl()));
  sl.registerLazySingleton(() => GetTrendingTeamsRealtimeUseCase(sl()));
  sl.registerLazySingleton(() => GetLeaderboardRealtimeUseCase(sl()));

  // Repository
  sl.registerLazySingleton<TeamsRepository>(
    () => TeamsRepositoryImpl(
      remoteDataSource: sl(),
      realtimeDataSource: sl(),
    ),
  );

  // Data sources
  sl.registerLazySingleton<TeamsRemoteDataSource>(
    () => TeamsRemoteDataSourceImpl(firestore: sl()),
  );

  sl.registerLazySingleton<TeamsRealtimeDataSource>(
    () => TeamsRealtimeDataSourceImpl(firestore: sl()),
  );

}
