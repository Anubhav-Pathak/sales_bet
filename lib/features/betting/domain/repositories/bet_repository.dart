import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/bet_entity.dart';

abstract class BetRepository {
  Future<Either<Failure, BetEntity>> placeBet(PlaceBetParams params);
  Future<Either<Failure, List<BetEntity>>> getUserBets(String userId);
  Future<Either<Failure, List<BetEntity>>> getChallengeBets(String challengeId);
  Future<Either<Failure, BetEntity>> resolveBet(String betId, BetResolution resolution);
  Future<Either<Failure, List<BetEntity>>> getPendingBets();
  Future<Either<Failure, BetEntity>> getBetById(String betId);
  Future<Either<Failure, void>> cancelBet(String betId);
}

class PlaceBetParams {
  final String userId;
  final String challengeId;
  final double stakeAmount;
  final BetType betType;
  final String? notes;
  final Map<String, dynamic>? metadata;

  const PlaceBetParams({
    required this.userId,
    required this.challengeId,
    required this.stakeAmount,
    required this.betType,
    this.notes,
    this.metadata,
  });
}

class BetResolution {
  final BetStatus status;
  final double? winAmount;
  final String? resolutionNotes;

  const BetResolution({
    required this.status,
    this.winAmount,
    this.resolutionNotes,
  });
}
