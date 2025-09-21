import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/teams_repository.dart';

class FollowTeamUseCase implements UseCase<void, FollowTeamParams> {
  final TeamsRepository repository;

  FollowTeamUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(FollowTeamParams params) async {
    return await repository.followTeam(
      teamId: params.teamId,
      userId: params.userId,
    );
  }
}

class FollowTeamParams extends Equatable {
  final String teamId;
  final String userId;

  const FollowTeamParams({
    required this.teamId,
    required this.userId,
  });

  @override
  List<Object> get props => [teamId, userId];
}
