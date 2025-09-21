import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/bet_entity.dart';
import '../../domain/repositories/bet_repository.dart';
import '../bloc/betting_bloc.dart';
import '../bloc/betting_event.dart';
import '../bloc/betting_state.dart';
import '../widgets/bet_confirmation_modal.dart';
import '../widgets/bet_history_list.dart';
import '../widgets/stake_selector.dart';
import '../widgets/bet_type_selector.dart';

class BettingPage extends StatefulWidget {
  final String challengeId;
  final String challengeTitle;
  final String userId;

  const BettingPage({
    super.key,
    required this.challengeId,
    required this.challengeTitle,
    required this.userId,
  });

  @override
  State<BettingPage> createState() => _BettingPageState();
}

class _BettingPageState extends State<BettingPage> {
  BetType? selectedBetType;
  double selectedStakeAmount = 50.0;

  @override
  void initState() {
    super.initState();
    context.read<BettingBloc>().add(LoadUserBets(widget.userId));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Bet on ${widget.challengeTitle}'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.read<BettingBloc>().add(RefreshBets(widget.userId));
            },
          ),
        ],
      ),
      body: BlocListener<BettingBloc, BettingState>(
        listener: (context, state) {
          if (state is BettingError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          } else if (state is BetPlaced) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Bet placed successfully!'),
                backgroundColor: Colors.green,
              ),
            );
            // Refresh bets after placing
            context.read<BettingBloc>().add(RefreshBets(widget.userId));
          } else if (state is BetResolved && state.isWin) {
            // Show win animation and update wallet
            _showWinAnimation(context, state.winAmount);
          }
        },
        child: BlocBuilder<BettingBloc, BettingState>(
          builder: (context, state) {
            if (state is BettingLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is BettingError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.error_outline, size: 64, color: Colors.red),
                    const SizedBox(height: 16),
                    Text(state.message),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        context.read<BettingBloc>().add(LoadUserBets(widget.userId));
                      },
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              );
            } else if (state is BettingLoaded) {
              return _buildBettingContent(context, state);
            }
            return const Center(child: Text('Loading...'));
          },
        ),
      ),
    );
  }

  Widget _buildBettingContent(BuildContext context, BettingLoaded state) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Challenge Info Card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.challengeTitle,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Place your bet with no-loss guarantee!',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.green,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'If you lose, you keep your stake. If you win, you get bonus credits!',
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),

          // Bet Type Selection
          const Text(
            'Select Bet Type',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          BetTypeSelector(
            selectedType: selectedBetType,
            onTypeSelected: (type) {
              setState(() {
                selectedBetType = type;
              });
              context.read<BettingBloc>().add(SelectBetType(type));
            },
          ),
          const SizedBox(height: 24),

          // Stake Selection
          const Text(
            'Select Stake Amount',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          StakeSelector(
            selectedAmount: selectedStakeAmount,
            onAmountChanged: (amount) {
              setState(() {
                selectedStakeAmount = amount;
              });
              context.read<BettingBloc>().add(UpdateStakeAmount(amount));
            },
          ),
          const SizedBox(height: 24),

          // Place Bet Button
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: selectedBetType != null ? () => _showBetConfirmation(context) : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                'Place Bet',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          const SizedBox(height: 32),

          // Bet History
          const Text(
            'Your Bet History',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          BetHistoryList(bets: state.bets),
        ],
      ),
    );
  }

  void _showBetConfirmation(BuildContext context) {
    if (selectedBetType == null) return;

    final params = PlaceBetParams(
      userId: widget.userId,
      challengeId: widget.challengeId,
      stakeAmount: selectedStakeAmount,
      betType: selectedBetType!,
      notes: 'Bet on ${widget.challengeTitle}',
    );

    showDialog(
      context: context,
      builder: (context) => BetConfirmationModal(
        params: params,
        challengeTitle: widget.challengeTitle,
        onConfirm: () {
          context.read<BettingBloc>().add(ConfirmBet(params));
          Navigator.of(context).pop();
        },
        onCancel: () {
          Navigator.of(context).pop();
        },
      ),
    );
  }

  void _showWinAnimation(BuildContext context, double winAmount) {
    // This will be implemented with confetti animation
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('🎉 Congratulations!'),
        content: Text('You won ${winAmount.toStringAsFixed(0)} credits!'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            child: const Text('Awesome!'),
          ),
        ],
      ),
    );
  }
}
