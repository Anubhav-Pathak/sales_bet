part of 'teams_bloc.dart';

abstract class TeamsState extends Equatable {
  const TeamsState();

  @override
  List<Object?> get props => [];
}

class TeamsInitial extends TeamsState {}

class TeamsLoading extends TeamsState {}

class TeamFollowLoading extends TeamsState {
  final TeamEntity team;
  final bool isFollowing;

  const TeamFollowLoading({
    required this.team,
    required this.isFollowing,
  });

  @override
  List<Object> get props => [team, isFollowing];
}

class TeamDetailsLoaded extends TeamsState {
  final TeamEntity team;
  final bool isFollowing;

  const TeamDetailsLoaded({
    required this.team,
    this.isFollowing = false,
  });

  @override
  List<Object> get props => [team, isFollowing];
}

class LeaderboardLoading extends TeamsState {}

class LeaderboardLoaded extends TeamsState {
  final List<TeamEntity> teams;
  final LeaderboardSortBy sortBy;

  const LeaderboardLoaded({
    required this.teams,
    required this.sortBy,
  });

  @override
  List<Object> get props => [teams, sortBy];
}

class TeamsError extends TeamsState {
  final String message;

  const TeamsError(this.message);

  @override
  List<Object> get props => [message];
}
