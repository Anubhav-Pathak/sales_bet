import 'package:dartz/dartz.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../../core/error/failures.dart';
import '../entities/chat_message_entity.dart';
import '../repositories/streams_repository.dart';

class SendChatMessageUseCase implements UseCase<ChatMessageEntity, SendChatMessageParams> {
  final StreamsRepository repository;

  SendChatMessageUseCase(this.repository);

  @override
  Future<Either<Failure, ChatMessageEntity>> call(SendChatMessageParams params) async {
    return await repository.sendMessage(
      streamId: params.streamId,
      userId: params.userId,
      userName: params.userName,
      userAvatar: params.userAvatar,
      message: params.message,
      type: params.type,
    );
  }
}

class SendChatMessageParams {
  final String streamId;
  final String userId;
  final String userName;
  final String userAvatar;
  final String message;
  final MessageType type;

  SendChatMessageParams({
    required this.streamId,
    required this.userId,
    required this.userName,
    required this.userAvatar,
    required this.message,
    this.type = MessageType.text,
  });
}
