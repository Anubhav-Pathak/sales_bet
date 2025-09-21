import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';

abstract class AdminRepository {
  Future<Either<Failure, void>> seedData();
  Future<Either<Failure, bool>> checkDataExists();
  Future<Either<Failure, void>> clearAllData();
}
