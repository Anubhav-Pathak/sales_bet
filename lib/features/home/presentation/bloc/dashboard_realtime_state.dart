part of 'dashboard_realtime_bloc.dart';

abstract class DashboardRealtimeState extends Equatable {
  const DashboardRealtimeState();

  @override
  List<Object?> get props => [];
}

class DashboardRealtimeInitial extends DashboardRealtimeState {}

class DashboardRealtimeLoading extends DashboardRealtimeState {}

class DashboardRealtimeLoaded extends DashboardRealtimeState {
  final List<ChallengeEntity> ongoingChallenges;
  final List<TeamEntity> trendingTeams;
  final DateTime lastUpdated;

  const DashboardRealtimeLoaded({
    required this.ongoingChallenges,
    required this.trendingTeams,
    required this.lastUpdated,
  });

  @override
  List<Object> get props => [ongoingChallenges, trendingTeams, lastUpdated];
}

class DashboardRealtimeError extends DashboardRealtimeState {
  final String message;

  const DashboardRealtimeError(this.message);

  @override
  List<Object> get props => [message];
}

class DashboardRealtimeStopped extends DashboardRealtimeState {}
