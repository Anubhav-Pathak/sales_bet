import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../core/usecases/usecase.dart';
import '../../domain/entities/challenge_entity.dart';
import '../../domain/usecases/get_challenges_realtime_usecase.dart';
import '../../../teams/domain/entities/team_entity.dart';
import '../../../teams/domain/usecases/get_teams_realtime_usecase.dart';

part 'dashboard_realtime_event.dart';
part 'dashboard_realtime_state.dart';

class DashboardRealtimeBloc extends Bloc<DashboardRealtimeEvent, DashboardRealtimeState> {
  final GetChallengesRealtimeUseCase getChallengesRealtimeUseCase;
  final GetTrendingTeamsRealtimeUseCase getTrendingTeamsRealtimeUseCase;
  
  StreamSubscription? _challengesSubscription;
  StreamSubscription? _teamsSubscription;
  
  final BehaviorSubject<List<ChallengeEntity>> _challengesSubject = BehaviorSubject<List<ChallengeEntity>>.seeded([]);
  final BehaviorSubject<List<TeamEntity>> _teamsSubject = BehaviorSubject<List<TeamEntity>>.seeded([]);

  DashboardRealtimeBloc({
    required this.getChallengesRealtimeUseCase,
    required this.getTrendingTeamsRealtimeUseCase,
  }) : super(DashboardRealtimeInitial()) {
    on<StartRealtimeUpdates>(_onStartRealtimeUpdates);
    on<StopRealtimeUpdates>(_onStopRealtimeUpdates);
    on<RefreshRealtimeData>(_onRefreshRealtimeData);
    on<ChallengesUpdated>(_onChallengesUpdated);
    on<TeamsUpdated>(_onTeamsUpdated);
    on<RealtimeError>(_onRealtimeError);
  }

  Future<void> _onStartRealtimeUpdates(
    StartRealtimeUpdates event,
    Emitter<DashboardRealtimeState> emit,
  ) async {
    emit(DashboardRealtimeLoading());
    
    try {
      // Start challenges stream
      final challengesResult = await getChallengesRealtimeUseCase(
        const GetChallengesRealtimeParams(filter: ChallengeFilter.ongoing),
      );
      
      challengesResult.fold(
        (failure) {
          if (!emit.isDone) {
            emit(DashboardRealtimeError('Failed to load challenges'));
          }
        },
        (stream) {
          _challengesSubscription = stream.listen(
            (challenges) {
              if (!isClosed) {
                add(ChallengesUpdated(challenges));
              }
            },
            onError: (error) {
              if (!isClosed) {
                add(RealtimeError('Challenges stream error: $error'));
              }
            },
          );
        },
      );

      // Start teams stream
      final teamsResult = await getTrendingTeamsRealtimeUseCase(NoParams());
      
      teamsResult.fold(
        (failure) {
          if (!emit.isDone) {
            emit(DashboardRealtimeError('Failed to load teams'));
          }
        },
        (stream) {
          _teamsSubscription = stream.listen(
            (teams) {
              if (!isClosed) {
                add(TeamsUpdated(teams));
              }
            },
            onError: (error) {
              if (!isClosed) {
                add(RealtimeError('Teams stream error: $error'));
              }
            },
          );
        },
      );
    } catch (e) {
      if (!emit.isDone) {
        emit(DashboardRealtimeError('Failed to start real-time updates: $e'));
      }
    }
  }

  void _onStopRealtimeUpdates(
    StopRealtimeUpdates event,
    Emitter<DashboardRealtimeState> emit,
  ) {
    _challengesSubscription?.cancel();
    _teamsSubscription?.cancel();
    _challengesSubject.close();
    _teamsSubject.close();
    emit(DashboardRealtimeStopped());
  }

  void _onRefreshRealtimeData(
    RefreshRealtimeData event,
    Emitter<DashboardRealtimeState> emit,
  ) {
    // Restart streams
    add(StopRealtimeUpdates());
    add(StartRealtimeUpdates());
  }

  void _onChallengesUpdated(
    ChallengesUpdated event,
    Emitter<DashboardRealtimeState> emit,
  ) {
    if (!emit.isDone) {
      _challengesSubject.add(event.challenges);
      _emitCurrentState(emit);
    }
  }

  void _onTeamsUpdated(
    TeamsUpdated event,
    Emitter<DashboardRealtimeState> emit,
  ) {
    if (!emit.isDone) {
      _teamsSubject.add(event.teams);
      _emitCurrentState(emit);
    }
  }

  void _onRealtimeError(
    RealtimeError event,
    Emitter<DashboardRealtimeState> emit,
  ) {
    if (!emit.isDone) {
      emit(DashboardRealtimeError(event.message));
    }
  }

  void _emitCurrentState(Emitter<DashboardRealtimeState> emit) {
    if (emit.isDone) return;
    
    final challenges = _challengesSubject.value;
    final teams = _teamsSubject.value;
    
    if (challenges.isNotEmpty || teams.isNotEmpty) {
      emit(DashboardRealtimeLoaded(
        ongoingChallenges: challenges,
        trendingTeams: teams,
        lastUpdated: DateTime.now(),
      ));
    }
  }

  @override
  Future<void> close() {
    _challengesSubscription?.cancel();
    _teamsSubscription?.cancel();
    _challengesSubject.close();
    _teamsSubject.close();
    return super.close();
  }
}
