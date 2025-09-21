import 'package:dartz/dartz.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../../core/error/failures.dart';
import '../entities/stream_entity.dart';
import '../repositories/streams_repository.dart';

class StartStreamUseCase implements UseCase<StreamEntity, StartStreamParams> {
  final StreamsRepository repository;

  StartStreamUseCase(this.repository);

  @override
  Future<Either<Failure, StreamEntity>> call(StartStreamParams params) async {
    return await repository.startStream(
      title: params.title,
      description: params.description,
      streamUrl: params.streamUrl,
      streamerId: params.streamerId,
      teamId: params.teamId,
      eventId: params.eventId,
    );
  }
}

class StartStreamParams {
  final String title;
  final String description;
  final String streamUrl;
  final String streamerId;
  final String? teamId;
  final String? eventId;

  StartStreamParams({
    required this.title,
    required this.description,
    required this.streamUrl,
    required this.streamerId,
    this.teamId,
    this.eventId,
  });
}
