import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/challenge_entity.dart';
import '../repositories/challenge_repository.dart';

class GetChallengesRealtimeUseCase implements UseCase<Stream<List<ChallengeEntity>>, GetChallengesRealtimeParams> {
  final ChallengeRepository repository;

  GetChallengesRealtimeUseCase(this.repository);

  @override
  Future<Either<Failure, Stream<List<ChallengeEntity>>>> call(GetChallengesRealtimeParams params) async {
    try {
      Stream<List<ChallengeEntity>> stream;
      
      switch (params.filter) {
        case ChallengeFilter.ongoing:
          stream = repository.getOngoingChallengesStream();
          break;
        case ChallengeFilter.all:
          stream = repository.getAllChallengesStream();
          break;
        case ChallengeFilter.byType:
          stream = repository.getChallengesByTypeStream(params.type!);
          break;
        case ChallengeFilter.byStatus:
          stream = repository.getChallengesByStatusStream(params.status!);
          break;
      }

      return Right(stream);
    } catch (e) {
      return Left(ServerFailure());
    }
  }
}

class GetChallengesRealtimeParams {
  final ChallengeFilter filter;
  final ChallengeType? type;
  final ChallengeStatus? status;

  const GetChallengesRealtimeParams({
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
