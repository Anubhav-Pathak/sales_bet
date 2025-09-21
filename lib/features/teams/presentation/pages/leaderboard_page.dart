import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:next_era_sales_bet/features/teams/presentation/pages/team_profile_page.dart';

import '../bloc/teams_bloc.dart';
import '../../domain/entities/team_entity.dart';
import '../../domain/repositories/teams_repository.dart';
import '../../../../shared/common/presentation/widgets/robust_image.dart';

class LeaderboardPage extends StatefulWidget {
  const LeaderboardPage({super.key});

  @override
  State<LeaderboardPage> createState() => _LeaderboardPageState();
}

class _LeaderboardPageState extends State<LeaderboardPage> {
  LeaderboardSortBy _currentSortBy = LeaderboardSortBy.totalScore;

  @override
  void initState() {
    super.initState();
    _loadLeaderboard();
  }

  void _loadLeaderboard() {
    context.read<TeamsBloc>().add(LoadLeaderboard(
      limit: 50,
      sortBy: _currentSortBy,
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Leaderboard'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          PopupMenuButton<LeaderboardSortBy>(
            icon: const Icon(Icons.sort),
            onSelected: (sortBy) {
              setState(() {
                _currentSortBy = sortBy;
              });
              _loadLeaderboard();
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: LeaderboardSortBy.totalScore,
                child: Row(
                  children: [
                    Icon(Icons.trending_up, color: Colors.blue),
                    SizedBox(width: 8),
                    Text('Total Score'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: LeaderboardSortBy.monthlyScore,
                child: Row(
                  children: [
                    Icon(Icons.calendar_month, color: Colors.blue),
                    SizedBox(width: 8),
                    Text('Monthly Score'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: LeaderboardSortBy.weeklyScore,
                child: Row(
                  children: [
                    Icon(Icons.calendar_view_week, color: Colors.orange),
                    SizedBox(width: 8),
                    Text('Weekly Score'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: LeaderboardSortBy.followers,
                child: Row(
                  children: [
                    Icon(Icons.people, color: Colors.purple),
                    SizedBox(width: 8),
                    Text('Followers'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: BlocBuilder<TeamsBloc, TeamsState>(
        builder: (context, state) {
          if (state is LeaderboardLoading) {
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
                    onPressed: _loadLeaderboard,
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          } else if (state is LeaderboardLoaded) {
            return _buildLeaderboard(state.teams, state.sortBy);
          } else {
            return const Center(
              child: Text('Loading leaderboard...'),
            );
          }
        },
      ),
    );
  }

  Widget _buildLeaderboard(List<TeamEntity> teams, LeaderboardSortBy sortBy) {
    if (teams.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.emoji_events,
              size: 64,
              color: Colors.grey,
            ),
            SizedBox(height: 16),
            Text(
              'No teams found',
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Teams will appear here once they start participating',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
    }

    return Column(
      children: [
        // Sort indicator
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          color: Colors.blue.shade50,
          child: Row(
            children: [
              Icon(_getSortIcon(sortBy), color: Colors.blue),
              const SizedBox(width: 8),
              Text(
                'Ranked by ${_getSortLabel(sortBy)}',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
            ],
          ),
        ),

        // Leaderboard list
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: teams.length,
            itemBuilder: (context, index) {
              final team = teams[index];
              final rank = index + 1;
              return _buildLeaderboardItem(team, rank);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildLeaderboardItem(TeamEntity team, int rank) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: rank <= 3 ? 4 : 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: rank <= 3 
            ? BorderSide(
                color: _getRankColor(rank).withOpacity(0.3),
                width: 2,
              )
            : BorderSide.none,
      ),
      child: InkWell(
        onTap: () => _navigateToTeamProfile(team),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // Rank
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: _getRankColor(rank),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    rank.toString(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),

              // Team avatar
              RobustAvatar(
                imageUrl: team.imageUrl,
                radius: 24,
                fallbackText: team.name.isNotEmpty ? team.name : 'T',
                backgroundColor: Colors.blue.withOpacity(0.1),
                textColor: Colors.blue,
                fallbackIcon: Icons.group,
              ),
              const SizedBox(width: 16),

              // Team info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      team.name,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${team.members.length} members',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),

              // Stats
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    _getStatValue(team),
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: _getRankColor(rank),
                    ),
                  ),
                  Text(
                    _getStatLabel(),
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
      ),
    );
  }

  Color _getRankColor(int rank) {
    switch (rank) {
      case 1:
        return Colors.amber; // Gold
      case 2:
        return Colors.grey; // Silver
      case 3:
        return Colors.orange; // Bronze
      default:
        return Colors.blue;
    }
  }

  IconData _getSortIcon(LeaderboardSortBy sortBy) {
    switch (sortBy) {
      case LeaderboardSortBy.totalScore:
        return Icons.trending_up;
      case LeaderboardSortBy.monthlyScore:
        return Icons.calendar_month;
      case LeaderboardSortBy.weeklyScore:
        return Icons.calendar_view_week;
      case LeaderboardSortBy.followers:
        return Icons.people;
    }
  }

  String _getSortLabel(LeaderboardSortBy sortBy) {
    switch (sortBy) {
      case LeaderboardSortBy.totalScore:
        return 'Total Score';
      case LeaderboardSortBy.monthlyScore:
        return 'Monthly Score';
      case LeaderboardSortBy.weeklyScore:
        return 'Weekly Score';
      case LeaderboardSortBy.followers:
        return 'Followers';
    }
  }

  String _getStatValue(TeamEntity team) {
    switch (_currentSortBy) {
      case LeaderboardSortBy.totalScore:
        return team.totalScore.toStringAsFixed(0);
      case LeaderboardSortBy.monthlyScore:
        return (team.totalScore * 0.3).toStringAsFixed(0); // Simulate monthly score
      case LeaderboardSortBy.weeklyScore:
        return (team.totalScore * 0.1).toStringAsFixed(0); // Simulate weekly score
      case LeaderboardSortBy.followers:
        return team.members.length.toString(); // Use members as followers
    }
  }

  String _getStatLabel() {
    switch (_currentSortBy) {
      case LeaderboardSortBy.totalScore:
        return 'points';
      case LeaderboardSortBy.monthlyScore:
        return 'points';
      case LeaderboardSortBy.weeklyScore:
        return 'points';
      case LeaderboardSortBy.followers:
        return 'followers';
    }
  }

  void _navigateToTeamProfile(TeamEntity team) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => TeamProfilePage(teamId: team.id),
      ),
    );
  }
}
