import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/bet_entity.dart';
import '../../domain/repositories/bet_repository.dart';
import '../models/bet_model.dart';

abstract class BetRemoteDataSource {
  Future<BetEntity> placeBet(PlaceBetParams params);
  Future<List<BetEntity>> getUserBets(String userId);
  Future<List<BetEntity>> getChallengeBets(String challengeId);
  Future<BetEntity> resolveBet(String betId, BetResolution resolution);
  Future<List<BetEntity>> getPendingBets();
  Future<BetEntity> getBetById(String betId);
  Future<void> cancelBet(String betId);
}

class BetRemoteDataSourceImpl implements BetRemoteDataSource {
  final FirebaseFirestore _firestore;

  BetRemoteDataSourceImpl({required FirebaseFirestore firestore})
      : _firestore = firestore;

  @override
  Future<BetEntity> placeBet(PlaceBetParams params) async {
    try {
      final betData = {
        'userId': params.userId,
        'challengeId': params.challengeId,
        'stakeAmount': params.stakeAmount,
        'betType': params.betType.name,
        'status': BetStatus.pending.name,
        'placedAt': FieldValue.serverTimestamp(),
        'resolvedAt': null,
        'winAmount': null,
        'notes': params.notes,
        'metadata': params.metadata,
      };

      final docRef = await _firestore.collection('bets').add(betData);
      final doc = await docRef.get();
      
      return BetModel.fromFirestore(doc);
    } catch (e) {
      throw Exception('Failed to place bet: ${e.toString()}');
    }
  }

  @override
  Future<List<BetEntity>> getUserBets(String userId) async {
    try {
      final querySnapshot = await _firestore
          .collection('bets')
          .where('userId', isEqualTo: userId)
          .orderBy('placedAt', descending: true)
          .get();

      return querySnapshot.docs
          .map((doc) => BetModel.fromFirestore(doc))
          .toList();
    } catch (e) {
      throw Exception('Failed to fetch user bets: ${e.toString()}');
    }
  }

  @override
  Future<List<BetEntity>> getChallengeBets(String challengeId) async {
    try {
      final querySnapshot = await _firestore
          .collection('bets')
          .where('challengeId', isEqualTo: challengeId)
          .orderBy('placedAt', descending: true)
          .get();

      return querySnapshot.docs
          .map((doc) => BetModel.fromFirestore(doc))
          .toList();
    } catch (e) {
      throw Exception('Failed to fetch challenge bets: ${e.toString()}');
    }
  }

  @override
  Future<BetEntity> resolveBet(String betId, BetResolution resolution) async {
    try {
      final updateData = {
        'status': resolution.status.name,
        'resolvedAt': FieldValue.serverTimestamp(),
        'winAmount': resolution.winAmount,
        'notes': resolution.resolutionNotes,
      };

      await _firestore.collection('bets').doc(betId).update(updateData);
      
      final doc = await _firestore.collection('bets').doc(betId).get();
      return BetModel.fromFirestore(doc);
    } catch (e) {
      throw Exception('Failed to resolve bet: ${e.toString()}');
    }
  }

  @override
  Future<List<BetEntity>> getPendingBets() async {
    try {
      final querySnapshot = await _firestore
          .collection('bets')
          .where('status', isEqualTo: BetStatus.pending.name)
          .orderBy('placedAt', descending: true)
          .get();

      return querySnapshot.docs
          .map((doc) => BetModel.fromFirestore(doc))
          .toList();
    } catch (e) {
      throw Exception('Failed to fetch pending bets: ${e.toString()}');
    }
  }

  @override
  Future<BetEntity> getBetById(String betId) async {
    try {
      final doc = await _firestore.collection('bets').doc(betId).get();
      if (!doc.exists) {
        throw Exception('Bet not found');
      }
      return BetModel.fromFirestore(doc);
    } catch (e) {
      throw Exception('Failed to fetch bet: ${e.toString()}');
    }
  }

  @override
  Future<void> cancelBet(String betId) async {
    try {
      await _firestore.collection('bets').doc(betId).update({
        'status': BetStatus.cancelled.name,
        'resolvedAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      throw Exception('Failed to cancel bet: ${e.toString()}');
    }
  }
}
