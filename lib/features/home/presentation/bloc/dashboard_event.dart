part of 'dashboard_bloc.dart';

abstract class DashboardEvent extends Equatable {
  const DashboardEvent();

  @override
  List<Object> get props => [];
}

class LoadDashboard extends DashboardEvent {}

class RefreshDashboard extends DashboardEvent {}

class LoadChallengesByType extends DashboardEvent {
  final ChallengeType type;

  const LoadChallengesByType(this.type);

  @override
  List<Object> get props => [type];
}
