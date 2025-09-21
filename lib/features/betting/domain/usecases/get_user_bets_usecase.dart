import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/bet_entity.dart';
import '../repositories/bet_repository.dart';
import 'place_bet_usecase.dart';

class GetUserBetsUseCase implements UseCase<List<BetEntity>, String> {
  final BetRepository repository;

  GetUserBetsUseCase(this.repository);

  @override
  Future<Either<Failure, List<BetEntity>>> call(String userId) async {
    if (userId.isEmpty) {
      return Left(ValidationFailure('User ID cannot be empty'));
    }

    return await repository.getUserBets(userId);
  }
}
