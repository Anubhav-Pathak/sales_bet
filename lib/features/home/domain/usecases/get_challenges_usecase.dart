import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/challenge_entity.dart';
import '../repositories/challenge_repository.dart';

class GetChallengesUseCase implements UseCase<List<ChallengeEntity>, GetChallengesParams> {
  final ChallengeRepository repository;

  GetChallengesUseCase(this.repository);

  @override
  Future<Either<Failure, List<ChallengeEntity>>> call(GetChallengesParams params) async {
    switch (params.filter) {
      case ChallengeFilter.ongoing:
        return await repository.getOngoingChallenges();
      case ChallengeFilter.all:
        return await repository.getAllChallenges();
      case ChallengeFilter.byType:
        return await repository.getChallengesByType(params.type!);
      case ChallengeFilter.byStatus:
        return await repository.getChallengesByStatus(params.status!);
    }
  }
}

class GetChallengesParams {
  final ChallengeFilter filter;
  final ChallengeType? type;
  final ChallengeStatus? status;

  const GetChallengesParams({
    required this.filter,
    this.type,
    this.status,
  });
}

enum ChallengeFilter {
  ongoing,
  all,
  byType,
  byStatus,
}
