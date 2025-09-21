import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/bet_entity.dart';
import '../repositories/bet_repository.dart';

class PlaceBetUseCase implements UseCase<BetEntity, PlaceBetParams> {
  final BetRepository repository;

  PlaceBetUseCase(this.repository);

  @override
  Future<Either<Failure, BetEntity>> call(PlaceBetParams params) async {
    // Validate stake amount
    if (params.stakeAmount <= 0) {
      return Left(ValidationFailure('Stake amount must be greater than 0'));
    }

    // Validate minimum stake (e.g., 10 credits)
    if (params.stakeAmount < 10) {
      return Left(ValidationFailure('Minimum stake is 10 credits'));
    }

    // Validate maximum stake (e.g., 1000 credits)
    if (params.stakeAmount > 1000) {
      return Left(ValidationFailure('Maximum stake is 1000 credits'));
    }

    return await repository.placeBet(params);
  }
}

class ValidationFailure extends Failure {
  final String message;
  
  const ValidationFailure(this.message);
  
  @override
  List<Object> get props => [message];
}
