import 'package:equatable/equatable.dart';

class ChatMessageEntity extends Equatable {
  final String id;
  final String streamId;
  final String userId;
  final String userName;
  final String userAvatar;
  final String message;
  final DateTime timestamp;
  final MessageType type;
  final Map<String, dynamic>? metadata;

  const ChatMessageEntity({
    required this.id,
    required this.streamId,
    required this.userId,
    required this.userName,
    required this.userAvatar,
    required this.message,
    required this.timestamp,
    required this.type,
    this.metadata,
  });

  @override
  List<Object?> get props => [
        id,
        streamId,
        userId,
        userName,
        userAvatar,
        message,
        timestamp,
        type,
        metadata,
      ];

  ChatMessageEntity copyWith({
    String? id,
    String? streamId,
    String? userId,
    String? userName,
    String? userAvatar,
    String? message,
    DateTime? timestamp,
    MessageType? type,
    Map<String, dynamic>? metadata,
  }) {
    return ChatMessageEntity(
      id: id ?? this.id,
      streamId: streamId ?? this.streamId,
      userId: userId ?? this.userId,
      userName: userName ?? this.userName,
      userAvatar: userAvatar ?? this.userAvatar,
      message: message ?? this.message,
      timestamp: timestamp ?? this.timestamp,
      type: type ?? this.type,
      metadata: metadata ?? this.metadata,
    );
  }
}

enum MessageType {
  text,
  system,
  donation,
  follow,
  like,
}

extension MessageTypeExtension on MessageType {
  String get displayName {
    switch (this) {
      case MessageType.text:
        return 'Text';
      case MessageType.system:
        return 'System';
      case MessageType.donation:
        return 'Donation';
      case MessageType.follow:
        return 'Follow';
      case MessageType.like:
        return 'Like';
    }
  }

  bool get isUserMessage {
    return this == MessageType.text;
  }
}
