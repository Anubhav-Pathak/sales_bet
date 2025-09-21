import 'package:dartz/dartz.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../../core/error/failures.dart';
import '../entities/stream_entity.dart';
import '../repositories/streams_repository.dart';

class GetActiveStreamsUseCase implements UseCase<List<StreamEntity>, NoParams> {
  final StreamsRepository repository;

  GetActiveStreamsUseCase(this.repository);

  @override
  Future<Either<Failure, List<StreamEntity>>> call(NoParams params) async {
    return await repository.getActiveStreams();
  }
}
