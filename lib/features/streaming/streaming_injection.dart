import 'package:get_it/get_it.dart';

import 'data/datasources/streams_remote_datasource.dart';
import 'data/repositories/streams_repository_impl.dart';
import 'domain/repositories/streams_repository.dart';
import 'domain/usecases/start_stream_usecase.dart';
import 'domain/usecases/get_stream_usecase.dart';
import 'domain/usecases/get_active_streams_usecase.dart';
import 'domain/usecases/send_chat_message_usecase.dart';
import 'presentation/bloc/streams_bloc.dart';

final sl = GetIt.instance;

Future<void> initStreaming() async {
  // Bloc
  sl.registerFactory(
    () => StreamsBloc(
      startStreamUseCase: sl(),
      getStreamUseCase: sl(),
      getActiveStreamsUseCase: sl(),
      sendChatMessageUseCase: sl(),
      streamsRepository: sl(),
      firebaseAuth: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => StartStreamUseCase(sl()));
  sl.registerLazySingleton(() => GetStreamUseCase(sl()));
  sl.registerLazySingleton(() => GetActiveStreamsUseCase(sl()));
  sl.registerLazySingleton(() => SendChatMessageUseCase(sl()));

  // Repository
  sl.registerLazySingleton<StreamsRepository>(
    () => StreamsRepositoryImpl(remoteDataSource: sl()),
  );

  // Data sources
  sl.registerLazySingleton<StreamsRemoteDataSource>(
    () => StreamsRemoteDataSourceImpl(
      firestore: sl(),
      firebaseAuth: sl(),
    ),
  );
}
