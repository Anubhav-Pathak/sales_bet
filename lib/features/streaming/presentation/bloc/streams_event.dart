import 'package:equatable/equatable.dart';

abstract class StreamsEvent extends Equatable {
  const StreamsEvent();

  @override
  List<Object?> get props => [];
}

class LoadActiveStreams extends StreamsEvent {
  const LoadActiveStreams();
}

class LoadStream extends StreamsEvent {
  final String streamId;

  const LoadStream(this.streamId);

  @override
  List<Object?> get props => [streamId];
}

class StartStream extends StreamsEvent {
  final String title;
  final String description;
  final String streamUrl;
  final String? teamId;
  final String? eventId;

  const StartStream({
    required this.title,
    required this.description,
    required this.streamUrl,
    this.teamId,
    this.eventId,
  });

  @override
  List<Object?> get props => [title, description, streamUrl, teamId, eventId];
}

class EndStream extends StreamsEvent {
  final String streamId;

  const EndStream(this.streamId);

  @override
  List<Object?> get props => [streamId];
}

class JoinStream extends StreamsEvent {
  final String streamId;

  const JoinStream(this.streamId);

  @override
  List<Object?> get props => [streamId];
}

class LeaveStream extends StreamsEvent {
  final String streamId;

  const LeaveStream(this.streamId);

  @override
  List<Object?> get props => [streamId];
}

class SendChatMessage extends StreamsEvent {
  final String streamId;
  final String message;

  const SendChatMessage({
    required this.streamId,
    required this.message,
  });

  @override
  List<Object?> get props => [streamId, message];
}

class RefreshStreams extends StreamsEvent {
  const RefreshStreams();
}
