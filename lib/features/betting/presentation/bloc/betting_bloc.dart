import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/bet_entity.dart';
import '../../domain/usecases/place_bet_usecase.dart';
import '../../domain/usecases/resolve_bet_usecase.dart';
import '../../domain/usecases/get_user_bets_usecase.dart';
import '../../domain/repositories/bet_repository.dart';
import 'betting_event.dart';
import 'betting_state.dart';

class BettingBloc extends Bloc<BettingEvent, BettingState> {
  final PlaceBetUseCase placeBetUseCase;
  final ResolveBetUseCase resolveBetUseCase;
  final GetUserBetsUseCase getUserBetsUseCase;
  final BetRepository betRepository;

  BettingBloc({
    required this.placeBetUseCase,
    required this.resolveBetUseCase,
    required this.getUserBetsUseCase,
    required this.betRepository,
  }) : super(BettingInitial()) {
    on<LoadUserBets>(_onLoadUserBets);
    on<PlaceBet>(_onPlaceBet);
    on<ResolveBet>(_onResolveBet);
    on<CancelBet>(_onCancelBet);
    on<RefreshBets>(_onRefreshBets);
    on<SelectBetType>(_onSelectBetType);
    on<UpdateStakeAmount>(_onUpdateStakeAmount);
    on<ShowBetConfirmation>(_onShowBetConfirmation);
    on<HideBetConfirmation>(_onHideBetConfirmation);
    on<ConfirmBet>(_onConfirmBet);
  }

  Future<void> _onLoadUserBets(LoadUserBets event, Emitter<BettingState> emit) async {
    emit(BettingLoading());
    
    final result = await getUserBetsUseCase(event.userId);
    result.fold(
      (failure) => emit(BettingError('Failed to load bets: ${failure.toString()}')),
      (bets) => emit(BettingLoaded(bets: bets)),
    );
  }

  Future<void> _onPlaceBet(PlaceBet event, Emitter<BettingState> emit) async {
    emit(BettingLoading());
    
    final result = await placeBetUseCase(event.params);
    result.fold(
      (failure) => emit(BettingError('Failed to place bet: ${failure.toString()}')),
      (bet) => emit(BetPlaced(bet)),
    );
  }

  Future<void> _onResolveBet(ResolveBet event, Emitter<BettingState> emit) async {
    emit(BettingLoading());
    
    final result = await resolveBetUseCase(ResolveBetParams(
      betId: event.betId,
      resolution: event.resolution,
    ));
    
    result.fold(
      (failure) => emit(BettingError('Failed to resolve bet: ${failure.toString()}')),
      (bet) {
        final isWin = bet.status == BetStatus.won;
        final winAmount = bet.winAmount ?? 0.0;
        emit(BetResolved(bet, isWin, winAmount));
      },
    );
  }

  Future<void> _onCancelBet(CancelBet event, Emitter<BettingState> emit) async {
    emit(BettingLoading());
    
    final result = await betRepository.cancelBet(event.betId);
    result.fold(
      (failure) => emit(BettingError('Failed to cancel bet: ${failure.toString()}')),
      (_) => emit(BettingSuccess('Bet cancelled successfully')),
    );
  }

  Future<void> _onRefreshBets(RefreshBets event, Emitter<BettingState> emit) async {
    final result = await getUserBetsUseCase(event.userId);
    result.fold(
      (failure) => emit(BettingError('Failed to refresh bets: ${failure.toString()}')),
      (bets) => emit(BettingLoaded(bets: bets)),
    );
  }

  void _onSelectBetType(SelectBetType event, Emitter<BettingState> emit) {
    if (state is BettingLoaded) {
      final currentState = state as BettingLoaded;
      emit(currentState.copyWith(selectedBetType: event.betType));
    }
  }

  void _onUpdateStakeAmount(UpdateStakeAmount event, Emitter<BettingState> emit) {
    if (state is BettingLoaded) {
      final currentState = state as BettingLoaded;
      emit(currentState.copyWith(selectedStakeAmount: event.amount));
    }
  }

  void _onShowBetConfirmation(ShowBetConfirmation event, Emitter<BettingState> emit) {
    if (state is BettingLoaded) {
      final currentState = state as BettingLoaded;
      emit(currentState.copyWith(
        showConfirmation: true,
        pendingBet: event.params,
      ));
    }
  }

  void _onHideBetConfirmation(HideBetConfirmation event, Emitter<BettingState> emit) {
    if (state is BettingLoaded) {
      final currentState = state as BettingLoaded;
      emit(currentState.copyWith(
        showConfirmation: false,
        pendingBet: null,
      ));
    }
  }

  Future<void> _onConfirmBet(ConfirmBet event, Emitter<BettingState> emit) async {
    emit(BettingLoading());
    
    final result = await placeBetUseCase(event.params);
    result.fold(
      (failure) => emit(BettingError('Failed to place bet: ${failure.toString()}')),
      (bet) {
        emit(BetPlaced(bet));
        // Hide confirmation after successful bet
        add(HideBetConfirmation());
      },
    );
  }
}
