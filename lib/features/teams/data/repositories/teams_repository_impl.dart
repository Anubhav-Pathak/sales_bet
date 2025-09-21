import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/error/exceptions.dart';
import '../../domain/entities/team_entity.dart';
import '../../domain/repositories/teams_repository.dart';
import '../datasources/teams_remote_datasource.dart';
import '../datasources/teams_realtime_datasource.dart';

class TeamsRepositoryImpl implements TeamsRepository {
  final TeamsRemoteDataSource remoteDataSource;
  final TeamsRealtimeDataSource realtimeDataSource;

  TeamsRepositoryImpl({
    required this.remoteDataSource,
    required this.realtimeDataSource,
  });

  @override
  Future<Either<Failure, List<TeamEntity>>> getTrendingTeams() async {
    try {
      final teams = await remoteDataSource.getTrendingTeams();
      return Right(teams);
    } on ServerException {
      return Left(ServerFailure());
    } on NetworkException {
      return Left(NetworkFailure());
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, TeamEntity>> getTeamById(String id) async {
    try {
      final team = await remoteDataSource.getTeamById(id);
      return Right(team);
    } on ServerException {
      return Left(ServerFailure());
    } on NetworkException {
      return Left(NetworkFailure());
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, List<TeamEntity>>> getLeaderboard({
    int limit = 50,
    LeaderboardSortBy sortBy = LeaderboardSortBy.totalScore,
  }) async {
    try {
      final teams = await remoteDataSource.getLeaderboard(
        limit: limit,
        sortBy: sortBy,
      );
      return Right(teams);
    } on ServerException {
      return Left(ServerFailure());
    } on NetworkException {
      return Left(NetworkFailure());
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> followTeam({
    required String teamId,
    required String userId,
  }) async {
    try {
      await remoteDataSource.followTeam(teamId: teamId, userId: userId);
      return const Right(null);
    } on ServerException {
      return Left(ServerFailure());
    } on NetworkException {
      return Left(NetworkFailure());
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> unfollowTeam({
    required String teamId,
    required String userId,
  }) async {
    try {
      await remoteDataSource.unfollowTeam(teamId: teamId, userId: userId);
      return const Right(null);
    } on ServerException {
      return Left(ServerFailure());
    } on NetworkException {
      return Left(NetworkFailure());
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, bool>> isFollowingTeam({
    required String teamId,
    required String userId,
  }) async {
    try {
      final isFollowing = await remoteDataSource.isFollowingTeam(
        teamId: teamId,
        userId: userId,
      );
      return Right(isFollowing);
    } on ServerException {
      return Left(ServerFailure());
    } on NetworkException {
      return Left(NetworkFailure());
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, List<String>>> getTeamFollowers(String teamId) async {
    try {
      final followers = await remoteDataSource.getTeamFollowers(teamId);
      return Right(followers);
    } on ServerException {
      return Left(ServerFailure());
    } on NetworkException {
      return Left(NetworkFailure());
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  // Real-time stream methods
  @override
  Stream<List<TeamEntity>> getTrendingTeamsStream() {
    return realtimeDataSource.getTrendingTeamsStream();
  }

  @override
  Stream<TeamEntity> getTeamByIdStream(String id) {
    return realtimeDataSource.getTeamByIdStream(id);
  }

  @override
  Stream<List<TeamEntity>> getLeaderboardStream({
    int limit = 50,
    LeaderboardSortBy sortBy = LeaderboardSortBy.totalScore,
  }) {
    return realtimeDataSource.getLeaderboardStream(
      limit: limit,
      sortBy: sortBy,
    );
  }

  @override
  Stream<List<String>> getTeamFollowersStream(String teamId) {
    return realtimeDataSource.getTeamFollowersStream(teamId);
  }

  @override
  Stream<bool> isFollowingTeamStream({
    required String teamId,
    required String userId,
  }) {
    return realtimeDataSource.isFollowingTeamStream(
      teamId: teamId,
      userId: userId,
    );
  }
}
