import 'package:flutter/material.dart';
import '../../domain/entities/challenge_entity.dart';

class ChallengeCard extends StatelessWidget {
  final ChallengeEntity challenge;
  final VoidCallback? onTap;

  const ChallengeCard({
    super.key,
    required this.challenge,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with status and type
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildStatusChip(),
                  _buildTypeChip(),
                ],
              ),
              const SizedBox(height: 12),

              // Title
              Text(
                challenge.title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 8),

              // Description
              Text(
                challenge.description,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 16),

              // Progress section
              _buildProgressSection(),
              const SizedBox(height: 16),

              // Footer with participants and time
              _buildFooter(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatusChip() {
    Color color;
    String text;
    IconData icon;

    switch (challenge.status) {
      case ChallengeStatus.ongoing:
        color = Colors.green;
        text = 'Ongoing';
        icon = Icons.play_circle_filled;
        break;
      case ChallengeStatus.upcoming:
        color = Colors.orange;
        text = 'Upcoming';
        icon = Icons.schedule;
        break;
      case ChallengeStatus.completed:
        color = Colors.blue;
        text = 'Completed';
        icon = Icons.check_circle;
        break;
      case ChallengeStatus.cancelled:
        color = Colors.red;
        text = 'Cancelled';
        icon = Icons.cancel;
        break;
    }

    return Chip(
      avatar: Icon(icon, size: 16, color: Colors.white),
      label: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
      backgroundColor: color,
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
    );
  }

  Widget _buildTypeChip() {
    String text;
    IconData icon;

    switch (challenge.type) {
      case ChallengeType.salesTarget:
        text = 'Sales';
        icon = Icons.trending_up;
        break;
      case ChallengeType.revenueGoal:
        text = 'Revenue';
        icon = Icons.attach_money;
        break;
      case ChallengeType.customerAcquisition:
        text = 'Customers';
        icon = Icons.people;
        break;
      case ChallengeType.teamCompetition:
        text = 'Team';
        icon = Icons.group;
        break;
      case ChallengeType.individualPerformance:
        text = 'Individual';
        icon = Icons.person;
        break;
    }

    return Chip(
      avatar: Icon(icon, size: 16, color: Colors.blue),
      label: Text(
        text,
        style: const TextStyle(
          color: Colors.blue,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
      backgroundColor: Colors.blue.withOpacity(0.1),
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
    );
  }

  Widget _buildProgressSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Progress bar
        LinearProgressIndicator(
          value: challenge.progressPercentage / 100,
          backgroundColor: Colors.grey[300],
          valueColor: AlwaysStoppedAnimation<Color>(
            challenge.status == ChallengeStatus.completed
                ? Colors.green
                : Colors.blue,
          ),
          borderRadius: BorderRadius.circular(10),
          minHeight: 8,
        ),
        const SizedBox(height: 8),

        // Progress text
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '${challenge.progressPercentage.toStringAsFixed(1)}% Complete',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: challenge.status == ChallengeStatus.completed
                    ? Colors.green
                    : Colors.blue,
              ),
            ),
            Text(
              '${challenge.currentValue.toStringAsFixed(0)} / ${challenge.targetValue.toStringAsFixed(0)} ${challenge.currency}',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildFooter() {
    return Row(
      children: [
        // Participants
        Icon(Icons.people, size: 16, color: Colors.grey[600]),
        const SizedBox(width: 4),
        Text(
          '${challenge.participants.length} participants',
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
          ),
        ),
        const Spacer(),

        // Time remaining or end date
        if (challenge.status == ChallengeStatus.ongoing) ...[
          Icon(Icons.timer, size: 16, color: Colors.grey[600]),
          const SizedBox(width: 4),
          Text(
            _formatDuration(challenge.timeRemaining),
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[600],
            ),
          ),
        ] else ...[
          Icon(Icons.calendar_today, size: 16, color: Colors.grey[600]),
          const SizedBox(width: 4),
          Text(
            _formatDate(challenge.endDate),
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[600],
            ),
          ),
        ],
      ],
    );
  }

  String _formatDuration(Duration duration) {
    if (duration.inDays > 0) {
      return '${duration.inDays}d ${duration.inHours % 24}h left';
    } else if (duration.inHours > 0) {
      return '${duration.inHours}h ${duration.inMinutes % 60}m left';
    } else {
      return '${duration.inMinutes}m left';
    }
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = date.difference(now);

    if (difference.inDays > 0) {
      return 'Ends in ${difference.inDays} days';
    } else if (difference.inDays == 0) {
      return 'Ends today';
    } else {
      return 'Ended ${(-difference.inDays)} days ago';
    }
  }
}
