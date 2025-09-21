import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/team_entity.dart';

class TeamModel extends TeamEntity {
  const TeamModel({
    required super.id,
    required super.name,
    required super.description,
    super.imageUrl,
    required super.members,
    required super.totalScore,
    required super.challengesWon,
    required super.challengesParticipated,
    required super.createdAt,
    required super.updatedAt,
    super.stats,
  });

  factory TeamModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return TeamModel(
      id: doc.id,
      name: data['name'] ?? '',
      description: data['description'] ?? '',
      imageUrl: data['imageUrl'],
      members: List<String>.from(data['members'] ?? []),
      totalScore: (data['totalScore'] ?? 0).toDouble(),
      challengesWon: data['challengesWon'] ?? 0,
      challengesParticipated: data['challengesParticipated'] ?? 0,
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      updatedAt: (data['updatedAt'] as Timestamp).toDate(),
      stats: data['stats'] != null 
          ? Map<String, dynamic>.from(data['stats'])
          : null,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'description': description,
      'imageUrl': imageUrl,
      'members': members,
      'totalScore': totalScore,
      'challengesWon': challengesWon,
      'challengesParticipated': challengesParticipated,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': Timestamp.fromDate(updatedAt),
      'stats': stats,
    };
  }
}
