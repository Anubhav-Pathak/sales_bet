import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/team_entity.dart';
import '../repositories/teams_repository.dart';

class GetTeamDetailsUseCase implements UseCase<TeamEntity, GetTeamDetailsParams> {
  final TeamsRepository repository;

  GetTeamDetailsUseCase(this.repository);

  @override
  Future<Either<Failure, TeamEntity>> call(GetTeamDetailsParams params) async {
    return await repository.getTeamById(params.teamId);
  }
}

class GetTeamDetailsParams {
  final String teamId;

  const GetTeamDetailsParams({required this.teamId});
}
