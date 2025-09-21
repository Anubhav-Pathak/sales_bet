import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/navigation/app_router.dart';
import '../bloc/dashboard_realtime_bloc.dart';
import '../widgets/challenge_card.dart';
import '../../../teams/presentation/widgets/team_card.dart';
import '../../domain/entities/challenge_entity.dart';
import '../../../teams/domain/entities/team_entity.dart';

class HomeRealtimePage extends StatefulWidget {
  const HomeRealtimePage({super.key});

  @override
  State<HomeRealtimePage> createState() => _HomeRealtimePageState();
}

class _HomeRealtimePageState extends State<HomeRealtimePage> {
  @override
  void initState() {
    super.initState();
    // Start real-time updates when the page initializes
    context.read<DashboardRealtimeBloc>().add(const StartRealtimeUpdates());
  }

  @override
  void dispose() {
    // Stop real-time updates when the page is disposed
    context.read<DashboardRealtimeBloc>().add(const StopRealtimeUpdates());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Next Era Sales Bet'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          // Real-time status indicator
          BlocBuilder<DashboardRealtimeBloc, DashboardRealtimeState>(
            builder: (context, state) {
              if (state is DashboardRealtimeLoaded) {
                return Container(
                  margin: const EdgeInsets.only(right: 16),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: Colors.green,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Text(
                        'LIVE',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                    ],
                  ),
                );
              }
              return const SizedBox.shrink();
            },
          ),
          // Refresh button
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.read<DashboardRealtimeBloc>().add(const RefreshRealtimeData());
            },
          ),
        ],
      ),
      body: BlocBuilder<DashboardRealtimeBloc, DashboardRealtimeState>(
        builder: (context, state) {
          if (state is DashboardRealtimeLoading) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 16),
                  Text('Connecting to live updates...'),
                ],
              ),
            );
          }

          if (state is DashboardRealtimeError) {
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
                    'Connection Error',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    state.message,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      context.read<DashboardRealtimeBloc>().add(const RefreshRealtimeData());
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          if (state is DashboardRealtimeLoaded) {
            return _buildLoadedContent(context, state);
          }

          return const Center(
            child: Text('Initializing...'),
          );
        },
      ),
    );
  }

  Widget _buildLoadedContent(BuildContext context, DashboardRealtimeLoaded state) {
    return RefreshIndicator(
      onRefresh: () async {
        context.read<DashboardRealtimeBloc>().add(const RefreshRealtimeData());
      },
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome section with real-time indicator
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.blue.shade600, Colors.blue.shade800],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Welcome to the Lobby',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Live updates • Last updated: ${_formatTime(state.lastUpdated)}',
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),

            // Ongoing Challenges Section
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Ongoing Challenges',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('All challenges page coming soon!'),
                        ),
                      );
                    },
                    child: const Text('View All'),
                  ),
                ],
              ),
            ),

            // Challenge cards
            if (state.ongoingChallenges.isEmpty)
              const Padding(
                padding: EdgeInsets.all(16),
                child: Center(
                  child: Column(
                    children: [
                      Icon(
                        Icons.event_busy,
                        size: 64,
                        color: Colors.grey,
                      ),
                      SizedBox(height: 16),
                      Text(
                        'No ongoing challenges',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              )
            else
              ...state.ongoingChallenges.map<Widget>(
                (challenge) => ChallengeCard(
                  challenge: challenge,
                  onTap: () => _navigateToChallengeDetails(challenge),
                ),
              ),

            // Trending Teams Section
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Trending Teams',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pushNamed(AppRouter.leaderboard);
                    },
                    child: const Text('View All'),
                  ),
                ],
              ),
            ),

            // Team cards
            if (state.trendingTeams.isEmpty)
              const Padding(
                padding: EdgeInsets.all(16),
                child: Center(
                  child: Column(
                    children: [
                      Icon(
                        Icons.group,
                        size: 64,
                        color: Colors.grey,
                      ),
                      SizedBox(height: 16),
                      Text(
                        'No teams available',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              )
            else
              SizedBox(
                height: 120,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: state.trendingTeams.length,
                  itemBuilder: (context, index) {
                    final team = state.trendingTeams[index];
                    return SizedBox(
                      width: 280,
                      child: TeamCard(
                        team: team,
                        onTap: () => _navigateToTeamDetails(team),
                      ),
                    );
                  },
                ),
              ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  void _navigateToChallengeDetails(ChallengeEntity challenge) {
    Navigator.of(context).pushNamed(
      AppRouter.challengeDetails,
      arguments: {'challenge': challenge},
    );
  }

  void _navigateToTeamDetails(TeamEntity team) {
    Navigator.of(context).pushNamed(
      AppRouter.teamProfile,
      arguments: team.id,
    );
  }

  String _formatTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);
    
    if (difference.inSeconds < 60) {
      return 'Just now';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else {
      return '${difference.inDays}d ago';
    }
  }
}
