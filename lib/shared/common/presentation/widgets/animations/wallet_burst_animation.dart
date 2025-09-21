import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_spacing.dart';

class WalletBurstAnimation extends StatefulWidget {
  final bool isPlaying;
  final VoidCallback? onComplete;
  final double? width;
  final double? height;
  final String? customAsset;
  final double? amount;

  const WalletBurstAnimation({
    super.key,
    this.isPlaying = true,
    this.onComplete,
    this.width,
    this.height,
    this.customAsset,
    this.amount,
  });

  @override
  State<WalletBurstAnimation> createState() => _WalletBurstAnimationState();
}

class _WalletBurstAnimationState extends State<WalletBurstAnimation>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late AnimationController _textController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _opacityAnimation;
  late Animation<Offset> _textAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _textController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.4, curve: Curves.elasticOut),
    ));

    _opacityAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.3, curve: Curves.easeOut),
    ));

    _textAnimation = Tween<Offset>(
      begin: const Offset(0, 0),
      end: const Offset(0, -1),
    ).animate(CurvedAnimation(
      parent: _textController,
      curve: Curves.easeOut,
    ));

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _textController.forward();
      }
    });

    _textController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        widget.onComplete?.call();
      }
    });

    if (widget.isPlaying) {
      _controller.forward();
    }
  }

  @override
  void didUpdateWidget(WalletBurstAnimation oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isPlaying && !oldWidget.isPlaying) {
      _controller.forward();
    } else if (!widget.isPlaying && oldWidget.isPlaying) {
      _controller.stop();
      _textController.stop();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([_controller, _textController]),
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: Opacity(
            opacity: _opacityAnimation.value,
            child: Container(
              width: widget.width ?? 150,
              height: widget.height ?? 150,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppSpacing.radiusLarge),
              ),
              child: Stack(
                children: [
                  _buildAnimationContent(),
                  if (widget.amount != null)
                    Positioned.fill(
                      child: SlideTransition(
                        position: _textAnimation,
                        child: Center(
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12.0,
                              vertical: 8.0,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.success,
                              borderRadius: BorderRadius.circular(12.0),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.shadow.withOpacity(0.3),
                                  blurRadius: 8,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Text(
                              '+${widget.amount!.toStringAsFixed(2)}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildAnimationContent() {
    // Try to load Lottie animation first, fallback to custom burst
    if (widget.customAsset != null) {
      return Lottie.asset(
        widget.customAsset!,
        controller: _controller,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) {
          return _buildFallbackBurst();
        },
      );
    }

    // Default wallet burst animation using Lottie
    return Lottie.asset(
      'assets/animations/wallet_burst.json',
      controller: _controller,
      fit: BoxFit.contain,
      errorBuilder: (context, error, stackTrace) {
        return _buildFallbackBurst();
      },
    );
  }

  Widget _buildFallbackBurst() {
    return Container(
      decoration: BoxDecoration(
        gradient: RadialGradient(
          colors: [
            AppColors.success.withOpacity(0.9),
            AppColors.primary.withOpacity(0.7),
            AppColors.secondary.withOpacity(0.5),
          ],
        ),
        borderRadius: BorderRadius.circular(AppSpacing.radiusLarge),
      ),
      child: const Center(
        child: Icon(
          Icons.account_balance_wallet,
          color: Colors.white,
          size: 50,
        ),
      ),
    );
  }
}

class WalletBurstOverlay extends StatefulWidget {
  final bool show;
  final VoidCallback? onComplete;
  final Widget child;
  final double? amount;

  const WalletBurstOverlay({
    super.key,
    required this.show,
    this.onComplete,
    required this.child,
    this.amount,
  });

  @override
  State<WalletBurstOverlay> createState() => _WalletBurstOverlayState();
}

class _WalletBurstOverlayState extends State<WalletBurstOverlay> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        widget.child,
        if (widget.show)
          Positioned.fill(
            child: IgnorePointer(
              child: WalletBurstAnimation(
                isPlaying: widget.show,
                onComplete: widget.onComplete,
                width: double.infinity,
                height: double.infinity,
                amount: widget.amount,
              ),
            ),
          ),
      ],
    );
  }
}
