import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../home/domain/entities/challenge_entity.dart';
import '../../domain/usecases/place_bet_usecase.dart';
import '../../domain/usecases/resolve_bet_usecase.dart';
import '../../domain/usecases/get_user_bets_usecase.dart';
import '../../domain/repositories/bet_repository.dart';
import '../bloc/betting_bloc.dart';
import '../pages/betting_page.dart';

/// Example of how to integrate betting into existing pages
class BettingIntegrationExample extends StatelessWidget {
  final ChallengeEntity challenge;
  final String currentUserId;

  const BettingIntegrationExample({
    super.key,
    required this.challenge,
    required this.currentUserId,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(challenge.title),
        actions: [
          // Betting Button in App Bar
          IconButton(
            icon: const Icon(Icons.sports_esports),
            onPressed: () => _navigateToBetting(context),
            tooltip: 'Place Bet',
          ),
        ],
      ),
      body: Column(
        children: [
          // Challenge Details
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Challenge Info
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            challenge.title,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(challenge.description),
                          const SizedBox(height: 16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Target: ${challenge.targetValue.toStringAsFixed(0)}'),
                              Text('Current: ${challenge.currentValue.toStringAsFixed(0)}'),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Quick Bet Section
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Quick Bet',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Bet on this challenge with no-loss guarantee!',
                            style: TextStyle(color: Colors.green),
                          ),
                          const SizedBox(height: 16),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              onPressed: () => _navigateToBetting(context),
                              icon: const Icon(Icons.sports_esports),
                              label: const Text('Place Bet'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.blue,
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(vertical: 12),
                              ),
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

          // Bottom Betting Bar
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.blue.shade50,
              border: Border(
                top: BorderSide(color: Colors.blue.shade200),
              ),
            ),
            child: Row(
              children: [
                const Icon(Icons.shield, color: Colors.green),
                const SizedBox(width: 8),
                const Expanded(
                  child: Text(
                    'No-Loss Betting Available',
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      color: Colors.green,
                    ),
                  ),
                ),
                ElevatedButton(
                  onPressed: () => _navigateToBetting(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Bet Now'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _navigateToBetting(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => BlocProvider(
          create: (context) => BettingBloc(
            placeBetUseCase: context.read<PlaceBetUseCase>(),
            resolveBetUseCase: context.read<ResolveBetUseCase>(),
            getUserBetsUseCase: context.read<GetUserBetsUseCase>(),
            betRepository: context.read<BetRepository>(),
          ),
          child: BettingPage(
            challengeId: challenge.id,
            challengeTitle: challenge.title,
            userId: currentUserId,
          ),
        ),
      ),
    );
  }
}
