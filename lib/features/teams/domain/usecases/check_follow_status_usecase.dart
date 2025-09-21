import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/teams_repository.dart';

class CheckFollowStatusUseCase implements UseCase<bool, CheckFollowStatusParams> {
  final TeamsRepository repository;

  CheckFollowStatusUseCase(this.repository);

  @override
  Future<Either<Failure, bool>> call(CheckFollowStatusParams params) async {
    return await repository.isFollowingTeam(
      teamId: params.teamId,
      userId: params.userId,
    );
  }
}

class CheckFollowStatusParams extends Equatable {
  final String teamId;
  final String userId;

  const CheckFollowStatusParams({
    required this.teamId,
    required this.userId,
  });

  @override
  List<Object> get props => [teamId, userId];
}
