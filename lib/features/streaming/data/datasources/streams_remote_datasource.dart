import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../domain/entities/stream_entity.dart';
import '../../domain/entities/chat_message_entity.dart';
import '../models/stream_model.dart';
import '../models/chat_message_model.dart';

abstract class StreamsRemoteDataSource {
  Future<StreamEntity> startStream({
    required String title,
    required String description,
    required String streamUrl,
    required String streamerId,
    String? teamId,
    String? eventId,
  });

  Future<StreamEntity> endStream(String streamId);

  Future<StreamEntity> getStream(String streamId);

  Future<List<StreamEntity>> getActiveStreams();

  Future<List<StreamEntity>> getStreamsByTeam(String teamId);

  Future<List<StreamEntity>> getStreamsByEvent(String eventId);

  Stream<StreamEntity> watchStream(String streamId);

  Stream<List<StreamEntity>> watchActiveStreams();

  Stream<int> watchViewerCount(String streamId);

  Future<ChatMessageEntity> sendMessage({
    required String streamId,
    required String userId,
    required String userName,
    required String userAvatar,
    required String message,
    MessageType type = MessageType.text,
  });

  Stream<List<ChatMessageEntity>> watchChatMessages(String streamId);

  Future<void> incrementViewerCount(String streamId);

  Future<void> decrementViewerCount(String streamId);

  Future<void> joinStream(String streamId, String userId);

  Future<void> leaveStream(String streamId, String userId);
}

class StreamsRemoteDataSourceImpl implements StreamsRemoteDataSource {
  final FirebaseFirestore _firestore;
  final FirebaseAuth _firebaseAuth;

  StreamsRemoteDataSourceImpl({
    required FirebaseFirestore firestore,
    required FirebaseAuth firebaseAuth,
  }) : _firestore = firestore,
       _firebaseAuth = firebaseAuth;

  @override
  Future<StreamEntity> startStream({
    required String title,
    required String description,
    required String streamUrl,
    required String streamerId,
    String? teamId,
    String? eventId,
  }) async {
    try {
      final currentUser = _firebaseAuth.currentUser;
      if (currentUser == null) {
        throw Exception('User not authenticated');
      }

      final docRef = _firestore.collection('streams').doc();
      
      final streamModel = StreamModel(
        id: docRef.id,
        title: title,
        description: description,
        streamUrl: streamUrl,
        thumbnailUrl: '', // Will be set later
        streamerId: streamerId,
        streamerName: currentUser.displayName ?? 'Anonymous',
        streamerAvatar: currentUser.photoURL ?? '',
        teamId: teamId,
        eventId: eventId,
        status: StreamStatus.live,
        startTime: DateTime.now(),
        viewerCount: 0,
        tags: [],
        metadata: {},
      );

      await docRef.set(streamModel.toFirestore());

      // Initialize viewer count
      await _firestore
          .collection('streams')
          .doc(docRef.id)
          .collection('viewers')
          .doc('count')
          .set({'count': 0});

      return streamModel;
    } catch (e) {
      throw Exception('Failed to start stream: ${e.toString()}');
    }
  }

  @override
  Future<StreamEntity> endStream(String streamId) async {
    try {
      final docRef = _firestore.collection('streams').doc(streamId);
      
      await docRef.update({
        'status': StreamStatus.ended.name,
        'endTime': Timestamp.fromDate(DateTime.now()),
        'updatedAt': FieldValue.serverTimestamp(),
      });

      final doc = await docRef.get();
      return StreamModel.fromFirestore(doc);
    } catch (e) {
      throw Exception('Failed to end stream: ${e.toString()}');
    }
  }

  @override
  Future<StreamEntity> getStream(String streamId) async {
    try {
      final doc = await _firestore.collection('streams').doc(streamId).get();
      
      if (!doc.exists) {
        throw Exception('Stream not found');
      }

      return StreamModel.fromFirestore(doc);
    } catch (e) {
      throw Exception('Failed to get stream: ${e.toString()}');
    }
  }

  @override
  Future<List<StreamEntity>> getActiveStreams() async {
    try {
      final querySnapshot = await _firestore
          .collection('streams')
          .where('status', isEqualTo: StreamStatus.live.name)
          .orderBy('startTime', descending: true)
          .get();

      return querySnapshot.docs
          .map((doc) => StreamModel.fromFirestore(doc))
          .toList();
    } catch (e) {
      throw Exception('Failed to get active streams: ${e.toString()}');
    }
  }

