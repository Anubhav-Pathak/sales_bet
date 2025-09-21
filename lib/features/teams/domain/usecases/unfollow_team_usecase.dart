import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/teams_repository.dart';

class UnfollowTeamUseCase implements UseCase<void, UnfollowTeamParams> {
  final TeamsRepository repository;

  UnfollowTeamUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(UnfollowTeamParams params) async {
    return await repository.unfollowTeam(
      teamId: params.teamId,
      userId: params.userId,
    );
  }
}

class UnfollowTeamParams extends Equatable {
  final String teamId;
  final String userId;

  const UnfollowTeamParams({
    required this.teamId,
    required this.userId,
  });

  @override
  List<Object> get props => [teamId, userId];
}
