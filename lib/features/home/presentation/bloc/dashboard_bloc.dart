import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/usecases/usecase.dart';
import '../../domain/entities/challenge_entity.dart';
import '../../domain/usecases/get_challenges_usecase.dart';
import '../../../teams/domain/entities/team_entity.dart';
import '../../../teams/domain/usecases/get_trending_teams_usecase.dart';

part 'dashboard_event.dart';
part 'dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  final GetChallengesUseCase getChallengesUseCase;
  final GetTrendingTeamsUseCase getTrendingTeamsUseCase;

  DashboardBloc({
    required this.getChallengesUseCase,
    required this.getTrendingTeamsUseCase,
  }) : super(DashboardInitial()) {
    on<LoadDashboard>(_onLoadDashboard);
    on<RefreshDashboard>(_onRefreshDashboard);
    on<LoadChallengesByType>(_onLoadChallengesByType);
  }

  void _onLoadDashboard(
    LoadDashboard event,
    Emitter<DashboardState> emit,
  ) async {
    emit(DashboardLoading());
    
    // Load ongoing challenges
    final challengesResult = await getChallengesUseCase(
      const GetChallengesParams(filter: ChallengeFilter.ongoing),
    );

    // Load trending teams
    final teamsResult = await getTrendingTeamsUseCase(NoParams());

    challengesResult.fold(
      (challengesFailure) {
        teamsResult.fold(
          (teamsFailure) => emit(DashboardError('Failed to load dashboard data')),
          (teams) => emit(DashboardError('Failed to load challenges')),
        );
      },
      (challenges) {
        teamsResult.fold(
          (teamsFailure) => emit(DashboardError('Failed to load trending teams')),
          (teams) => emit(DashboardLoaded(
            ongoingChallenges: challenges,
            trendingTeams: teams,
          )),
        );
      },
    );
  }

  void _onRefreshDashboard(
    RefreshDashboard event,
    Emitter<DashboardState> emit,
  ) async {
    if (state is DashboardLoaded) {
      emit(DashboardRefreshing(
        ongoingChallenges: (state as DashboardLoaded).ongoingChallenges,
        trendingTeams: (state as DashboardLoaded).trendingTeams,
      ));
    } else {
      emit(DashboardLoading());
    }

    // Load ongoing challenges
    final challengesResult = await getChallengesUseCase(
      const GetChallengesParams(filter: ChallengeFilter.ongoing),
    );

    // Load trending teams
    final teamsResult = await getTrendingTeamsUseCase(NoParams());

    challengesResult.fold(
      (challengesFailure) {
        teamsResult.fold(
          (teamsFailure) => emit(DashboardError('Failed to refresh dashboard data')),
          (teams) => emit(DashboardError('Failed to refresh challenges')),
        );
      },
      (challenges) {
        teamsResult.fold(
          (teamsFailure) => emit(DashboardError('Failed to refresh trending teams')),
          (teams) => emit(DashboardLoaded(
            ongoingChallenges: challenges,
            trendingTeams: teams,
          )),
        );
      },
    );
  }

  void _onLoadChallengesByType(
    LoadChallengesByType event,
    Emitter<DashboardState> emit,
  ) async {
    if (state is DashboardLoaded) {
      emit(DashboardLoadingChallenges(
        ongoingChallenges: (state as DashboardLoaded).ongoingChallenges,
        trendingTeams: (state as DashboardLoaded).trendingTeams,
      ));
    }

    final result = await getChallengesUseCase(
      GetChallengesParams(
        filter: ChallengeFilter.byType,
        type: event.type,
      ),
    );

    result.fold(
      (failure) {
        if (state is DashboardLoaded) {
          emit(DashboardLoaded(
            ongoingChallenges: (state as DashboardLoaded).ongoingChallenges,
            trendingTeams: (state as DashboardLoaded).trendingTeams,
          ));
        }
      },
      (challenges) {
        if (state is DashboardLoaded) {
          emit(DashboardLoaded(
            ongoingChallenges: challenges,
            trendingTeams: (state as DashboardLoaded).trendingTeams,
          ));
        }
      },
    );
  }
}
