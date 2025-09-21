import 'package:flutter/material.dart';

class ConfettiAnimation extends StatefulWidget {
  final Widget child;
  final bool isActive;
  final VoidCallback? onComplete;

  const ConfettiAnimation({
    super.key,
    required this.child,
    required this.isActive,
    this.onComplete,
  });

  @override
  State<ConfettiAnimation> createState() => _ConfettiAnimationState();
}

class _ConfettiAnimationState extends State<ConfettiAnimation>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late List<AnimationController> _confettiControllers;
  final List<ConfettiPiece> _confettiPieces = [];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    );

    _confettiControllers = List.generate(
      50,
      (index) => AnimationController(
        duration: Duration(milliseconds: 2000 + (index * 50)),
        vsync: this,
      ),
    );

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        widget.onComplete?.call();
      }
    });
  }

  @override
  void didUpdateWidget(ConfettiAnimation oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isActive && !oldWidget.isActive) {
      _startConfetti();
    }
  }

  void _startConfetti() {
    _confettiPieces.clear();
    for (int i = 0; i < 50; i++) {
      _confettiPieces.add(ConfettiPiece());
    }

    _controller.forward();
    for (var controller in _confettiControllers) {
      controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    for (var controller in _confettiControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        widget.child,
        if (widget.isActive)
          ...List.generate(_confettiPieces.length, (index) {
            return AnimatedBuilder(
              animation: _confettiControllers[index],
              builder: (context, child) {
                final progress = _confettiControllers[index].value;
                final piece = _confettiPieces[index];
                
                return Positioned(
                  left: piece.startX + (piece.endX - piece.startX) * progress,
                  top: piece.startY + (piece.endY - piece.startY) * progress,
                  child: Transform.rotate(
                    angle: progress * 4 * 3.14159,
                    child: Opacity(
                      opacity: 1 - progress,
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: piece.color,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ),
                );
              },
            );
          }),
      ],
    );
  }
}

class ConfettiPiece {
  final double startX;
  final double startY;
  final double endX;
  final double endY;
  final Color color;

  ConfettiPiece()
      : startX = (DateTime.now().millisecondsSinceEpoch % 400).toDouble(),
        startY = 0,
        endX = (DateTime.now().millisecondsSinceEpoch % 400).toDouble() + 
               (DateTime.now().millisecondsSinceEpoch % 200 - 100).toDouble(),
        endY = 600 + (DateTime.now().millisecondsSinceEpoch % 200).toDouble(),
        color = _getRandomColor();

  static Color _getRandomColor() {
    final colors = [
      Colors.red,
      Colors.blue,
      Colors.green,
      Colors.yellow,
      Colors.purple,
      Colors.orange,
      Colors.pink,
    ];
    return colors[DateTime.now().millisecondsSinceEpoch % colors.length];
  }
}
