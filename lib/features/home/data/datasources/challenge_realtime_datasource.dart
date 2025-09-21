import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/challenge_entity.dart';
import '../models/challenge_model.dart';

abstract class ChallengeRealtimeDataSource {
  Stream<List<ChallengeEntity>> getOngoingChallengesStream();
  Stream<List<ChallengeEntity>> getAllChallengesStream();
  Stream<ChallengeEntity> getChallengeByIdStream(String id);
  Stream<List<ChallengeEntity>> getChallengesByTypeStream(ChallengeType type);
  Stream<List<ChallengeEntity>> getChallengesByStatusStream(ChallengeStatus status);
}

class ChallengeRealtimeDataSourceImpl implements ChallengeRealtimeDataSource {
  final FirebaseFirestore _firestore;

  ChallengeRealtimeDataSourceImpl({required FirebaseFirestore firestore})
      : _firestore = firestore;

  @override
  Stream<List<ChallengeEntity>> getOngoingChallengesStream() {
    return _firestore
        .collection('events')
        .where('status', isEqualTo: 'ongoing')
        .snapshots()
        .map((snapshot) {
      final now = Timestamp.now();
      
      // Filter for ongoing challenges in memory
      final ongoingChallenges = snapshot.docs.where((doc) {
        final data = doc.data();
        final startDate = data['startDate'] as Timestamp?;
        final endDate = data['endDate'] as Timestamp?;
        
        if (startDate == null || endDate == null) return false;
        
        final start = startDate.toDate();
        final end = endDate.toDate();
        final current = now.toDate();
        
        // Challenge is ongoing if: startDate <= now < endDate
        return (start.isBefore(current) || start.isAtSameMomentAs(current)) && 
               end.isAfter(current);
      }).toList();

      // Sort by endDate in memory
      ongoingChallenges.sort((a, b) {
        final aEndDate = a.data()['endDate'] as Timestamp;
        final bEndDate = b.data()['endDate'] as Timestamp;
        return aEndDate.compareTo(bEndDate);
      });

      return ongoingChallenges
          .map((doc) => ChallengeModel.fromFirestore(doc))
          .toList();
    })
    .handleError((error) {
      throw Exception('Failed to stream ongoing challenges: ${error.toString()}');
    });
  }

  @override
  Stream<List<ChallengeEntity>> getAllChallengesStream() {
    return _firestore
        .collection('events')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => ChallengeModel.fromFirestore(doc))
            .toList())
        .handleError((error) {
      throw Exception('Failed to stream all challenges: ${error.toString()}');
    });
  }

  @override
  Stream<ChallengeEntity> getChallengeByIdStream(String id) {
    return _firestore
        .collection('events')
        .doc(id)
        .snapshots()
        .where((snapshot) => snapshot.exists)
        .map((snapshot) => ChallengeModel.fromFirestore(snapshot))
        .handleError((error) {
      throw Exception('Failed to stream challenge: ${error.toString()}');
    });
  }

  @override
  Stream<List<ChallengeEntity>> getChallengesByTypeStream(ChallengeType type) {
    return _firestore
        .collection('events')
        .where('type', isEqualTo: type.name)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => ChallengeModel.fromFirestore(doc))
            .toList())
        .handleError((error) {
      throw Exception('Failed to stream challenges by type: ${error.toString()}');
    });
  }

  @override
  Stream<List<ChallengeEntity>> getChallengesByStatusStream(ChallengeStatus status) {
    return _firestore
        .collection('events')
        .where('status', isEqualTo: status.name)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => ChallengeModel.fromFirestore(doc))
            .toList())
        .handleError((error) {
      throw Exception('Failed to stream challenges by status: ${error.toString()}');
    });
  }
}
