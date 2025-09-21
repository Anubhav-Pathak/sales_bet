import 'package:equatable/equatable.dart';

enum ChallengeStatus {
  upcoming,
  ongoing,
  completed,
  cancelled,
}

enum ChallengeType {
  salesTarget,
  revenueGoal,
  customerAcquisition,
  teamCompetition,
  individualPerformance,
}

class ChallengeEntity extends Equatable {
  final String id;
  final String title;
  final String description;
  final ChallengeType type;
  final ChallengeStatus status;
  final DateTime startDate;
  final DateTime endDate;
  final double targetValue;
  final double currentValue;
  final String currency;
  final List<String> participants;
  final String createdBy;
  final DateTime createdAt;
  final DateTime updatedAt;
  final Map<String, dynamic>? metadata;
  final String? imageUrl;
  final List<String> tags;

  const ChallengeEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    required this.status,
    required this.startDate,
    required this.endDate,
    required this.targetValue,
    required this.currentValue,
    required this.currency,
    required this.participants,
    required this.createdBy,
    required this.createdAt,
    required this.updatedAt,
    this.metadata,
    this.imageUrl,
    required this.tags,
  });

  double get progressPercentage {
    if (targetValue == 0) return 0.0;
    return (currentValue / targetValue * 100).clamp(0.0, 100.0);
  }

  bool get isActive {
    final now = DateTime.now();
    return status == ChallengeStatus.ongoing &&
        now.isAfter(startDate) &&
        now.isBefore(endDate);
  }

  Duration get timeRemaining {
    final now = DateTime.now();
    if (now.isAfter(endDate)) return Duration.zero;
    return endDate.difference(now);
  }

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        type,
        status,
        startDate,
        endDate,
        targetValue,
        currentValue,
        currency,
        participants,
        createdBy,
        createdAt,
        updatedAt,
        metadata,
        imageUrl,
        tags,
      ];
}
