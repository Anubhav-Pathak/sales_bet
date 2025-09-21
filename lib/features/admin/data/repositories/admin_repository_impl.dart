import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/repositories/admin_repository.dart';
import '../datasources/admin_remote_datasource.dart';

class AdminRepositoryImpl implements AdminRepository {
  final AdminRemoteDataSource remoteDataSource;

  AdminRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, void>> seedData() async {
    try {
      await remoteDataSource.seedData();
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, bool>> checkDataExists() async {
    try {
      final result = await remoteDataSource.checkDataExists();
      return Right(result);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> clearAllData() async {
    try {
      await remoteDataSource.clearAllData();
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure());
    }
  }
}
