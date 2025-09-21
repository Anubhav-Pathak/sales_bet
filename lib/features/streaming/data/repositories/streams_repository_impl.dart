import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/stream_entity.dart';
import '../../domain/entities/chat_message_entity.dart';
import '../../domain/repositories/streams_repository.dart';
import '../datasources/streams_remote_datasource.dart';

class StreamsRepositoryImpl implements StreamsRepository {
  final StreamsRemoteDataSource remoteDataSource;

  StreamsRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, StreamEntity>> startStream({
    required String title,
    required String description,
    required String streamUrl,
    required String streamerId,
    String? teamId,
    String? eventId,
  }) async {
    try {
      final result = await remoteDataSource.startStream(
        title: title,
        description: description,
        streamUrl: streamUrl,
        streamerId: streamerId,
        teamId: teamId,
        eventId: eventId,
      );
      return Right(result);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, StreamEntity>> endStream(String streamId) async {
    try {
      final result = await remoteDataSource.endStream(streamId);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, StreamEntity>> getStream(String streamId) async {
    try {
      final result = await remoteDataSource.getStream(streamId);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, List<StreamEntity>>> getActiveStreams() async {
    try {
      final result = await remoteDataSource.getActiveStreams();
      return Right(result);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, List<StreamEntity>>> getStreamsByTeam(String teamId) async {
    try {
      final result = await remoteDataSource.getStreamsByTeam(teamId);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, List<StreamEntity>>> getStreamsByEvent(String eventId) async {
    try {
      final result = await remoteDataSource.getStreamsByEvent(eventId);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Stream<StreamEntity> watchStream(String streamId) {
    return remoteDataSource.watchStream(streamId);
  }

  @override
  Stream<List<StreamEntity>> watchActiveStreams() {
    return remoteDataSource.watchActiveStreams();
  }

  @override
  Stream<int> watchViewerCount(String streamId) {
    return remoteDataSource.watchViewerCount(streamId);
  }

  @override
  Future<Either<Failure, ChatMessageEntity>> sendMessage({
    required String streamId,
    required String userId,
    required String userName,
    required String userAvatar,
    required String message,
    MessageType type = MessageType.text,
  }) async {
    try {
      final result = await remoteDataSource.sendMessage(
        streamId: streamId,
        userId: userId,
        userName: userName,
        userAvatar: userAvatar,
        message: message,
        type: type,
      );
      return Right(result);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Stream<List<ChatMessageEntity>> watchChatMessages(String streamId) {
    return remoteDataSource.watchChatMessages(streamId);
  }

  @override
  Future<Either<Failure, void>> incrementViewerCount(String streamId) async {
    try {
      await remoteDataSource.incrementViewerCount(streamId);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> decrementViewerCount(String streamId) async {
    try {
      await remoteDataSource.decrementViewerCount(streamId);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> joinStream(String streamId, String userId) async {
    try {
      await remoteDataSource.joinStream(streamId, userId);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> leaveStream(String streamId, String userId) async {
    try {
      await remoteDataSource.leaveStream(streamId, userId);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure());
    }
  }
}
