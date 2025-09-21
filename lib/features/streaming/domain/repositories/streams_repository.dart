import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/stream_entity.dart';
import '../entities/chat_message_entity.dart';

abstract class StreamsRepository {
  // Stream management
  Future<Either<Failure, StreamEntity>> startStream({
    required String title,
    required String description,
    required String streamUrl,
    required String streamerId,
    String? teamId,
    String? eventId,
  });

  Future<Either<Failure, StreamEntity>> endStream(String streamId);

  Future<Either<Failure, StreamEntity>> getStream(String streamId);

  Future<Either<Failure, List<StreamEntity>>> getActiveStreams();

  Future<Either<Failure, List<StreamEntity>>> getStreamsByTeam(String teamId);

  Future<Either<Failure, List<StreamEntity>>> getStreamsByEvent(String eventId);

  // Real-time stream updates
  Stream<StreamEntity> watchStream(String streamId);

  Stream<List<StreamEntity>> watchActiveStreams();

  Stream<int> watchViewerCount(String streamId);

  // Chat functionality
  Future<Either<Failure, ChatMessageEntity>> sendMessage({
    required String streamId,
    required String userId,
    required String userName,
    required String userAvatar,
    required String message,
    MessageType type = MessageType.text,
  });

  Stream<List<ChatMessageEntity>> watchChatMessages(String streamId);

  // Viewer count management
  Future<Either<Failure, void>> incrementViewerCount(String streamId);

  Future<Either<Failure, void>> decrementViewerCount(String streamId);

  Future<Either<Failure, void>> joinStream(String streamId, String userId);

  Future<Either<Failure, void>> leaveStream(String streamId, String userId);
}
