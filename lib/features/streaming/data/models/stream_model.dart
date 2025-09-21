import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/stream_entity.dart';

class StreamModel extends StreamEntity {
  const StreamModel({
    required super.id,
    required super.title,
    required super.description,
    required super.streamUrl,
    required super.thumbnailUrl,
    required super.streamerId,
    required super.streamerName,
    required super.streamerAvatar,
    super.teamId,
    super.eventId,
    required super.status,
    required super.startTime,
    super.endTime,
    required super.viewerCount,
    required super.tags,
    required super.metadata,
  });

  factory StreamModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    
    return StreamModel(
      id: doc.id,
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      streamUrl: data['streamUrl'] ?? '',
      thumbnailUrl: data['thumbnailUrl'] ?? '',
      streamerId: data['streamerId'] ?? '',
      streamerName: data['streamerName'] ?? '',
      streamerAvatar: data['streamerAvatar'] ?? '',
      teamId: data['teamId'],
      eventId: data['eventId'],
      status: StreamStatus.values.firstWhere(
        (e) => e.name == data['status'],
        orElse: () => StreamStatus.scheduled,
      ),
      startTime: (data['startTime'] as Timestamp).toDate(),
      endTime: data['endTime'] != null 
          ? (data['endTime'] as Timestamp).toDate() 
          : null,
      viewerCount: data['viewerCount'] ?? 0,
      tags: List<String>.from(data['tags'] ?? []),
      metadata: Map<String, dynamic>.from(data['metadata'] ?? {}),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'title': title,
      'description': description,
      'streamUrl': streamUrl,
      'thumbnailUrl': thumbnailUrl,
      'streamerId': streamerId,
      'streamerName': streamerName,
      'streamerAvatar': streamerAvatar,
      'teamId': teamId,
      'eventId': eventId,
      'status': status.name,
      'startTime': Timestamp.fromDate(startTime),
      'endTime': endTime != null ? Timestamp.fromDate(endTime!) : null,
      'viewerCount': viewerCount,
      'tags': tags,
      'metadata': metadata,
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    };
  }

  factory StreamModel.fromEntity(StreamEntity entity) {
    return StreamModel(
      id: entity.id,
      title: entity.title,
      description: entity.description,
      streamUrl: entity.streamUrl,
      thumbnailUrl: entity.thumbnailUrl,
      streamerId: entity.streamerId,
      streamerName: entity.streamerName,
      streamerAvatar: entity.streamerAvatar,
      teamId: entity.teamId,
      eventId: entity.eventId,
      status: entity.status,
      startTime: entity.startTime,
      endTime: entity.endTime,
      viewerCount: entity.viewerCount,
      tags: entity.tags,
      metadata: entity.metadata,
    );
  }
}
