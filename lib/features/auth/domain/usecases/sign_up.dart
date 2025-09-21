import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/user.dart';
import '../repositories/auth_repository.dart';

class RegisterUserUseCase implements UseCase<UserEntity, RegisterUserParams> {
  final AuthRepository repository;

  RegisterUserUseCase(this.repository);

  @override
  Future<Either<Failure, UserEntity>> call(RegisterUserParams params) async {
    return await repository.registerUser(
      email: params.email,
      password: params.password,
      displayName: params.displayName,
    );
  }
}

class RegisterUserParams extends Equatable {
  final String email;
  final String password;
  final String? displayName;

  const RegisterUserParams({
    required this.email,
    required this.password,
    this.displayName,
  });

  @override
  List<Object?> get props => [email, password, displayName];
}
