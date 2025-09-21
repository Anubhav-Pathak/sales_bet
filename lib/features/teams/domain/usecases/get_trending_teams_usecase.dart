import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/team_entity.dart';
import '../repositories/teams_repository.dart';

class GetTrendingTeamsUseCase implements UseCase<List<TeamEntity>, NoParams> {
  final TeamsRepository repository;

  GetTrendingTeamsUseCase(this.repository);

  @override
  Future<Either<Failure, List<TeamEntity>>> call(NoParams params) async {
    return await repository.getTrendingTeams();
  }
}
