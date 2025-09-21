import 'package:equatable/equatable.dart';

class TeamEntity extends Equatable {
  final String id;
  final String name;
  final String description;
  final String? imageUrl;
  final List<String> members;
  final double totalScore;
  final int challengesWon;
  final int challengesParticipated;
  final DateTime createdAt;
  final DateTime updatedAt;
  final Map<String, dynamic>? stats;

  const TeamEntity({
    required this.id,
    required this.name,
    required this.description,
    this.imageUrl,
    required this.members,
    required this.totalScore,
    required this.challengesWon,
    required this.challengesParticipated,
    required this.createdAt,
    required this.updatedAt,
    this.stats,
  });

  double get winRate {
    if (challengesParticipated == 0) return 0.0;
    return (challengesWon / challengesParticipated * 100);
  }

  @override
  List<Object?> get props => [
        id,
        name,
        description,
        imageUrl,
        members,
        totalScore,
        challengesWon,
        challengesParticipated,
        createdAt,
        updatedAt,
        stats,
      ];
}
