import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/error/exceptions.dart';
import '../../domain/entities/bet_entity.dart';
import '../../domain/repositories/bet_repository.dart';
import '../datasources/bet_remote_datasource.dart';

class BetRepositoryImpl implements BetRepository {
  final BetRemoteDataSource remoteDataSource;

  BetRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, BetEntity>> placeBet(PlaceBetParams params) async {
    try {
      final bet = await remoteDataSource.placeBet(params);
      return Right(bet);
    } on ServerException {
      return Left(ServerFailure());
    } on NetworkException {
      return Left(NetworkFailure());
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, List<BetEntity>>> getUserBets(String userId) async {
    try {
      final bets = await remoteDataSource.getUserBets(userId);
      return Right(bets);
    } on ServerException {
      return Left(ServerFailure());
    } on NetworkException {
      return Left(NetworkFailure());
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, List<BetEntity>>> getChallengeBets(String challengeId) async {
    try {
      final bets = await remoteDataSource.getChallengeBets(challengeId);
      return Right(bets);
    } on ServerException {
      return Left(ServerFailure());
    } on NetworkException {
      return Left(NetworkFailure());
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, BetEntity>> resolveBet(String betId, BetResolution resolution) async {
    try {
      final bet = await remoteDataSource.resolveBet(betId, resolution);
      return Right(bet);
    } on ServerException {
      return Left(ServerFailure());
    } on NetworkException {
      return Left(NetworkFailure());
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, List<BetEntity>>> getPendingBets() async {
    try {
      final bets = await remoteDataSource.getPendingBets();
      return Right(bets);
    } on ServerException {
      return Left(ServerFailure());
    } on NetworkException {
      return Left(NetworkFailure());
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, BetEntity>> getBetById(String betId) async {
    try {
      final bet = await remoteDataSource.getBetById(betId);
      return Right(bet);
    } on ServerException {
      return Left(ServerFailure());
    } on NetworkException {
      return Left(NetworkFailure());
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> cancelBet(String betId) async {
    try {
      await remoteDataSource.cancelBet(betId);
      return const Right(null);
    } on ServerException {
      return Left(ServerFailure());
    } on NetworkException {
      return Left(NetworkFailure());
    } catch (e) {
      return Left(ServerFailure());
    }
  }
}
