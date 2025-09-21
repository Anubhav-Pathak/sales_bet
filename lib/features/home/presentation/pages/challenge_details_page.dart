import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/challenge_entity.dart';
import '../../../streaming/presentation/bloc/streams_bloc.dart';
import '../../../streaming/presentation/bloc/streams_event.dart';
import '../../../streaming/presentation/bloc/streams_state.dart';
import '../../../streaming/domain/entities/stream_entity.dart';
import '../../../../core/navigation/app_router.dart';
import '../../../../shared/common/presentation/widgets/robust_image.dart';

class ChallengeDetailsPage extends StatefulWidget {
  final ChallengeEntity challenge;

  const ChallengeDetailsPage({
    super.key,
    required this.challenge,
  });

  @override
  State<ChallengeDetailsPage> createState() => _ChallengeDetailsPageState();
}

class _ChallengeDetailsPageState extends State<ChallengeDetailsPage> {
  @override
  void initState() {
    super.initState();
    // Load active streams for this challenge
    context.read<StreamsBloc>().add(LoadActiveStreams());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.challenge.title),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Challenge header card
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildStatusChip(),
                        _buildTypeChip(),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      widget.challenge.description,
                      style: const TextStyle(
                        fontSize: 16,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Progress section
            _buildProgressSection(),
            const SizedBox(height: 20),

            // Live streams section
            _buildLiveStreamsSection(),
            const SizedBox(height: 20),

            // Challenge details
            _buildDetailsSection(),
            const SizedBox(height: 20),

            // Participants section
            _buildParticipantsSection(),
            const SizedBox(height: 20),

            // Action buttons
            _buildActionButtons(context),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusChip() {
    Color color;
    String text;
    IconData icon;

    switch (widget.challenge.status) {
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
          fontSize: 14,
          fontWeight: FontWeight.bold,
        ),
      ),
      backgroundColor: color,
    );
  }

  Widget _buildTypeChip() {
    String text;
    IconData icon;

    switch (widget.challenge.type) {
      case ChallengeType.salesTarget:
        text = 'Sales Target';
        icon = Icons.trending_up;
        break;
      case ChallengeType.revenueGoal:
        text = 'Revenue Goal';
        icon = Icons.attach_money;
        break;
      case ChallengeType.customerAcquisition:
        text = 'Customer Acquisition';
        icon = Icons.people;
        break;
      case ChallengeType.teamCompetition:
        text = 'Team Competition';
        icon = Icons.group;
        break;
      case ChallengeType.individualPerformance:
        text = 'Individual Performance';
        icon = Icons.person;
        break;
    }

    return Chip(
      avatar: Icon(icon, size: 16, color: Colors.blue),
      label: Text(
        text,
        style: const TextStyle(
          color: Colors.blue,
          fontSize: 14,
          fontWeight: FontWeight.bold,
        ),
      ),
      backgroundColor: Colors.blue.withOpacity(0.1),
    );
  }

  Widget _buildProgressSection() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Progress',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            
            // Progress bar
            LinearProgressIndicator(
              value: widget.challenge.progressPercentage / 100,
              backgroundColor: Colors.grey[300],
              valueColor: AlwaysStoppedAnimation<Color>(
                widget.challenge.status == ChallengeStatus.completed
                    ? Colors.green
                    : Colors.blue,
              ),
              borderRadius: BorderRadius.circular(10),
              minHeight: 12,
            ),
            const SizedBox(height: 12),

            // Progress details
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${widget.challenge.progressPercentage.toStringAsFixed(1)}% Complete',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: widget.challenge.status == ChallengeStatus.completed
                        ? Colors.green
                        : Colors.blue,
                  ),
                ),
                Text(
                  '${widget.challenge.currentValue.toStringAsFixed(0)} / ${widget.challenge.targetValue.toStringAsFixed(0)} ${widget.challenge.currency}',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailsSection() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Challenge Details',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            
            _buildDetailRow(
              icon: Icons.calendar_today,
              label: 'Start Date',
              value: _formatDate(widget.challenge.startDate),
            ),
            _buildDetailRow(
              icon: Icons.calendar_today,
              label: 'End Date',
              value: _formatDate(widget.challenge.endDate),
            ),
            _buildDetailRow(
              icon: Icons.person,
              label: 'Created By',
              value: widget.challenge.createdBy,
            ),
            if (widget.challenge.tags.isNotEmpty) ...[
              const SizedBox(height: 12),
              const Text(
                'Tags',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: widget.challenge.tags.map((tag) {
                  return Chip(
                    label: Text(tag),
                    backgroundColor: Colors.blue.withOpacity(0.1),
                    labelStyle: const TextStyle(
                      color: Colors.blue,
                      fontSize: 12,
                    ),
                  );
                }).toList(),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.grey[600]),
          const SizedBox(width: 12),
          Text(
            '$label:',
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[800],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildParticipantsSection() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Participants',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '${widget.challenge.participants.length} members',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            
            if (widget.challenge.participants.isEmpty)
              const Center(
                child: Text(
                  'No participants yet',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 16,
                  ),
                ),
              )
            else
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: widget.challenge.participants.map((participant) {
                  return Chip(
                    label: Text(participant),
                    avatar: CircleAvatar(
                      radius: 12,
                      backgroundColor: Colors.blue.withOpacity(0.1),
                      child: Text(
                        participant.isNotEmpty ? participant[0].toUpperCase() : '?',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Column(
      children: [
        if (widget.challenge.status == ChallengeStatus.ongoing) ...[
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {
                // TODO: Implement join challenge logic
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Join Challenge feature coming soon!'),
                  ),
                );
              },
              icon: const Icon(Icons.add_task),
              label: const Text('Join Challenge'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 15),
                textStyle: const TextStyle(fontSize: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
        ],
        
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: () {
              // TODO: Implement share challenge logic
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Share Challenge feature coming soon!'),
                ),
              );
            },
            icon: const Icon(Icons.share),
            label: const Text('Share Challenge'),
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.blue,
              padding: const EdgeInsets.symmetric(vertical: 15),
              textStyle: const TextStyle(fontSize: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        ),
      ],
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  Widget _buildLiveStreamsSection() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Live Streams',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            BlocBuilder<StreamsBloc, StreamsState>(
              builder: (context, state) {
                if (state is StreamsLoading) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                } else if (state is StreamsLoaded) {
                  // Filter streams for this challenge
                  final challengeStreams = state.streams
                      .where((stream) => stream.eventId == widget.challenge.id)
                      .toList();

                  if (challengeStreams.isEmpty) {
                    return Column(
                      children: [
                        const Icon(
                          Icons.videocam_off,
                          size: 48,
                          color: Colors.grey,
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'No live streams',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Check back later for challenge streams',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    );
                  }

                  return Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '${challengeStreams.length} live stream${challengeStreams.length > 1 ? 's' : ''}',
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 14,
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              // TODO: Navigate to all streams page
                            },
                            child: const Text('View All'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      ...challengeStreams.take(2).map((stream) {
                        return _buildStreamCard(stream);
                      }).toList(),
                    ],
                  );
                } else if (state is StreamsError) {
                  return Column(
                    children: [
                      const Icon(
                        Icons.error_outline,
                        size: 48,
                        color: Colors.red,
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Failed to load streams',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.red,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        state.message,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: () {
                          context.read<StreamsBloc>().add(LoadActiveStreams());
                        },
                        child: const Text('Retry'),
                      ),
                    ],
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStreamCard(StreamEntity stream) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(8),
      ),
      child: InkWell(
        onTap: () {
          Navigator.of(context).pushNamed(
            AppRouter.liveStream,
            arguments: stream.id,
          );
        },
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              // Stream thumbnail placeholder
              Container(
                width: 60,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Icon(
                  Icons.play_arrow,
                  color: Colors.white,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              // Stream info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      stream.title,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        RobustAvatar(
                          imageUrl: stream.streamerAvatar.isNotEmpty ? stream.streamerAvatar : null,
                          radius: 8,
                          fallbackIcon: Icons.person,
                          backgroundColor: Colors.grey,
                          textColor: Colors.white,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          stream.streamerName,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Icon(
                          Icons.visibility,
                          size: 12,
                          color: Colors.red,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${stream.viewerCount}',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              // Live indicator
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  'LIVE',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
