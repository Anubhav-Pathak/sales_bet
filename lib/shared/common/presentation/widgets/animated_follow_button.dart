import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';

class AnimatedFollowButton extends StatefulWidget {
  final bool isFollowing;
  final VoidCallback? onPressed;
  final String? followingText;
  final String? notFollowingText;
  final IconData? followingIcon;
  final IconData? notFollowingIcon;
  final AnimatedFollowButtonSize size;
  final AnimatedFollowButtonVariant variant;
  final bool isLoading;
  final String? semanticLabel;
  final Duration animationDuration;

  const AnimatedFollowButton({
    super.key,
    required this.isFollowing,
    this.onPressed,
    this.followingText,
    this.notFollowingText,
    this.followingIcon,
    this.notFollowingIcon,
    this.size = AnimatedFollowButtonSize.medium,
    this.variant = AnimatedFollowButtonVariant.filled,
    this.isLoading = false,
    this.semanticLabel,
    this.animationDuration = const Duration(milliseconds: 300),
  });

  @override
  State<AnimatedFollowButton> createState() => _AnimatedFollowButtonState();
}

class _AnimatedFollowButtonState extends State<AnimatedFollowButton>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late AnimationController _scaleController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _rotationAnimation;
  late Animation<Color?> _colorAnimation;
  late Animation<double> _widthAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: widget.animationDuration,
      vsync: this,
    );
    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.95,
    ).animate(CurvedAnimation(
      parent: _scaleController,
      curve: Curves.easeInOut,
    ));

    _rotationAnimation = Tween<double>(
      begin: 0.0,
      end: 0.5,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    if (widget.isFollowing) {
      _animationController.value = 1.0;
    }
  }

  @override
  void didUpdateWidget(AnimatedFollowButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isFollowing != widget.isFollowing) {
      if (widget.isFollowing) {
        _animationController.forward();
      } else {
        _animationController.reverse();
      }
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    _scaleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = _getColors(theme);
    final dimensions = _getDimensions();
    final textStyles = _getTextStyles(theme);

    _colorAnimation = ColorTween(
      begin: colors.notFollowingColor,
      end: colors.followingColor,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    _widthAnimation = Tween<double>(
      begin: dimensions.notFollowingWidth,
      end: dimensions.followingWidth,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    return Semantics(
      label: widget.semanticLabel ?? 
          (widget.isFollowing ? 'Unfollow' : 'Follow'),
      button: true,
      enabled: !widget.isLoading,
      child: AnimatedBuilder(
        animation: Listenable.merge([
          _animationController,
          _scaleAnimation,
          _colorAnimation,
          _widthAnimation,
        ]),
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: AnimatedContainer(
              duration: widget.animationDuration,
              width: _widthAnimation.value,
              height: dimensions.height,
              decoration: BoxDecoration(
                color: _colorAnimation.value,
                borderRadius: BorderRadius.circular(dimensions.borderRadius),
                border: widget.variant == AnimatedFollowButtonVariant.outlined
                    ? Border.all(
                        color: widget.isFollowing 
                            ? colors.followingColor 
                            : colors.notFollowingColor,
                        width: 1.5,
                      )
                    : null,
                boxShadow: widget.variant == AnimatedFollowButtonVariant.elevated
                    ? [
                        BoxShadow(
                          color: (_colorAnimation.value ?? colors.notFollowingColor)
                              .withOpacity(0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ]
                    : null,
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: widget.isLoading ? null : widget.onPressed,
                  onTapDown: widget.isLoading ? null : (_) => _scaleController.forward(),
                  onTapUp: widget.isLoading ? null : (_) => _scaleController.reverse(),
                  onTapCancel: widget.isLoading ? null : () => _scaleController.reverse(),
                  borderRadius: BorderRadius.circular(dimensions.borderRadius),
                  child: Container(
                    padding: dimensions.padding,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (widget.isLoading)
                          SizedBox(
                            width: dimensions.iconSize,
                            height: dimensions.iconSize,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                widget.isFollowing 
                                    ? colors.followingTextColor 
                                    : colors.notFollowingTextColor,
                              ),
                            ),
                          )
                        else
                          AnimatedRotation(
                            turns: _rotationAnimation.value,
                            duration: widget.animationDuration,
                            child: Icon(
                              widget.isFollowing 
                                  ? (widget.followingIcon ?? Icons.person_remove)
                                  : (widget.notFollowingIcon ?? Icons.person_add),
                              size: dimensions.iconSize,
                              color: widget.isFollowing 
                                  ? colors.followingTextColor 
                                  : colors.notFollowingTextColor,
                            ),
                          ),
                        if (_widthAnimation.value > dimensions.iconSize + 16) ...[
                          SizedBox(width: dimensions.iconSpacing),
                          Flexible(
                            child: AnimatedOpacity(
                              opacity: _widthAnimation.value > dimensions.iconSize + 50 ? 1.0 : 0.0,
                              duration: widget.animationDuration,
                              child: Text(
                                widget.isFollowing 
                                    ? (widget.followingText ?? 'Following')
                                    : (widget.notFollowingText ?? 'Follow'),
                                style: textStyles.textStyle,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  _ButtonColors _getColors(ThemeData theme) {
    switch (widget.variant) {
      case AnimatedFollowButtonVariant.filled:
        return _ButtonColors(
          followingColor: AppColors.success,
          notFollowingColor: AppColors.primary,
          followingTextColor: AppColors.onSuccess,
          notFollowingTextColor: AppColors.onPrimary,
        );
      case AnimatedFollowButtonVariant.outlined:
        return _ButtonColors(
          followingColor: Colors.transparent,
          notFollowingColor: Colors.transparent,
          followingTextColor: AppColors.success,
          notFollowingTextColor: AppColors.primary,
        );
      case AnimatedFollowButtonVariant.elevated:
        return _ButtonColors(
          followingColor: theme.colorScheme.surface,
          notFollowingColor: theme.colorScheme.surface,
          followingTextColor: AppColors.success,
          notFollowingTextColor: AppColors.primary,
        );
    }
  }

  _ButtonDimensions _getDimensions() {
    switch (widget.size) {
      case AnimatedFollowButtonSize.small:
        return _ButtonDimensions(
          height: 32,
          borderRadius: AppSpacing.radiusSmall,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.spacingSmall,
            vertical: AppSpacing.spacingXSmall,
          ),
          iconSize: AppSpacing.iconSmall,
          iconSpacing: AppSpacing.spacingXSmall,
          notFollowingWidth: 80,
          followingWidth: 100,
        );
      case AnimatedFollowButtonSize.medium:
        return _ButtonDimensions(
          height: 40,
          borderRadius: AppSpacing.radiusMedium,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.spacingMedium,
            vertical: AppSpacing.spacingSmall,
          ),
          iconSize: AppSpacing.iconMedium,
          iconSpacing: AppSpacing.spacingSmall,
          notFollowingWidth: 100,
          followingWidth: 120,
        );
      case AnimatedFollowButtonSize.large:
        return _ButtonDimensions(
          height: 48,
          borderRadius: AppSpacing.radiusLarge,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.spacingLarge,
            vertical: AppSpacing.spacingMedium,
          ),
          iconSize: AppSpacing.iconLarge,
          iconSpacing: AppSpacing.spacingMedium,
          notFollowingWidth: 120,
          followingWidth: 140,
        );
    }
  }

  _ButtonTextStyles _getTextStyles(ThemeData theme) {
    switch (widget.size) {
      case AnimatedFollowButtonSize.small:
        return _ButtonTextStyles(
          textStyle: AppTypography.textTheme.labelSmall!.copyWith(
            fontWeight: FontWeight.w600,
          ),
        );
      case AnimatedFollowButtonSize.medium:
        return _ButtonTextStyles(
          textStyle: AppTypography.textTheme.labelMedium!.copyWith(
            fontWeight: FontWeight.w600,
          ),
        );
      case AnimatedFollowButtonSize.large:
        return _ButtonTextStyles(
          textStyle: AppTypography.textTheme.labelLarge!.copyWith(
            fontWeight: FontWeight.w600,
          ),
        );
    }
  }
}

// Enums
enum AnimatedFollowButtonSize { small, medium, large }
enum AnimatedFollowButtonVariant { filled, outlined, elevated }

// Helper classes
class _ButtonColors {
  final Color followingColor;
  final Color notFollowingColor;
  final Color followingTextColor;
  final Color notFollowingTextColor;

  const _ButtonColors({
    required this.followingColor,
    required this.notFollowingColor,
    required this.followingTextColor,
    required this.notFollowingTextColor,
  });
}

class _ButtonDimensions {
  final double height;
  final double borderRadius;
  final EdgeInsets padding;
  final double iconSize;
  final double iconSpacing;
  final double notFollowingWidth;
  final double followingWidth;

  const _ButtonDimensions({
    required this.height,
    required this.borderRadius,
    required this.padding,
    required this.iconSize,
    required this.iconSpacing,
    required this.notFollowingWidth,
    required this.followingWidth,
  });
}

class _ButtonTextStyles {
  final TextStyle textStyle;

  const _ButtonTextStyles({
    required this.textStyle,
  });
}
