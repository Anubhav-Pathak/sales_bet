import 'package:flutter/material.dart';

class WalletCounterAnimation extends StatefulWidget {
  final double currentAmount;
  final double targetAmount;
  final Duration duration;
  final VoidCallback? onComplete;

  const WalletCounterAnimation({
    super.key,
    required this.currentAmount,
    required this.targetAmount,
    required this.duration,
    this.onComplete,
  });

  @override
  State<WalletCounterAnimation> createState() => _WalletCounterAnimationState();
}

class _WalletCounterAnimationState extends State<WalletCounterAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  late double _displayAmount;

  @override
  void initState() {
    super.initState();
    _displayAmount = widget.currentAmount;
    
    _controller = AnimationController(
      duration: widget.duration,
      vsync: this,
    );

    _animation = Tween<double>(
      begin: widget.currentAmount,
      end: widget.targetAmount,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    ));

    _animation.addListener(() {
      setState(() {
        _displayAmount = _animation.value;
      });
    });

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        widget.onComplete?.call();
      }
    });

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.green.shade50,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.green.shade200),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.account_balance_wallet,
                color: Colors.green,
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                '${_displayAmount.toStringAsFixed(0)} Credits',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
              if (_displayAmount > widget.currentAmount) ...[
                const SizedBox(width: 4),
                const Icon(
                  Icons.trending_up,
                  color: Colors.green,
                  size: 16,
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}
