import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/team_entity.dart';
import '../../domain/repositories/teams_repository.dart';
import '../models/team_model.dart';

abstract class TeamsRemoteDataSource {
  Future<List<TeamEntity>> getTrendingTeams();
  Future<TeamEntity> getTeamById(String id);
  Future<List<TeamEntity>> getLeaderboard({
    int limit = 50,
    LeaderboardSortBy sortBy = LeaderboardSortBy.totalScore,
  });
  
  // Follow/Unfollow methods
  Future<void> followTeam({
    required String teamId,
    required String userId,
  });
  Future<void> unfollowTeam({
    required String teamId,
    required String userId,
  });
  Future<bool> isFollowingTeam({
    required String teamId,
    required String userId,
  });
  Future<List<String>> getTeamFollowers(String teamId);
}

class TeamsRemoteDataSourceImpl implements TeamsRemoteDataSource {
  final FirebaseFirestore _firestore;

  TeamsRemoteDataSourceImpl({required FirebaseFirestore firestore})
      : _firestore = firestore;

  @override
  Future<List<TeamEntity>> getTrendingTeams() async {
    try {
      final querySnapshot = await _firestore
          .collection('teams')
          .orderBy('totalScore', descending: true)
          .limit(10)
          .get();

      return querySnapshot.docs
          .map((doc) => TeamModel.fromFirestore(doc))
          .toList();
    } catch (e) {
      throw Exception('Failed to fetch trending teams: ${e.toString()}');
    }
  }

  @override
  Future<TeamEntity> getTeamById(String id) async {
    try {
      final doc = await _firestore.collection('teams').doc(id).get();
      if (!doc.exists) {
        throw Exception('Team not found');
      }
      return TeamModel.fromFirestore(doc);
    } catch (e) {
      throw Exception('Failed to fetch team: ${e.toString()}');
    }
  }

  @override
  Future<List<TeamEntity>> getLeaderboard({
    int limit = 50,
    LeaderboardSortBy sortBy = LeaderboardSortBy.totalScore,
  }) async {
    try {
      String orderByField;
      switch (sortBy) {
        case LeaderboardSortBy.totalScore:
          orderByField = 'totalScore';
          break;
        case LeaderboardSortBy.monthlyScore:
          orderByField = 'monthlyScore';
          break;
        case LeaderboardSortBy.weeklyScore:
          orderByField = 'weeklyScore';
          break;
        case LeaderboardSortBy.followers:
          orderByField = 'followerCount';
          break;
      }

      final querySnapshot = await _firestore
          .collection('teams')
          .orderBy(orderByField, descending: true)
          .limit(limit)
          .get();

      return querySnapshot.docs
          .map((doc) => TeamModel.fromFirestore(doc))
          .toList();
    } catch (e) {
      throw Exception('Failed to fetch leaderboard: ${e.toString()}');
    }
  }

  @override
  Future<void> followTeam({
    required String teamId,
    required String userId,
  }) async {
    try {
      await _firestore
          .collection('teams')
          .doc(teamId)
          .collection('followers')
          .doc(userId)
          .set({
        'userId': userId,
        'followedAt': Timestamp.now(),
      });

      // Update follower count in team document
      await _firestore.collection('teams').doc(teamId).update({
        'followerCount': FieldValue.increment(1),
        'updatedAt': Timestamp.now(),
      });
    } catch (e) {
      throw Exception('Failed to follow team: ${e.toString()}');
    }
  }

  @override
  Future<void> unfollowTeam({
    required String teamId,
    required String userId,
  }) async {
    try {
      await _firestore
          .collection('teams')
          .doc(teamId)
          .collection('followers')
          .doc(userId)
          .delete();

      // Update follower count in team document
      await _firestore.collection('teams').doc(teamId).update({
        'followerCount': FieldValue.increment(-1),
        'updatedAt': Timestamp.now(),
      });
    } catch (e) {
      throw Exception('Failed to unfollow team: ${e.toString()}');
    }
  }

  @override
  Future<bool> isFollowingTeam({
    required String teamId,
    required String userId,
  }) async {
    try {
      final doc = await _firestore
          .collection('teams')
          .doc(teamId)
          .collection('followers')
          .doc(userId)
          .get();
      return doc.exists;
    } catch (e) {
      throw Exception('Failed to check follow status: ${e.toString()}');
    }
  }

  @override
  Future<List<String>> getTeamFollowers(String teamId) async {
    try {
      final querySnapshot = await _firestore
          .collection('teams')
          .doc(teamId)
          .collection('followers')
          .get();

      return querySnapshot.docs.map((doc) => doc.id).toList();
    } catch (e) {
      throw Exception('Failed to fetch team followers: ${e.toString()}');
    }
  }
}
