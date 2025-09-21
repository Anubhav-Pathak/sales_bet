import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get_it/get_it.dart';
import 'data/datasources/bet_remote_datasource.dart';
import 'data/repositories/bet_repository_impl.dart';
import 'domain/repositories/bet_repository.dart';
import 'domain/usecases/place_bet_usecase.dart';
import 'domain/usecases/resolve_bet_usecase.dart';
import 'domain/usecases/get_user_bets_usecase.dart';
import 'presentation/bloc/betting_bloc.dart';

void setupBettingDependencies(GetIt getIt) {
  // Data Sources
  getIt.registerLazySingleton<BetRemoteDataSource>(
    () => BetRemoteDataSourceImpl(
      firestore: getIt<FirebaseFirestore>(),
    ),
  );

  // Repositories
  getIt.registerLazySingleton<BetRepository>(
    () => BetRepositoryImpl(
      remoteDataSource: getIt<BetRemoteDataSource>(),
    ),
  );

  // Use Cases
  getIt.registerLazySingleton<PlaceBetUseCase>(
    () => PlaceBetUseCase(getIt<BetRepository>()),
  );

  getIt.registerLazySingleton<ResolveBetUseCase>(
    () => ResolveBetUseCase(getIt<BetRepository>()),
  );

  getIt.registerLazySingleton<GetUserBetsUseCase>(
    () => GetUserBetsUseCase(getIt<BetRepository>()),
  );

  // Bloc
  getIt.registerFactory<BettingBloc>(
    () => BettingBloc(
      placeBetUseCase: getIt<PlaceBetUseCase>(),
      resolveBetUseCase: getIt<ResolveBetUseCase>(),
      getUserBetsUseCase: getIt<GetUserBetsUseCase>(),
      betRepository: getIt<BetRepository>(),
    ),
  );
}
