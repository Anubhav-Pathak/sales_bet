import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/challenge_entity.dart';
import '../models/challenge_model.dart';

abstract class ChallengeRemoteDataSource {
  Future<List<ChallengeEntity>> getOngoingChallenges();
  Future<List<ChallengeEntity>> getAllChallenges();
  Future<ChallengeEntity> getChallengeById(String id);
  Future<List<ChallengeEntity>> getChallengesByType(ChallengeType type);
  Future<List<ChallengeEntity>> getChallengesByStatus(ChallengeStatus status);
}

class ChallengeRemoteDataSourceImpl implements ChallengeRemoteDataSource {
  final FirebaseFirestore _firestore;

  ChallengeRemoteDataSourceImpl({required FirebaseFirestore firestore})
      : _firestore = firestore;

  @override
  Future<List<ChallengeEntity>> getOngoingChallenges() async {
    try {
      final now = Timestamp.now();
      
      // Alternative approach: Query by status only, then filter in memory
      // This avoids the need for composite indexes entirely
      final querySnapshot = await _firestore
          .collection('events')
          .where('status', isEqualTo: 'ongoing')
          .get();

      // Filter for ongoing challenges in memory
      final ongoingChallenges = querySnapshot.docs.where((doc) {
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
    } catch (e) {
      throw Exception('Failed to fetch ongoing challenges: ${e.toString()}');
    }
  }

  @override
  Future<List<ChallengeEntity>> getAllChallenges() async {
    try {
      final querySnapshot = await _firestore
          .collection('events')
          .orderBy('createdAt', descending: true)
          .get();

      return querySnapshot.docs
          .map((doc) => ChallengeModel.fromFirestore(doc))
          .toList();
    } catch (e) {
      throw Exception('Failed to fetch all challenges: ${e.toString()}');
    }
  }

  @override
  Future<ChallengeEntity> getChallengeById(String id) async {
    try {
      final doc = await _firestore.collection('events').doc(id).get();
      if (!doc.exists) {
        throw Exception('Challenge not found');
      }
      return ChallengeModel.fromFirestore(doc);
    } catch (e) {
      throw Exception('Failed to fetch challenge: ${e.toString()}');
    }
  }

  @override
  Future<List<ChallengeEntity>> getChallengesByType(ChallengeType type) async {
    try {
      final querySnapshot = await _firestore
          .collection('events')
          .where('type', isEqualTo: type.name)
          .orderBy('createdAt', descending: true)
          .get();

      return querySnapshot.docs
          .map((doc) => ChallengeModel.fromFirestore(doc))
          .toList();
    } catch (e) {
      throw Exception('Failed to fetch challenges by type: ${e.toString()}');
    }
  }

  @override
  Future<List<ChallengeEntity>> getChallengesByStatus(ChallengeStatus status) async {
    try {
      final querySnapshot = await _firestore
          .collection('events')
          .where('status', isEqualTo: status.name)
          .orderBy('createdAt', descending: true)
          .get();

      return querySnapshot.docs
          .map((doc) => ChallengeModel.fromFirestore(doc))
          .toList();
    } catch (e) {
      throw Exception('Failed to fetch challenges by status: ${e.toString()}');
    }
  }
}
