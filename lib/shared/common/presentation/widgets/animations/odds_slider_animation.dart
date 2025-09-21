import 'package:flutter/material.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_spacing.dart';

class OddsSliderAnimation extends StatefulWidget {
  final double value;
  final double min;
  final double max;
  final ValueChanged<double>? onChanged;
  final bool isEnabled;
  final String? customAsset;
  final Color? activeColor;
  final Color? inactiveColor;

  const OddsSliderAnimation({
    super.key,
    required this.value,
    this.min = 1.0,
    this.max = 10.0,
    this.onChanged,
    this.isEnabled = true,
    this.customAsset,
    this.activeColor,
    this.inactiveColor,
  });

  @override
  State<OddsSliderAnimation> createState() => _OddsSliderAnimationState();
}

class _OddsSliderAnimationState extends State<OddsSliderAnimation>
    with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late AnimationController _glowController;
  late Animation<double> _pulseAnimation;
  late Animation<double> _glowAnimation;
  late double _currentValue;

  @override
  void initState() {
    super.initState();
    _currentValue = widget.value;

    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    _glowController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    _pulseAnimation = Tween<double>(
      begin: 1.0,
      end: 1.1,
    ).animate(CurvedAnimation(
      parent: _pulseController,
      curve: Curves.easeInOut,
    ));

    _glowAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _glowController,
      curve: Curves.easeInOut,
    ));

    _pulseController.repeat(reverse: true);
    _glowController.repeat(reverse: true);
  }

  @override
  void didUpdateWidget(OddsSliderAnimation oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != oldWidget.value) {
      setState(() {
        _currentValue = widget.value;
      });
    }
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _glowController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final activeColor = widget.activeColor ?? AppColors.primary;
    final inactiveColor = widget.inactiveColor ?? AppColors.outline;

    return Container(
      height: 80,
      child: Column(
        children: [
          // Animated odds display
          Expanded(
            child: AnimatedBuilder(
              animation: Listenable.merge([_pulseController, _glowController]),
              builder: (context, child) {
                return Transform.scale(
                  scale: _pulseAnimation.value,
                  child: Container(
                    width: 120,
                    height: 60,
                    decoration: BoxDecoration(
                      color: activeColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12.0),
                      border: Border.all(
                        color: activeColor.withOpacity(0.3),
                        width: 2,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: activeColor.withOpacity(_glowAnimation.value * 0.3),
                          blurRadius: 10,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: Center(
                      child: Text(
                        _currentValue.toStringAsFixed(1),
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: activeColor,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: AppSpacing.spacingSmall),
          
          // Custom slider with animation
          _buildAnimatedSlider(activeColor, inactiveColor),
        ],
      ),
    );
  }

  Widget _buildAnimatedSlider(Color activeColor, Color inactiveColor) {
    return Container(
      height: 40,
      child: Stack(
        children: [
          // Background track
          Container(
            height: 6,
            decoration: BoxDecoration(
              color: inactiveColor.withOpacity(0.3),
              borderRadius: BorderRadius.circular(3),
            ),
          ),
          
          // Active track
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            height: 6,
            width: _getTrackWidth(),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  activeColor,
                  activeColor.withOpacity(0.8),
                ],
              ),
              borderRadius: BorderRadius.circular(3),
              boxShadow: [
                BoxShadow(
                  color: activeColor.withOpacity(0.4),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
          ),
          
          // Thumb
          AnimatedPositioned(
            duration: const Duration(milliseconds: 300),
            left: _getThumbPosition() - 12,
            top: 0,
            child: GestureDetector(
              onPanUpdate: widget.isEnabled ? _onPanUpdate : null,
              child: AnimatedBuilder(
                animation: _pulseController,
                builder: (context, child) {
                  return Transform.scale(
                    scale: _pulseAnimation.value,
                    child: Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        color: activeColor,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: activeColor.withOpacity(0.5),
                            blurRadius: 8,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: const Center(
                        child: Icon(
                          Icons.drag_handle,
                          color: Colors.white,
                          size: 16,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  double _getTrackWidth() {
    final progress = (_currentValue - widget.min) / (widget.max - widget.min);
    return progress * 200; // Assuming slider width of 200
  }

  double _getThumbPosition() {
    final progress = (_currentValue - widget.min) / (widget.max - widget.min);
    return progress * 200; // Assuming slider width of 200
  }

  void _onPanUpdate(DragUpdateDetails details) {
    if (!widget.isEnabled) return;

    final RenderBox box = context.findRenderObject() as RenderBox;
    final localPosition = box.globalToLocal(details.globalPosition);
    final progress = (localPosition.dx / 200).clamp(0.0, 1.0);
    final newValue = widget.min + (progress * (widget.max - widget.min));

    setState(() {
      _currentValue = newValue;
    });

    widget.onChanged?.call(newValue);
  }
}

class AnimatedOddsDisplay extends StatefulWidget {
  final double odds;
  final Color? color;
  final Duration animationDuration;

  const AnimatedOddsDisplay({
    super.key,
    required this.odds,
    this.color,
    this.animationDuration = const Duration(milliseconds: 500),
  });

  @override
  State<AnimatedOddsDisplay> createState() => _AnimatedOddsDisplayState();
}

class _AnimatedOddsDisplayState extends State<AnimatedOddsDisplay>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<Color?> _colorAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: widget.animationDuration,
      vsync: this,
    );

    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 1.2,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.elasticOut,
    ));

    _colorAnimation = ColorTween(
      begin: widget.color ?? AppColors.primary,
      end: AppColors.success,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void didUpdateWidget(AnimatedOddsDisplay oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.odds != oldWidget.odds) {
      _controller.forward().then((_) {
        _controller.reverse();
      });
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
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 12.0,
              vertical: 8.0,
            ),
            decoration: BoxDecoration(
              color: _colorAnimation.value?.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12.0),
              border: Border.all(
                color: _colorAnimation.value ?? AppColors.primary,
                width: 2,
              ),
            ),
            child: Text(
              widget.odds.toStringAsFixed(1),
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: _colorAnimation.value ?? AppColors.primary,
              ),
            ),
          ),
        );
      },
    );
  }
}