  @override
  Future<List<StreamEntity>> getStreamsByTeam(String teamId) async {
    try {
      final querySnapshot = await _firestore
          .collection('streams')
          .where('teamId', isEqualTo: teamId)
          .orderBy('startTime', descending: true)
          .get();

      return querySnapshot.docs
          .map((doc) => StreamModel.fromFirestore(doc))
          .toList();
    } catch (e) {
      throw Exception('Failed to get streams by team: ${e.toString()}');
    }
  }

  @override
  Future<List<StreamEntity>> getStreamsByEvent(String eventId) async {
    try {
      final querySnapshot = await _firestore
          .collection('streams')
          .where('eventId', isEqualTo: eventId)
          .orderBy('startTime', descending: true)
          .get();

      return querySnapshot.docs
          .map((doc) => StreamModel.fromFirestore(doc))
          .toList();
    } catch (e) {
      throw Exception('Failed to get streams by event: ${e.toString()}');
    }
  }

  @override
  Stream<StreamEntity> watchStream(String streamId) {
    return _firestore
        .collection('streams')
        .doc(streamId)
        .snapshots()
        .map((doc) => StreamModel.fromFirestore(doc));
  }

  @override
  Stream<List<StreamEntity>> watchActiveStreams() {
    return _firestore
        .collection('streams')
        .where('status', isEqualTo: StreamStatus.live.name)
        .orderBy('startTime', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => StreamModel.fromFirestore(doc))
            .toList());
  }

  @override
  Stream<int> watchViewerCount(String streamId) {
    return _firestore
        .collection('streams')
        .doc(streamId)
        .collection('viewers')
        .doc('count')
        .snapshots()
        .map((doc) => doc.data()?['count'] ?? 0);
  }

  @override
  Future<ChatMessageEntity> sendMessage({
    required String streamId,
    required String userId,
    required String userName,
    required String userAvatar,
    required String message,
    MessageType type = MessageType.text,
  }) async {
    try {
      final docRef = _firestore
          .collection('streams')
          .doc(streamId)
          .collection('chat')
          .doc();

      final chatMessage = ChatMessageModel(
        id: docRef.id,
        streamId: streamId,
        userId: userId,
        userName: userName,
        userAvatar: userAvatar,
        message: message,
        timestamp: DateTime.now(),
        type: type,
      );

      await docRef.set(chatMessage.toFirestore());
      return chatMessage;
    } catch (e) {
      throw Exception('Failed to send message: ${e.toString()}');
    }
  }

  @override
  Stream<List<ChatMessageEntity>> watchChatMessages(String streamId) {
    return _firestore
        .collection('streams')
        .doc(streamId)
        .collection('chat')
        .orderBy('timestamp', descending: true)
        .limit(50)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => ChatMessageModel.fromFirestore(doc))
            .toList());
  }

  @override
  Future<void> incrementViewerCount(String streamId) async {
    try {
      await _firestore
          .collection('streams')
          .doc(streamId)
          .collection('viewers')
          .doc('count')
          .update({
        'count': FieldValue.increment(1),
      });
    } catch (e) {
      throw Exception('Failed to increment viewer count: ${e.toString()}');
    }
  }

  @override
  Future<void> decrementViewerCount(String streamId) async {
    try {
      await _firestore
          .collection('streams')
          .doc(streamId)
          .collection('viewers')
          .doc('count')
          .update({
        'count': FieldValue.increment(-1),
      });
    } catch (e) {
      throw Exception('Failed to decrement viewer count: ${e.toString()}');
    }
  }

  @override
  Future<void> joinStream(String streamId, String userId) async {
    try {
      await _firestore
          .collection('streams')
          .doc(streamId)
          .collection('viewers')
          .doc(userId)
          .set({
        'joinedAt': Timestamp.fromDate(DateTime.now()),
        'userId': userId,
      });

      await incrementViewerCount(streamId);
    } catch (e) {
      throw Exception('Failed to join stream: ${e.toString()}');
    }
  }

  @override
  Future<void> leaveStream(String streamId, String userId) async {
    try {
      await _firestore
          .collection('streams')
          .doc(streamId)
          .collection('viewers')
          .doc(userId)
          .delete();

      await decrementViewerCount(streamId);
    } catch (e) {
      throw Exception('Failed to leave stream: ${e.toString()}');
    }
  }
}
