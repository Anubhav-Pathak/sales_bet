import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:next_era_sales_bet/features/teams/domain/repositories/teams_repository.dart';

import '../../domain/entities/team_entity.dart';
import '../../domain/usecases/get_team_details_usecase.dart';
import '../../domain/usecases/follow_team_usecase.dart';
import '../../domain/usecases/unfollow_team_usecase.dart';
import '../../domain/usecases/get_leaderboard_usecase.dart';
import '../../domain/usecases/check_follow_status_usecase.dart';

part 'teams_event.dart';
part 'teams_state.dart';

class TeamsBloc extends Bloc<TeamsEvent, TeamsState> {
  final GetTeamDetailsUseCase getTeamDetailsUseCase;
  final FollowTeamUseCase followTeamUseCase;
  final UnfollowTeamUseCase unfollowTeamUseCase;
  final GetLeaderboardUseCase getLeaderboardUseCase;
  final CheckFollowStatusUseCase checkFollowStatusUseCase;

  TeamsBloc({
    required this.getTeamDetailsUseCase,
    required this.followTeamUseCase,
    required this.unfollowTeamUseCase,
    required this.getLeaderboardUseCase,
    required this.checkFollowStatusUseCase,
  }) : super(TeamsInitial()) {
    on<LoadTeamDetails>(_onLoadTeamDetails);
    on<FollowTeam>(_onFollowTeam);
    on<UnfollowTeam>(_onUnfollowTeam);
    on<LoadLeaderboard>(_onLoadLeaderboard);
    on<CheckFollowStatus>(_onCheckFollowStatus);
  }

  void _onLoadTeamDetails(
    LoadTeamDetails event,
    Emitter<TeamsState> emit,
  ) async {
    emit(TeamsLoading());
    
    final result = await getTeamDetailsUseCase(
      GetTeamDetailsParams(teamId: event.teamId),
    );

    result.fold(
      (failure) => emit(TeamsError(failure.toString())),
      (team) => emit(TeamDetailsLoaded(team: team)),
    );
  }

  void _onFollowTeam(
    FollowTeam event,
    Emitter<TeamsState> emit,
  ) async {
    if (state is TeamDetailsLoaded) {
      emit(TeamFollowLoading(
        team: (state as TeamDetailsLoaded).team,
        isFollowing: (state as TeamDetailsLoaded).isFollowing,
      ));
    }

    final result = await followTeamUseCase(
      FollowTeamParams(
        teamId: event.teamId,
        userId: event.userId,
      ),
    );

    result.fold(
      (failure) {
        if (state is TeamFollowLoading) {
          emit(TeamDetailsLoaded(
            team: (state as TeamFollowLoading).team,
            isFollowing: (state as TeamFollowLoading).isFollowing,
          ));
        }
        emit(TeamsError(failure.toString()));
      },
      (_) {
        if (state is TeamFollowLoading) {
          emit(TeamDetailsLoaded(
            team: (state as TeamFollowLoading).team,
            isFollowing: true,
          ));
        }
      },
    );
  }

  void _onUnfollowTeam(
    UnfollowTeam event,
    Emitter<TeamsState> emit,
  ) async {
    if (state is TeamDetailsLoaded) {
      emit(TeamFollowLoading(
        team: (state as TeamDetailsLoaded).team,
        isFollowing: (state as TeamDetailsLoaded).isFollowing,
      ));
    }

    final result = await unfollowTeamUseCase(
      UnfollowTeamParams(
        teamId: event.teamId,
        userId: event.userId,
      ),
    );

    result.fold(
      (failure) {
        if (state is TeamFollowLoading) {
          emit(TeamDetailsLoaded(
            team: (state as TeamFollowLoading).team,
            isFollowing: (state as TeamFollowLoading).isFollowing,
          ));
        }
        emit(TeamsError(failure.toString()));
      },
      (_) {
        if (state is TeamFollowLoading) {
          emit(TeamDetailsLoaded(
            team: (state as TeamFollowLoading).team,
            isFollowing: false,
          ));
        }
      },
    );
  }

  void _onLoadLeaderboard(
    LoadLeaderboard event,
    Emitter<TeamsState> emit,
  ) async {
    emit(LeaderboardLoading());
    
    final result = await getLeaderboardUseCase(
      GetLeaderboardParams(
        limit: event.limit,
        sortBy: event.sortBy,
      ),
    );

    result.fold(
      (failure) => emit(TeamsError(failure.toString())),
      (teams) => emit(LeaderboardLoaded(
        teams: teams,
        sortBy: event.sortBy,
      )),
    );
  }

  void _onCheckFollowStatus(
    CheckFollowStatus event,
    Emitter<TeamsState> emit,
  ) async {
    if (state is TeamDetailsLoaded) {
      final result = await checkFollowStatusUseCase(
        CheckFollowStatusParams(
          teamId: event.teamId,
          userId: event.userId,
        ),
      );
      
      result.fold(
        (failure) => emit(TeamsError(failure.toString())),
        (isFollowing) => emit(TeamDetailsLoaded(
          team: (state as TeamDetailsLoaded).team,
          isFollowing: isFollowing,
        )),
      );
    }
  }
}
