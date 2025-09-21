import 'package:equatable/equatable.dart';
import '../../domain/entities/stream_entity.dart';
import '../../domain/entities/chat_message_entity.dart';

abstract class StreamsState extends Equatable {
  const StreamsState();

  @override
  List<Object?> get props => [];
}

class StreamsInitial extends StreamsState {
  const StreamsInitial();
}

class StreamsLoading extends StreamsState {
  const StreamsLoading();
}

class StreamsLoaded extends StreamsState {
  final List<StreamEntity> streams;

  const StreamsLoaded(this.streams);

  @override
  List<Object?> get props => [streams];
}

class StreamLoaded extends StreamsState {
  final StreamEntity stream;
  final List<ChatMessageEntity> messages;
  final int viewerCount;

  const StreamLoaded({
    required this.stream,
    required this.messages,
    required this.viewerCount,
  });

  @override
  List<Object?> get props => [stream, messages, viewerCount];
}

class StreamsError extends StreamsState {
  final String message;

  const StreamsError(this.message);

  @override
  List<Object?> get props => [message];
}

class StreamStarted extends StreamsState {
  final StreamEntity stream;

  const StreamStarted(this.stream);

  @override
  List<Object?> get props => [stream];
}

class StreamEnded extends StreamsState {
  const StreamEnded();
}

class ChatMessageSent extends StreamsState {
  final ChatMessageEntity message;

  const ChatMessageSent(this.message);

  @override
  List<Object?> get props => [message];
}
