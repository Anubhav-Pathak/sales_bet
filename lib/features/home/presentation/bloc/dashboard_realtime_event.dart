part of 'dashboard_realtime_bloc.dart';

abstract class DashboardRealtimeEvent extends Equatable {
  const DashboardRealtimeEvent();

  @override
  List<Object?> get props => [];
}

class StartRealtimeUpdates extends DashboardRealtimeEvent {
  const StartRealtimeUpdates();
}

class StopRealtimeUpdates extends DashboardRealtimeEvent {
  const StopRealtimeUpdates();
}

class RefreshRealtimeData extends DashboardRealtimeEvent {
  const RefreshRealtimeData();
}

class ChallengesUpdated extends DashboardRealtimeEvent {
  final List<ChallengeEntity> challenges;

  const ChallengesUpdated(this.challenges);

  @override
  List<Object> get props => [challenges];
}

class TeamsUpdated extends DashboardRealtimeEvent {
  final List<TeamEntity> teams;

  const TeamsUpdated(this.teams);

  @override
  List<Object> get props => [teams];
}

class RealtimeError extends DashboardRealtimeEvent {
  final String message;

  const RealtimeError(this.message);

  @override
  List<Object> get props => [message];
}
