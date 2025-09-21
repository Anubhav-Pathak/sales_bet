import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/team_entity.dart';
import '../repositories/teams_repository.dart';

class GetTrendingTeamsRealtimeUseCase implements UseCase<Stream<List<TeamEntity>>, NoParams> {
  final TeamsRepository repository;

  GetTrendingTeamsRealtimeUseCase(this.repository);

  @override
  Future<Either<Failure, Stream<List<TeamEntity>>>> call(NoParams params) async {
    try {
      final stream = repository.getTrendingTeamsStream();
      return Right(stream);
    } catch (e) {
      return Left(ServerFailure());
    }
  }
}

class GetLeaderboardRealtimeUseCase implements UseCase<Stream<List<TeamEntity>>, GetLeaderboardRealtimeParams> {
  final TeamsRepository repository;

  GetLeaderboardRealtimeUseCase(this.repository);

  @override
  Future<Either<Failure, Stream<List<TeamEntity>>>> call(GetLeaderboardRealtimeParams params) async {
    try {
      final stream = repository.getLeaderboardStream(
        limit: params.limit,
        sortBy: params.sortBy,
      );
      return Right(stream);
    } catch (e) {
      return Left(ServerFailure());
    }
  }
}

class GetLeaderboardRealtimeParams {
  final int limit;
  final LeaderboardSortBy sortBy;

  const GetLeaderboardRealtimeParams({
    this.limit = 50,
    this.sortBy = LeaderboardSortBy.totalScore,
  });
}
