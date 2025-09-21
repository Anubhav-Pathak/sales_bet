import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/bet_entity.dart';

class BetModel extends BetEntity {
  const BetModel({
    required super.id,
    required super.userId,
    required super.challengeId,
    required super.stakeAmount,
    required super.betType,
    required super.status,
    required super.placedAt,
    super.resolvedAt,
    super.winAmount,
    super.notes,
    super.metadata,
  });

  factory BetModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return BetModel(
      id: doc.id,
      userId: data['userId'] ?? '',
      challengeId: data['challengeId'] ?? '',
      stakeAmount: (data['stakeAmount'] ?? 0).toDouble(),
      betType: BetType.values.firstWhere(
        (e) => e.name == data['betType'],
        orElse: () => BetType.win,
      ),
      status: BetStatus.values.firstWhere(
        (e) => e.name == data['status'],
        orElse: () => BetStatus.pending,
      ),
      placedAt: (data['placedAt'] as Timestamp).toDate(),
      resolvedAt: data['resolvedAt'] != null 
          ? (data['resolvedAt'] as Timestamp).toDate()
          : null,
      winAmount: data['winAmount']?.toDouble(),
      notes: data['notes'],
      metadata: data['metadata'] != null 
          ? Map<String, dynamic>.from(data['metadata'])
          : null,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'userId': userId,
      'challengeId': challengeId,
      'stakeAmount': stakeAmount,
      'betType': betType.name,
      'status': status.name,
      'placedAt': Timestamp.fromDate(placedAt),
      'resolvedAt': resolvedAt != null ? Timestamp.fromDate(resolvedAt!) : null,
      'winAmount': winAmount,
      'notes': notes,
      'metadata': metadata,
    };
  }

  factory BetModel.fromEntity(BetEntity entity) {
    return BetModel(
      id: entity.id,
      userId: entity.userId,
      challengeId: entity.challengeId,
      stakeAmount: entity.stakeAmount,
      betType: entity.betType,
      status: entity.status,
      placedAt: entity.placedAt,
      resolvedAt: entity.resolvedAt,
      winAmount: entity.winAmount,
      notes: entity.notes,
      metadata: entity.metadata,
    );
  }
}
