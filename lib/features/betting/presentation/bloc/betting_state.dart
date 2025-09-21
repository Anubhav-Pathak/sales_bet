import '../../domain/entities/bet_entity.dart';
import '../../domain/repositories/bet_repository.dart';

abstract class BettingState {}

class BettingInitial extends BettingState {}

class BettingLoading extends BettingState {}

class BettingLoaded extends BettingState {
  final List<BetEntity> bets;
  final BetType? selectedBetType;
  final double? selectedStakeAmount;
  final bool showConfirmation;
  final PlaceBetParams? pendingBet;

  BettingLoaded({
    required this.bets,
    this.selectedBetType,
    this.selectedStakeAmount,
    this.showConfirmation = false,
    this.pendingBet,
  });

  BettingLoaded copyWith({
    List<BetEntity>? bets,
    BetType? selectedBetType,
    double? selectedStakeAmount,
    bool? showConfirmation,
    PlaceBetParams? pendingBet,
  }) {
    return BettingLoaded(
      bets: bets ?? this.bets,
      selectedBetType: selectedBetType ?? this.selectedBetType,
      selectedStakeAmount: selectedStakeAmount ?? this.selectedStakeAmount,
      showConfirmation: showConfirmation ?? this.showConfirmation,
      pendingBet: pendingBet ?? this.pendingBet,
    );
  }
}

class BettingError extends BettingState {
  final String message;

  BettingError(this.message);
}

class BetPlaced extends BettingState {
  final BetEntity bet;

  BetPlaced(this.bet);
}

class BetResolved extends BettingState {
  final BetEntity bet;
  final bool isWin;
  final double winAmount;

  BetResolved(this.bet, this.isWin, this.winAmount);
}

class BettingSuccess extends BettingState {
  final String message;

  BettingSuccess(this.message);
}
