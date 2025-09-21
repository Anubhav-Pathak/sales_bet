import 'package:equatable/equatable.dart';

class StreamEntity extends Equatable {
  final String id;
  final String title;
  final String description;
  final String streamUrl;
  final String thumbnailUrl;
  final String streamerId;
  final String streamerName;
  final String streamerAvatar;
  final String? teamId;
  final String? eventId;
  final StreamStatus status;
  final DateTime startTime;
  final DateTime? endTime;
  final int viewerCount;
  final List<String> tags;
  final Map<String, dynamic> metadata;

  const StreamEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.streamUrl,
    required this.thumbnailUrl,
    required this.streamerId,
    required this.streamerName,
    required this.streamerAvatar,
    this.teamId,
    this.eventId,
    required this.status,
    required this.startTime,
    this.endTime,
    required this.viewerCount,
    required this.tags,
    required this.metadata,
  });

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        streamUrl,
        thumbnailUrl,
        streamerId,
        streamerName,
        streamerAvatar,
        teamId,
        eventId,
        status,
        startTime,
        endTime,
        viewerCount,
        tags,
        metadata,
      ];

  StreamEntity copyWith({
    String? id,
    String? title,
    String? description,
    String? streamUrl,
    String? thumbnailUrl,
    String? streamerId,
    String? streamerName,
    String? streamerAvatar,
    String? teamId,
    String? eventId,
    StreamStatus? status,
    DateTime? startTime,
    DateTime? endTime,
    int? viewerCount,
    List<String>? tags,
    Map<String, dynamic>? metadata,
  }) {
    return StreamEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      streamUrl: streamUrl ?? this.streamUrl,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      streamerId: streamerId ?? this.streamerId,
      streamerName: streamerName ?? this.streamerName,
      streamerAvatar: streamerAvatar ?? this.streamerAvatar,
      teamId: teamId ?? this.teamId,
      eventId: eventId ?? this.eventId,
      status: status ?? this.status,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      viewerCount: viewerCount ?? this.viewerCount,
      tags: tags ?? this.tags,
      metadata: metadata ?? this.metadata,
    );
  }
}

enum StreamStatus {
  scheduled,
  live,
  ended,
  cancelled,
}

extension StreamStatusExtension on StreamStatus {
  String get displayName {
    switch (this) {
      case StreamStatus.scheduled:
        return 'Scheduled';
      case StreamStatus.live:
        return 'Live';
      case StreamStatus.ended:
        return 'Ended';
      case StreamStatus.cancelled:
        return 'Cancelled';
    }
  }

  bool get isActive {
    return this == StreamStatus.live;
  }
}
