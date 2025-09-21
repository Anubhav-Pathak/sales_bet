import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/error/exceptions.dart';
import '../../domain/entities/challenge_entity.dart';
import '../../domain/repositories/challenge_repository.dart';
import '../datasources/challenge_remote_datasource.dart';
import '../datasources/challenge_realtime_datasource.dart';

class ChallengeRepositoryImpl implements ChallengeRepository {
  final ChallengeRemoteDataSource remoteDataSource;
  final ChallengeRealtimeDataSource realtimeDataSource;

  ChallengeRepositoryImpl({
    required this.remoteDataSource,
    required this.realtimeDataSource,
  });

  @override
  Future<Either<Failure, List<ChallengeEntity>>> getOngoingChallenges() async {
    try {
      final challenges = await remoteDataSource.getOngoingChallenges();
      return Right(challenges);
    } on ServerException {
      return Left(ServerFailure());
    } on NetworkException {
      return Left(NetworkFailure());
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, List<ChallengeEntity>>> getAllChallenges() async {
    try {
      final challenges = await remoteDataSource.getAllChallenges();
      return Right(challenges);
    } on ServerException {
      return Left(ServerFailure());
    } on NetworkException {
      return Left(NetworkFailure());
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, ChallengeEntity>> getChallengeById(String id) async {
    try {
      final challenge = await remoteDataSource.getChallengeById(id);
      return Right(challenge);
    } on ServerException {
      return Left(ServerFailure());
    } on NetworkException {
      return Left(NetworkFailure());
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, List<ChallengeEntity>>> getChallengesByType(ChallengeType type) async {
    try {
      final challenges = await remoteDataSource.getChallengesByType(type);
      return Right(challenges);
    } on ServerException {
      return Left(ServerFailure());
    } on NetworkException {
      return Left(NetworkFailure());
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, List<ChallengeEntity>>> getChallengesByStatus(ChallengeStatus status) async {
    try {
      final challenges = await remoteDataSource.getChallengesByStatus(status);
      return Right(challenges);
    } on ServerException {
      return Left(ServerFailure());
    } on NetworkException {
      return Left(NetworkFailure());
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  // Real-time stream methods
  @override
  Stream<List<ChallengeEntity>> getOngoingChallengesStream() {
    return realtimeDataSource.getOngoingChallengesStream();
  }

  @override
  Stream<List<ChallengeEntity>> getAllChallengesStream() {
    return realtimeDataSource.getAllChallengesStream();
  }

  @override
  Stream<ChallengeEntity> getChallengeByIdStream(String id) {
    return realtimeDataSource.getChallengeByIdStream(id);
  }

  @override
  Stream<List<ChallengeEntity>> getChallengesByTypeStream(ChallengeType type) {
    return realtimeDataSource.getChallengesByTypeStream(type);
  }

  @override
  Stream<List<ChallengeEntity>> getChallengesByStatusStream(ChallengeStatus status) {
    return realtimeDataSource.getChallengesByStatusStream(status);
  }
}
