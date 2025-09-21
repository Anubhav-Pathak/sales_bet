import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_spacing.dart';

class ConfettiAnimation extends StatefulWidget {
  final bool isPlaying;
  final VoidCallback? onComplete;
  final double? width;
  final double? height;
  final String? customAsset;

  const ConfettiAnimation({
    super.key,
    this.isPlaying = true,
    this.onComplete,
    this.width,
    this.height,
    this.customAsset,
  });

  @override
  State<ConfettiAnimation> createState() => _ConfettiAnimationState();
}

class _ConfettiAnimationState extends State<ConfettiAnimation>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.3, curve: Curves.elasticOut),
    ));

    _opacityAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.2, curve: Curves.easeOut),
    ));

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        widget.onComplete?.call();
      }
    });

    if (widget.isPlaying) {
      _controller.forward();
    }
  }

  @override
  void didUpdateWidget(ConfettiAnimation oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isPlaying && !oldWidget.isPlaying) {
      _controller.forward();
    } else if (!widget.isPlaying && oldWidget.isPlaying) {
      _controller.stop();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: Opacity(
            opacity: _opacityAnimation.value,
            child: Container(
              width: widget.width ?? 200,
              height: widget.height ?? 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppSpacing.radiusLarge),
              ),
              child: _buildAnimationContent(),
            ),
          ),
        );
      },
    );
  }

  Widget _buildAnimationContent() {
    // Try to load Lottie animation first, fallback to custom confetti
    if (widget.customAsset != null) {
      return Lottie.asset(
        widget.customAsset!,
        controller: _controller,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) {
          return _buildFallbackConfetti();
        },
      );
    }

    // Default confetti animation using Lottie
    return Lottie.asset(
      'assets/animations/confetti.json',
      controller: _controller,
      fit: BoxFit.contain,
      errorBuilder: (context, error, stackTrace) {
        return _buildFallbackConfetti();
      },
    );
  }

  Widget _buildFallbackConfetti() {
    return Container(
      decoration: BoxDecoration(
        gradient: RadialGradient(
          colors: [
            AppColors.success.withOpacity(0.8),
            AppColors.primary.withOpacity(0.6),
            AppColors.secondary.withOpacity(0.4),
          ],
        ),
        borderRadius: BorderRadius.circular(AppSpacing.radiusLarge),
      ),
      child: const Center(
        child: Icon(
          Icons.celebration,
          color: Colors.white,
          size: 60,
        ),
      ),
    );
  }
}

class ConfettiOverlay extends StatefulWidget {
  final bool show;
  final VoidCallback? onComplete;
  final Widget child;

  const ConfettiOverlay({
    super.key,
    required this.show,
    this.onComplete,
    required this.child,
  });

  @override
  State<ConfettiOverlay> createState() => _ConfettiOverlayState();
}

class _ConfettiOverlayState extends State<ConfettiOverlay> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        widget.child,
        if (widget.show)
          Positioned.fill(
            child: IgnorePointer(
              child: ConfettiAnimation(
                isPlaying: widget.show,
                onComplete: widget.onComplete,
                width: double.infinity,
                height: double.infinity,
              ),
            ),
          ),
      ],
    );
  }
}
