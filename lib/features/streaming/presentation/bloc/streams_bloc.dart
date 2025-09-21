import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../core/usecases/usecase.dart';
import '../../domain/usecases/start_stream_usecase.dart';
import '../../domain/usecases/get_stream_usecase.dart';
import '../../domain/usecases/get_active_streams_usecase.dart';
import '../../domain/usecases/send_chat_message_usecase.dart';
import '../../domain/repositories/streams_repository.dart';
import '../../domain/entities/stream_entity.dart';
import '../../domain/entities/chat_message_entity.dart';
import 'streams_event.dart';
import 'streams_state.dart';

class StreamsBloc extends Bloc<StreamsEvent, StreamsState> {
  final StartStreamUseCase startStreamUseCase;
  final GetStreamUseCase getStreamUseCase;
  final GetActiveStreamsUseCase getActiveStreamsUseCase;
  final SendChatMessageUseCase sendChatMessageUseCase;
  final StreamsRepository streamsRepository;
  final FirebaseAuth firebaseAuth;

  StreamsBloc({
    required this.startStreamUseCase,
    required this.getStreamUseCase,
    required this.getActiveStreamsUseCase,
    required this.sendChatMessageUseCase,
    required this.streamsRepository,
    required this.firebaseAuth,
  }) : super(const StreamsInitial()) {
    on<LoadActiveStreams>(_onLoadActiveStreams);
    on<LoadStream>(_onLoadStream);
    on<StartStream>(_onStartStream);
    on<EndStream>(_onEndStream);
    on<JoinStream>(_onJoinStream);
    on<LeaveStream>(_onLeaveStream);
    on<SendChatMessage>(_onSendChatMessage);
    on<RefreshStreams>(_onRefreshStreams);
  }

  void _onLoadActiveStreams(
    LoadActiveStreams event,
    Emitter<StreamsState> emit,
  ) async {
    emit(const StreamsLoading());

    final result = await getActiveStreamsUseCase(NoParams());
    result.fold(
      (failure) => emit(StreamsError(failure.toString())),
      (streams) => emit(StreamsLoaded(streams)),
    );
  }

  void _onLoadStream(
    LoadStream event,
    Emitter<StreamsState> emit,
  ) async {
    emit(const StreamsLoading());

    final result = await getStreamUseCase(event.streamId);
    result.fold(
      (failure) => emit(StreamsError(failure.toString())),
      (stream) {
        // Start listening to real-time updates
        _listenToStreamUpdates(event.streamId, emit);
      },
    );
  }

  void _onStartStream(
    StartStream event,
    Emitter<StreamsState> emit,
  ) async {
    final currentUser = firebaseAuth.currentUser;
    if (currentUser == null) {
      emit(const StreamsError('User not authenticated'));
      return;
    }

    emit(const StreamsLoading());

    final result = await startStreamUseCase(StartStreamParams(
      title: event.title,
      description: event.description,
      streamUrl: event.streamUrl,
      streamerId: currentUser.uid,
      teamId: event.teamId,
      eventId: event.eventId,
    ));

    result.fold(
      (failure) => emit(StreamsError(failure.toString())),
      (stream) => emit(StreamStarted(stream)),
    );
  }

  void _onEndStream(
    EndStream event,
    Emitter<StreamsState> emit,
  ) async {
    final result = await streamsRepository.endStream(event.streamId);
    result.fold(
      (failure) => emit(StreamsError(failure.toString())),
      (_) => emit(const StreamEnded()),
    );
  }

  void _onJoinStream(
    JoinStream event,
    Emitter<StreamsState> emit,
  ) async {
    final currentUser = firebaseAuth.currentUser;
    if (currentUser == null) {
      emit(const StreamsError('User not authenticated'));
      return;
    }

    final result = await streamsRepository.joinStream(event.streamId, currentUser.uid);
    result.fold(
      (failure) => emit(StreamsError(failure.toString())),
      (_) {
        // Start listening to stream updates
        _listenToStreamUpdates(event.streamId, emit);
      },
    );
  }

  void _onLeaveStream(
    LeaveStream event,
    Emitter<StreamsState> emit,
  ) async {
    final currentUser = firebaseAuth.currentUser;
    if (currentUser == null) {
      emit(const StreamsError('User not authenticated'));
      return;
    }

    final result = await streamsRepository.leaveStream(event.streamId, currentUser.uid);
    result.fold(
      (failure) => emit(StreamsError(failure.toString())),
      (_) {
        // Stop listening to stream updates
        emit(const StreamsInitial());
      },
    );
  }

  void _onSendChatMessage(
    SendChatMessage event,
    Emitter<StreamsState> emit,
  ) async {
    final currentUser = firebaseAuth.currentUser;
    if (currentUser == null) {
      emit(const StreamsError('User not authenticated'));
      return;
    }

    final result = await sendChatMessageUseCase(SendChatMessageParams(
      streamId: event.streamId,
      userId: currentUser.uid,
      userName: currentUser.displayName ?? 'Anonymous',
      userAvatar: currentUser.photoURL ?? '',
      message: event.message,
    ));

    result.fold(
      (failure) => emit(StreamsError(failure.toString())),
      (message) => emit(ChatMessageSent(message)),
    );
  }

  void _onRefreshStreams(
    RefreshStreams event,
    Emitter<StreamsState> emit,
  ) async {
    add(const LoadActiveStreams());
  }

  void _listenToStreamUpdates(String streamId, Emitter<StreamsState> emit) {
    // Combine stream data, chat messages, and viewer count
    CombineLatestStream.list([
      streamsRepository.watchStream(streamId),
      streamsRepository.watchChatMessages(streamId),
      streamsRepository.watchViewerCount(streamId),
    ]).listen((data) {
      final stream = data[0] as StreamEntity;
      final messages = data[1] as List<ChatMessageEntity>;
      final viewerCount = data[2] as int;

      emit(StreamLoaded(
        stream: stream,
        messages: messages,
        viewerCount: viewerCount,
      ));
    }).onError((error) {
      emit(StreamsError(error.toString()));
    });
  }
}
