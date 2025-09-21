import '../../domain/entities/bet_entity.dart';
import '../../domain/repositories/bet_repository.dart';

abstract class BettingEvent {}

class LoadUserBets extends BettingEvent {
  final String userId;

  LoadUserBets(this.userId);
}

class PlaceBet extends BettingEvent {
  final PlaceBetParams params;

  PlaceBet(this.params);
}

class ResolveBet extends BettingEvent {
  final String betId;
  final BetResolution resolution;

  ResolveBet(this.betId, this.resolution);
}

class CancelBet extends BettingEvent {
  final String betId;

  CancelBet(this.betId);
}

class RefreshBets extends BettingEvent {
  final String userId;

  RefreshBets(this.userId);
}

class SelectBetType extends BettingEvent {
  final BetType betType;

  SelectBetType(this.betType);
}

class UpdateStakeAmount extends BettingEvent {
  final double amount;

  UpdateStakeAmount(this.amount);
}

class ShowBetConfirmation extends BettingEvent {
  final PlaceBetParams params;

  ShowBetConfirmation(this.params);
}

class HideBetConfirmation extends BettingEvent {}

class ConfirmBet extends BettingEvent {
  final PlaceBetParams params;

  ConfirmBet(this.params);
}
