import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/bet_entity.dart';
import '../repositories/bet_repository.dart';
import 'place_bet_usecase.dart';

class ResolveBetUseCase implements UseCase<BetEntity, ResolveBetParams> {
  final BetRepository repository;

  ResolveBetUseCase(this.repository);

  @override
  Future<Either<Failure, BetEntity>> call(ResolveBetParams params) async {
    // Validate resolution
    if (params.resolution.status == BetStatus.won && params.resolution.winAmount == null) {
      return Left(ValidationFailure('Win amount is required for winning bets'));
    }

    if (params.resolution.status == BetStatus.won && params.resolution.winAmount! <= 0) {
      return Left(ValidationFailure('Win amount must be greater than 0'));
    }

    return await repository.resolveBet(params.betId, params.resolution);
  }
}

class ResolveBetParams {
  final String betId;
  final BetResolution resolution;

  const ResolveBetParams({
    required this.betId,
    required this.resolution,
  });
}
