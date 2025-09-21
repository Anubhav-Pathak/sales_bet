import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/team_entity.dart';
import '../repositories/teams_repository.dart';

class GetLeaderboardUseCase implements UseCase<List<TeamEntity>, GetLeaderboardParams> {
  final TeamsRepository repository;

  GetLeaderboardUseCase(this.repository);

  @override
  Future<Either<Failure, List<TeamEntity>>> call(GetLeaderboardParams params) async {
    return await repository.getLeaderboard(
      limit: params.limit,
      sortBy: params.sortBy,
    );
  }
}

class GetLeaderboardParams {
  final int limit;
  final LeaderboardSortBy sortBy;

  const GetLeaderboardParams({
    this.limit = 50,
    this.sortBy = LeaderboardSortBy.totalScore,
  });
}
