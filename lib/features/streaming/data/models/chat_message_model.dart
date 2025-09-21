import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/chat_message_entity.dart';

class ChatMessageModel extends ChatMessageEntity {
  const ChatMessageModel({
    required super.id,
    required super.streamId,
    required super.userId,
    required super.userName,
    required super.userAvatar,
    required super.message,
    required super.timestamp,
    required super.type,
    super.metadata,
  });

  factory ChatMessageModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    
    return ChatMessageModel(
      id: doc.id,
      streamId: data['streamId'] ?? '',
      userId: data['userId'] ?? '',
      userName: data['userName'] ?? '',
      userAvatar: data['userAvatar'] ?? '',
      message: data['message'] ?? '',
      timestamp: (data['timestamp'] as Timestamp).toDate(),
      type: MessageType.values.firstWhere(
        (e) => e.name == data['type'],
        orElse: () => MessageType.text,
      ),
      metadata: data['metadata'] != null 
          ? Map<String, dynamic>.from(data['metadata']) 
          : null,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'streamId': streamId,
      'userId': userId,
      'userName': userName,
      'userAvatar': userAvatar,
      'message': message,
      'timestamp': Timestamp.fromDate(timestamp),
      'type': type.name,
      'metadata': metadata,
    };
  }

  factory ChatMessageModel.fromEntity(ChatMessageEntity entity) {
    return ChatMessageModel(
      id: entity.id,
      streamId: entity.streamId,
      userId: entity.userId,
      userName: entity.userName,
      userAvatar: entity.userAvatar,
      message: entity.message,
      timestamp: entity.timestamp,
      type: entity.type,
      metadata: entity.metadata,
    );
  }
}
