import 'package:dartz/dartz.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../../core/error/failures.dart';
import '../entities/stream_entity.dart';
import '../repositories/streams_repository.dart';

class GetStreamUseCase implements UseCase<StreamEntity, String> {
  final StreamsRepository repository;

  GetStreamUseCase(this.repository);

  @override
  Future<Either<Failure, StreamEntity>> call(String streamId) async {
    return await repository.getStream(streamId);
  }
}
