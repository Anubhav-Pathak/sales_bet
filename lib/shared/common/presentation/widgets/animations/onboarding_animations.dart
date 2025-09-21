import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class OnboardingLottieAnimation extends StatefulWidget {
  final String assetPath;
  final double? width;
  final double? height;
  final bool autoPlay;
  final VoidCallback? onComplete;

  const OnboardingLottieAnimation({
    super.key,
    required this.assetPath,
    this.width,
    this.height,
    this.autoPlay = true,
    this.onComplete,
  });

  @override
  State<OnboardingLottieAnimation> createState() => _OnboardingLottieAnimationState();
}

class _OnboardingLottieAnimationState extends State<OnboardingLottieAnimation>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.5, curve: Curves.easeIn),
    ));

    _scaleAnimation = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.7, curve: Curves.elasticOut),
    ));

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        widget.onComplete?.call();
      }
    });

    if (widget.autoPlay) {
      _controller.forward();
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
        return FadeTransition(
          opacity: _fadeAnimation,
          child: Transform.scale(
            scale: _scaleAnimation.value,
            child: Container(
              width: widget.width ?? 200,
              height: widget.height ?? 200,
              child: Lottie.asset(
                widget.assetPath,
                controller: _controller,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return _buildFallbackIcon();
                },
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildFallbackIcon() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF6750A4).withOpacity(0.1),
        shape: BoxShape.circle,
      ),
      child: const Center(
        child: Icon(
          Icons.rocket_launch,
          size: 60,
          color: const Color(0xFF6750A4),
        ),
      ),
    );
  }
}

class OnboardingIconAnimation extends StatefulWidget {
  final IconData icon;
  final Color color;
  final double size;
  final Duration duration;

  const OnboardingIconAnimation({
    super.key,
    required this.icon,
    required this.color,
    this.size = 60,
    this.duration = const Duration(milliseconds: 1000),
  });

  @override
  State<OnboardingIconAnimation> createState() => _OnboardingIconAnimationState();
}

class _OnboardingIconAnimationState extends State<OnboardingIconAnimation>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _rotationAnimation;
  late Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.duration,
      vsync: this,
    );

    _scaleAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.6, curve: Curves.elasticOut),
    ));

    _rotationAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.8, curve: Curves.easeOut),
    ));

    _opacityAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.4, curve: Curves.easeIn),
    ));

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
      animation: _controller,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: Transform.rotate(
            angle: _rotationAnimation.value * 0.1, // Subtle rotation
            child: Opacity(
              opacity: _opacityAnimation.value,
              child: Container(
                width: widget.size + 40,
                height: widget.size + 40,
                decoration: BoxDecoration(
                  color: widget.color.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Icon(
                    widget.icon,
                    size: widget.size,
                    color: widget.color,
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class OnboardingProgressIndicator extends StatefulWidget {
  final int currentPage;
  final int totalPages;
  final List<Color> pageColors;

  const OnboardingProgressIndicator({
    super.key,
    required this.currentPage,
    required this.totalPages,
    required this.pageColors,
  });

  @override
  State<OnboardingProgressIndicator> createState() => _OnboardingProgressIndicatorState();
}

class _OnboardingProgressIndicatorState extends State<OnboardingProgressIndicator>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _progressAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    _progressAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));

    _controller.forward();
  }

  @override
  void didUpdateWidget(OnboardingProgressIndicator oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.currentPage != oldWidget.currentPage) {
      _controller.reset();
      _controller.forward();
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
      animation: _progressAnimation,
      builder: (context, child) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            widget.totalPages,
            (index) {
              final isActive = index == widget.currentPage;
              final isCompleted = index < widget.currentPage;
              final color = widget.pageColors[index % widget.pageColors.length];

              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: isActive ? 24 * _progressAnimation.value : 8,
                height: 8,
                decoration: BoxDecoration(
                  color: isCompleted || isActive ? color : Colors.grey[300],
                  borderRadius: BorderRadius.circular(4),
                  boxShadow: isActive ? [
                    BoxShadow(
                      color: color.withOpacity(0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ] : null,
                ),
              );
            },
          ),
        );
      },
    );
  }
}

class OnboardingAnimations {
  static const String noLossBetting = 'assets/animations/no_loss_betting.json';
  static const String followTeams = 'assets/animations/follow_teams.json';
  static const String earnRewards = 'assets/animations/earn_rewards.json';
  static const String welcome = 'assets/animations/welcome.json';

  static Widget buildAnimatedIcon({
    required IconData icon,
    required Color color,
    double size = 60,
    Duration duration = const Duration(milliseconds: 1000),
  }) {
    return OnboardingIconAnimation(
      icon: icon,
      color: color,
      size: size,
      duration: duration,
    );
  }

  static Widget buildLottieAnimation({
    required String assetPath,
    double? width,
    double? height,
    bool autoPlay = true,
    VoidCallback? onComplete,
  }) {
    return OnboardingLottieAnimation(
      assetPath: assetPath,
      width: width,
      height: height,
      autoPlay: autoPlay,
      onComplete: onComplete,
    );
  }

  static Widget buildProgressIndicator({
    required int currentPage,
    required int totalPages,
    required List<Color> pageColors,
  }) {
    return OnboardingProgressIndicator(
      currentPage: currentPage,
      totalPages: totalPages,
      pageColors: pageColors,
    );
  }
}
