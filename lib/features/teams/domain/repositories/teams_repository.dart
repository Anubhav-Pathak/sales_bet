import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/team_entity.dart';

enum LeaderboardSortBy {
  totalScore,
  monthlyScore,
  weeklyScore,
  followers,
}

abstract class TeamsRepository {
  // Traditional async methods
  Future<Either<Failure, List<TeamEntity>>> getTrendingTeams();
  Future<Either<Failure, TeamEntity>> getTeamById(String id);
  Future<Either<Failure, List<TeamEntity>>> getLeaderboard({
    int limit = 50,
    LeaderboardSortBy sortBy = LeaderboardSortBy.totalScore,
  });
  
  // Follow/Unfollow methods
  Future<Either<Failure, void>> followTeam({
    required String teamId,
    required String userId,
  });
  Future<Either<Failure, void>> unfollowTeam({
    required String teamId,
    required String userId,
  });
  Future<Either<Failure, bool>> isFollowingTeam({
    required String teamId,
    required String userId,
  });
  Future<Either<Failure, List<String>>> getTeamFollowers(String teamId);
  
  // Real-time stream methods
  Stream<List<TeamEntity>> getTrendingTeamsStream();
  Stream<TeamEntity> getTeamByIdStream(String id);
  Stream<List<TeamEntity>> getLeaderboardStream({
    int limit = 50,
    LeaderboardSortBy sortBy = LeaderboardSortBy.totalScore,
  });
  Stream<List<String>> getTeamFollowersStream(String teamId);
  Stream<bool> isFollowingTeamStream({
    required String teamId,
    required String userId,
  });
}
