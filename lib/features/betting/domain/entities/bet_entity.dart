
class BetEntity {
  final String id;
  final String userId;
  final String challengeId;
  final double stakeAmount;
  final BetType betType;
  final BetStatus status;
  final DateTime placedAt;
  final DateTime? resolvedAt;
  final double? winAmount;
  final String? notes;
  final Map<String, dynamic>? metadata;

  const BetEntity({
    required this.id,
    required this.userId,
    required this.challengeId,
    required this.stakeAmount,
    required this.betType,
    required this.status,
    required this.placedAt,
    this.resolvedAt,
    this.winAmount,
    this.notes,
    this.metadata,
  });

  BetEntity copyWith({
    String? id,
    String? userId,
    String? challengeId,
    double? stakeAmount,
    BetType? betType,
    BetStatus? status,
    DateTime? placedAt,
    DateTime? resolvedAt,
    double? winAmount,
    String? notes,
    Map<String, dynamic>? metadata,
  }) {
    return BetEntity(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      challengeId: challengeId ?? this.challengeId,
      stakeAmount: stakeAmount ?? this.stakeAmount,
      betType: betType ?? this.betType,
      status: status ?? this.status,
      placedAt: placedAt ?? this.placedAt,
      resolvedAt: resolvedAt ?? this.resolvedAt,
      winAmount: winAmount ?? this.winAmount,
      notes: notes ?? this.notes,
      metadata: metadata ?? this.metadata,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is BetEntity &&
        other.id == id &&
        other.userId == userId &&
        other.challengeId == challengeId &&
        other.stakeAmount == stakeAmount &&
        other.betType == betType &&
        other.status == status &&
        other.placedAt == placedAt &&
        other.resolvedAt == resolvedAt &&
        other.winAmount == winAmount &&
        other.notes == notes;
  }

  @override
  int get hashCode {
    return Object.hash(
      id,
      userId,
      challengeId,
      stakeAmount,
      betType,
      status,
      placedAt,
      resolvedAt,
      winAmount,
      notes,
    );
  }
}

enum BetType {
  win,
  lose,
  draw,
  overTarget,
  underTarget,
  custom,
}

enum BetStatus {
  pending,
  won,
  lost,
  cancelled,
}

extension BetTypeExtension on BetType {
  String get displayName {
    switch (this) {
      case BetType.win:
        return 'Win';
      case BetType.lose:
        return 'Lose';
      case BetType.draw:
        return 'Draw';
      case BetType.overTarget:
        return 'Over Target';
      case BetType.underTarget:
        return 'Under Target';
      case BetType.custom:
        return 'Custom';
    }
  }

  String get description {
    switch (this) {
      case BetType.win:
        return 'Bet that the challenge will be won';
      case BetType.lose:
        return 'Bet that the challenge will be lost';
      case BetType.draw:
        return 'Bet that the challenge will end in a draw';
      case BetType.overTarget:
        return 'Bet that the result will exceed the target';
      case BetType.underTarget:
        return 'Bet that the result will be below the target';
      case BetType.custom:
        return 'Custom betting condition';
    }
  }
}

extension BetStatusExtension on BetStatus {
  String get displayName {
    switch (this) {
      case BetStatus.pending:
        return 'Pending';
      case BetStatus.won:
        return 'Won';
      case BetStatus.lost:
        return 'Lost';
      case BetStatus.cancelled:
        return 'Cancelled';
    }
  }

  bool get isResolved => this == BetStatus.won || this == BetStatus.lost;
  bool get isWon => this == BetStatus.won;
  bool get isLost => this == BetStatus.lost;
}
