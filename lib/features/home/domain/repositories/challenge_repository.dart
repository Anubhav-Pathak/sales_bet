import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/challenge_entity.dart';

abstract class ChallengeRepository {
  // Traditional async methods
  Future<Either<Failure, List<ChallengeEntity>>> getOngoingChallenges();
  Future<Either<Failure, List<ChallengeEntity>>> getAllChallenges();
  Future<Either<Failure, ChallengeEntity>> getChallengeById(String id);
  Future<Either<Failure, List<ChallengeEntity>>> getChallengesByType(ChallengeType type);
  Future<Either<Failure, List<ChallengeEntity>>> getChallengesByStatus(ChallengeStatus status);
  
  // Real-time stream methods
  Stream<List<ChallengeEntity>> getOngoingChallengesStream();
  Stream<List<ChallengeEntity>> getAllChallengesStream();
  Stream<ChallengeEntity> getChallengeByIdStream(String id);
  Stream<List<ChallengeEntity>> getChallengesByTypeStream(ChallengeType type);
  Stream<List<ChallengeEntity>> getChallengesByStatusStream(ChallengeStatus status);
}
