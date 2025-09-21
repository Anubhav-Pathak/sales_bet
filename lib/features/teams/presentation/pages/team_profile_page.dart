import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/teams_bloc.dart';
import '../../domain/entities/team_entity.dart';
import '../../../streaming/presentation/bloc/streams_bloc.dart';
import '../../../streaming/presentation/bloc/streams_event.dart';
import '../../../streaming/presentation/bloc/streams_state.dart';
import '../../../streaming/domain/entities/stream_entity.dart';
import '../../../../core/navigation/app_router.dart';
import '../../../../shared/common/presentation/widgets/robust_image.dart';

class TeamProfilePage extends StatefulWidget {
  final String teamId;

  const TeamProfilePage({
    super.key,
    required this.teamId,
  });

  @override
  State<TeamProfilePage> createState() => _TeamProfilePageState();
}

class _TeamProfilePageState extends State<TeamProfilePage> {
  @override
  void initState() {
    super.initState();
    context.read<TeamsBloc>().add(LoadTeamDetails(widget.teamId));
    // Load team streams
    context.read<StreamsBloc>().add(LoadActiveStreams());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<TeamsBloc, TeamsState>(
        builder: (context, state) {
          if (state is TeamsLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          } else if (state is TeamsError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.error_outline,
                    size: 64,
                    color: Colors.red,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    state.message,
                    style: const TextStyle(fontSize: 16),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      context.read<TeamsBloc>().add(LoadTeamDetails(widget.teamId));
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          } else if (state is TeamDetailsLoaded) {
            return _buildTeamProfile(state.team, state.isFollowing);
          } else {
            return const Center(
              child: Text('Loading team details...'),
            );
          }
        },
      ),
    );
  }

  Widget _buildTeamProfile(TeamEntity team, bool isFollowing) {
    return CustomScrollView(
      slivers: [
        // App bar with team info
        SliverAppBar(
          expandedHeight: 200,
          pinned: true,
          flexibleSpace: FlexibleSpaceBar(
            title: Text(
              team.name,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            background: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.blue.shade400, Colors.blue.shade600],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Stack(
                children: [
                  if (team.imageUrl != null)
                    Positioned.fill(
                      child: RobustImage(
                        imageUrl: team.imageUrl,
                        fit: BoxFit.cover,
                        fallbackIcon: Icons.group,
                        backgroundColor: Colors.blue.shade400,
                      ),
                    ),
                  Container(
                    color: Colors.black.withOpacity(0.3),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          RobustAvatar(
                            imageUrl: team.imageUrl,
                            radius: 40,
                            fallbackIcon: Icons.group,
                            backgroundColor: Colors.white.withOpacity(0.2),
                            textColor: Colors.white,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '${team.members.length} members',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            IconButton(
              onPressed: () {
                // TODO: Share team
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Share team feature coming soon!'),
                  ),
                );
              },
              icon: const Icon(Icons.share, color: Colors.white),
            ),
          ],
        ),

        // Team content
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Follow button
                _buildFollowButton(team, isFollowing),
                const SizedBox(height: 24),

                // Team description
                if (team.description.isNotEmpty) ...[
                  _buildSection(
                    title: 'About',
                    child: Text(
                      team.description,
                      style: const TextStyle(fontSize: 16, height: 1.5),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],

                // Team stats
                _buildTeamStats(team),
                const SizedBox(height: 24),

                // Live streams section
                _buildLiveStreamsSection(team),
                const SizedBox(height: 24),

                // Members section
                _buildMembersSection(team),
                const SizedBox(height: 24),

                // Recent achievements
                _buildRecentAchievements(team),
                const SizedBox(height: 24),

                // Performance chart placeholder
                _buildPerformanceChart(),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFollowButton(TeamEntity team, bool isFollowing) {
    return BlocBuilder<TeamsBloc, TeamsState>(
      builder: (context, state) {
        final isLoading = state is TeamFollowLoading;
        
        return SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: isLoading ? null : () {
              // TODO: Get current user ID from auth
              const userId = 'current_user_id'; // This should come from auth state
              
              if (isFollowing) {
                context.read<TeamsBloc>().add(UnfollowTeam(
                  teamId: team.id,
                  userId: userId,
                ));
              } else {
                context.read<TeamsBloc>().add(FollowTeam(
                  teamId: team.id,
                  userId: userId,
                ));
              }
            },
            icon: isLoading 
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  )
                : Icon(isFollowing ? Icons.person_remove : Icons.person_add),
            label: Text(isFollowing ? 'Unfollow' : 'Follow'),
            style: ElevatedButton.styleFrom(
              backgroundColor: isFollowing ? Colors.grey : Colors.blue,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 12),
            ),
          ),
        );
      },
    );
  }

  Widget _buildSection({required String title, required Widget child}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        child,
      ],
    );
  }

  Widget _buildTeamStats(TeamEntity team) {
    return _buildSection(
      title: 'Team Stats',
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: _buildStatItem(
                      icon: Icons.trending_up,
                      label: 'Total Score',
                      value: team.totalScore.toStringAsFixed(0),
                      color: Colors.blue,
                    ),
                  ),
                  Expanded(
                    child: _buildStatItem(
                      icon: Icons.emoji_events,
                      label: 'Challenges Won',
                      value: team.challengesWon.toString(),
                      color: Colors.amber,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _buildStatItem(
                      icon: Icons.percent,
                      label: 'Win Rate',
                      value: '${team.winRate.toStringAsFixed(1)}%',
                      color: Colors.green,
                    ),
                  ),
                  Expanded(
                    child: _buildStatItem(
                      icon: Icons.event,
                      label: 'Participated',
                      value: team.challengesParticipated.toString(),
                      color: Colors.purple,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatItem({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Column(
      children: [
        Icon(icon, size: 32, color: color),
        const SizedBox(height: 8),
        Text(
          value,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildMembersSection(TeamEntity team) {
    return _buildSection(
      title: 'Team Members',
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${team.members.length} members',
                    style: TextStyle(
                      color: Colors.grey[600],
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      // TODO: Navigate to full members list
                    },
                    child: const Text('View All'),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              if (team.members.isEmpty)
                const Center(
                  child: Text(
                    'No members yet',
                    style: TextStyle(color: Colors.grey),
                  ),
                )
              else
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: team.members.take(6).map((member) {
                    return Chip(
                      label: Text(member),
                      avatar: CircleAvatar(
                        radius: 12,
                        backgroundColor: Colors.blue.withOpacity(0.1),
                        child: Text(
                          member.isNotEmpty ? member[0].toUpperCase() : '?',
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
      ),
    );
  }

  Widget _buildRecentAchievements(TeamEntity team) {
    return _buildSection(
      title: 'Recent Achievements',
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              if (team.challengesWon > 0) ...[
                _buildAchievementItem(
                  icon: Icons.emoji_events,
                  title: 'Challenge Winner',
                  description: 'Won ${team.challengesWon} challenge${team.challengesWon > 1 ? 's' : ''}',
                  color: Colors.amber,
                ),
                const SizedBox(height: 12),
              ],
              if (team.winRate > 50) ...[
                _buildAchievementItem(
                  icon: Icons.trending_up,
                  title: 'High Performer',
                  description: '${team.winRate.toStringAsFixed(1)}% win rate',
                  color: Colors.green,
                ),
                const SizedBox(height: 12),
              ],
              if (team.members.length >= 5) ...[
                _buildAchievementItem(
                  icon: Icons.group,
                  title: 'Growing Team',
                  description: '${team.members.length} active members',
                  color: Colors.blue,
                ),
              ],
              if (team.challengesWon == 0 && team.winRate <= 50 && team.members.length < 5)
                const Center(
                  child: Text(
                    'No achievements yet',
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAchievementItem({
    required IconData icon,
    required String title,
    required String description,
    required Color color,
  }) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                description,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPerformanceChart() {
    return _buildSection(
      title: 'Performance Overview',
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const Icon(
                Icons.bar_chart,
                size: 64,
                color: Colors.grey,
              ),
              const SizedBox(height: 16),
              const Text(
                'Performance charts coming soon!',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'Track team progress over time',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLiveStreamsSection(TeamEntity team) {
    return _buildSection(
      title: 'Live Streams',
      child: BlocBuilder<StreamsBloc, StreamsState>(
        builder: (context, state) {
          if (state is StreamsLoading) {
            return const Card(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Center(
                  child: CircularProgressIndicator(),
                ),
              ),
            );
          } else if (state is StreamsLoaded) {
            // Filter streams for this team
            final teamStreams = state.streams
                .where((stream) => stream.teamId == team.id)
                .toList();

            if (teamStreams.isEmpty) {
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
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
                        'Check back later for team streams',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              );
            }

            return Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${teamStreams.length} live stream${teamStreams.length > 1 ? 's' : ''}',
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
                    ...teamStreams.take(2).map((stream) {
                      return _buildStreamCard(stream);
                    }).toList(),
                  ],
                ),
              ),
            );
          } else if (state is StreamsError) {
            return Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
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
                ),
              ),
            );
          }
          return const SizedBox.shrink();
        },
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
