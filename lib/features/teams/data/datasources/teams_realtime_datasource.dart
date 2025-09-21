import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/team_entity.dart';
import '../../domain/repositories/teams_repository.dart';
import '../models/team_model.dart';

abstract class TeamsRealtimeDataSource {
  Stream<List<TeamEntity>> getTrendingTeamsStream();
  Stream<TeamEntity> getTeamByIdStream(String id);
  Stream<List<TeamEntity>> getLeaderboardStream({
    int limit = 50,
    LeaderboardSortBy sortBy = LeaderboardSortBy.totalScore,
  });
  
  // Follow/Unfollow real-time streams
  Stream<List<String>> getTeamFollowersStream(String teamId);
  Stream<bool> isFollowingTeamStream({
    required String teamId,
    required String userId,
  });
}

class TeamsRealtimeDataSourceImpl implements TeamsRealtimeDataSource {
  final FirebaseFirestore _firestore;

  TeamsRealtimeDataSourceImpl({required FirebaseFirestore firestore})
      : _firestore = firestore;

  @override
  Stream<List<TeamEntity>> getTrendingTeamsStream() {
    return _firestore
        .collection('teams')
        .orderBy('totalScore', descending: true)
        .limit(10)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => TeamModel.fromFirestore(doc))
            .toList())
        .handleError((error) {
      throw Exception('Failed to stream trending teams: ${error.toString()}');
    });
  }

  @override
  Stream<TeamEntity> getTeamByIdStream(String id) {
    return _firestore
        .collection('teams')
        .doc(id)
        .snapshots()
        .where((snapshot) => snapshot.exists)
        .map((snapshot) => TeamModel.fromFirestore(snapshot))
        .handleError((error) {
      throw Exception('Failed to stream team: ${error.toString()}');
    });
  }

  @override
  Stream<List<TeamEntity>> getLeaderboardStream({
    int limit = 50,
    LeaderboardSortBy sortBy = LeaderboardSortBy.totalScore,
  }) {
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

    return _firestore
        .collection('teams')
        .orderBy(orderByField, descending: true)
        .limit(limit)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => TeamModel.fromFirestore(doc))
            .toList())
        .handleError((error) {
      throw Exception('Failed to stream leaderboard: ${error.toString()}');
    });
  }

  @override
  Stream<List<String>> getTeamFollowersStream(String teamId) {
    return _firestore
        .collection('teams')
        .doc(teamId)
        .collection('followers')
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) => doc.id).toList())
        .handleError((error) {
      throw Exception('Failed to stream team followers: ${error.toString()}');
    });
  }

  @override
  Stream<bool> isFollowingTeamStream({
    required String teamId,
    required String userId,
  }) {
    return _firestore
        .collection('teams')
        .doc(teamId)
        .collection('followers')
        .doc(userId)
        .snapshots()
        .map((snapshot) => snapshot.exists)
        .handleError((error) {
      throw Exception('Failed to stream follow status: ${error.toString()}');
    });
  }
}
