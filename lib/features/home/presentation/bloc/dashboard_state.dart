part of 'dashboard_bloc.dart';

abstract class DashboardState extends Equatable {
  const DashboardState();

  @override
  List<Object?> get props => [];
}

class DashboardInitial extends DashboardState {}

class DashboardLoading extends DashboardState {}

class DashboardRefreshing extends DashboardState {
  final List<ChallengeEntity> ongoingChallenges;
  final List<TeamEntity> trendingTeams;

  const DashboardRefreshing({
    required this.ongoingChallenges,
    required this.trendingTeams,
  });

  @override
  List<Object> get props => [ongoingChallenges, trendingTeams];
}

class DashboardLoadingChallenges extends DashboardState {
  final List<ChallengeEntity> ongoingChallenges;
  final List<TeamEntity> trendingTeams;

  const DashboardLoadingChallenges({
    required this.ongoingChallenges,
    required this.trendingTeams,
  });

  @override
  List<Object> get props => [ongoingChallenges, trendingTeams];
}

class DashboardLoaded extends DashboardState {
  final List<ChallengeEntity> ongoingChallenges;
  final List<TeamEntity> trendingTeams;

  const DashboardLoaded({
    required this.ongoingChallenges,
    required this.trendingTeams,
  });

  @override
  List<Object> get props => [ongoingChallenges, trendingTeams];
}

class DashboardError extends DashboardState {
  final String message;

  const DashboardError(this.message);

  @override
  List<Object> get props => [message];
}
