part of 'teams_bloc.dart';

abstract class TeamsEvent extends Equatable {
  const TeamsEvent();

  @override
  List<Object> get props => [];
}

class LoadTeamDetails extends TeamsEvent {
  final String teamId;

  const LoadTeamDetails(this.teamId);

  @override
  List<Object> get props => [teamId];
}

class FollowTeam extends TeamsEvent {
  final String teamId;
  final String userId;

  const FollowTeam({
    required this.teamId,
    required this.userId,
  });

  @override
  List<Object> get props => [teamId, userId];
}

class UnfollowTeam extends TeamsEvent {
  final String teamId;
  final String userId;

  const UnfollowTeam({
    required this.teamId,
    required this.userId,
  });

  @override
  List<Object> get props => [teamId, userId];
}

class LoadLeaderboard extends TeamsEvent {
  final int limit;
  final LeaderboardSortBy sortBy;

  const LoadLeaderboard({
    this.limit = 50,
    this.sortBy = LeaderboardSortBy.totalScore,
  });

  @override
  List<Object> get props => [limit, sortBy];
}

class CheckFollowStatus extends TeamsEvent {
  final String teamId;
  final String userId;

  const CheckFollowStatus({
    required this.teamId,
    required this.userId,
  });

  @override
  List<Object> get props => [teamId, userId];
}
