import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/admin_repository.dart';

class SeedDataUseCase implements UseCase<void, NoParams> {
  final AdminRepository repository;

  SeedDataUseCase({required this.repository});

  @override
  Future<Either<Failure, void>> call(NoParams params) async {
    return await repository.seedData();
  }
}

class CheckDataExistsUseCase implements UseCase<bool, NoParams> {
  final AdminRepository repository;

  CheckDataExistsUseCase({required this.repository});

  @override
  Future<Either<Failure, bool>> call(NoParams params) async {
    return await repository.checkDataExists();
  }
}

class ClearAllDataUseCase implements UseCase<void, NoParams> {
  final AdminRepository repository;

  ClearAllDataUseCase({required this.repository});

  @override
  Future<Either<Failure, void>> call(NoParams params) async {
    return await repository.clearAllData();
  }
}
