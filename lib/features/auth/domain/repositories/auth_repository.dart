import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/user.dart';

abstract class AuthRepository {
  Future<Either<Failure, UserEntity>> loginUser({
    required String email,
    required String password,
  });

  Future<Either<Failure, UserEntity>> registerUser({
    required String email,
    required String password,
    String? displayName,
  });

  Future<Either<Failure, void>> logoutUser();

  Future<Either<Failure, UserEntity?>> getCurrentUser();

  Future<Either<Failure, void>> resetPassword(String email);

  Future<Either<Failure, void>> updateUserProfile({
    String? displayName,
    String? photoUrl,
    Map<String, dynamic>? preferences,
  });

  Future<Either<Failure, void>> deleteUser();
}
