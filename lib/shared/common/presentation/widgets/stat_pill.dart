import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';

class StatPill extends StatelessWidget {
  final String label;
  final String value;
  final IconData? icon;
  final Color? backgroundColor;
  final Color? textColor;
  final Color? iconColor;
  final StatPillSize size;
  final StatPillVariant variant;
  final VoidCallback? onTap;
  final String? semanticLabel;
  final bool showTrend;
  final double? trendValue;
  final StatTrendDirection? trendDirection;

  const StatPill({
    super.key,
    required this.label,
    required this.value,
    this.icon,
    this.backgroundColor,
    this.textColor,
    this.iconColor,
    this.size = StatPillSize.medium,
    this.variant = StatPillVariant.filled,
    this.onTap,
    this.semanticLabel,
    this.showTrend = false,
    this.trendValue,
    this.trendDirection,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final spacing = theme.extension<SpacingExtension>() ?? const SpacingExtension();
    
    final colors = _getColors(theme);
    final dimensions = _getDimensions(spacing);
    final textStyles = _getTextStyles(theme);

    return Semantics(
      label: semanticLabel ?? '$label: $value',
      button: onTap != null,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(dimensions.borderRadius),
          child: Container(
            padding: dimensions.padding,
            decoration: BoxDecoration(
              color: colors.backgroundColor,
              borderRadius: BorderRadius.circular(dimensions.borderRadius),
              border: variant == StatPillVariant.outlined
                  ? Border.all(color: colors.borderColor, width: 1.5)
                  : null,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (icon != null) ...[
                  Icon(
                    icon,
                    size: dimensions.iconSize,
                    color: colors.iconColor,
                  ),
                  SizedBox(width: dimensions.iconSpacing),
                ],
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      label,
                      style: textStyles.labelStyle,
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          value,
                          style: textStyles.valueStyle,
                        ),
                        if (showTrend && trendValue != null) ...[
                          SizedBox(width: dimensions.trendSpacing),
                          _buildTrendIndicator(theme, dimensions),
                        ],
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTrendIndicator(ThemeData theme, _PillDimensions dimensions) {
    final isPositive = trendDirection == StatTrendDirection.up;
    final color = isPositive ? AppColors.success : AppColors.error;
    final icon = isPositive ? Icons.trending_up : Icons.trending_down;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          size: dimensions.trendIconSize,
          color: color,
        ),
        SizedBox(width: dimensions.trendIconSpacing),
        Text(
          '${trendValue!.abs().toStringAsFixed(1)}%',
          style: theme.textTheme.labelSmall?.copyWith(
            color: color,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  _PillColors _getColors(ThemeData theme) {
    switch (variant) {
      case StatPillVariant.filled:
        return _PillColors(
          backgroundColor: backgroundColor ?? theme.colorScheme.primaryContainer,
          textColor: textColor ?? theme.colorScheme.onPrimaryContainer,
          iconColor: iconColor ?? theme.colorScheme.onPrimaryContainer,
          borderColor: Colors.transparent,
        );
      case StatPillVariant.outlined:
        return _PillColors(
          backgroundColor: backgroundColor ?? Colors.transparent,
          textColor: textColor ?? theme.colorScheme.primary,
          iconColor: iconColor ?? theme.colorScheme.primary,
          borderColor: theme.colorScheme.outline,
        );
      case StatPillVariant.elevated:
        return _PillColors(
          backgroundColor: backgroundColor ?? theme.colorScheme.surface,
          textColor: textColor ?? theme.colorScheme.onSurface,
          iconColor: iconColor ?? theme.colorScheme.onSurface,
          borderColor: Colors.transparent,
        );
    }
  }

  _PillDimensions _getDimensions(SpacingExtension spacing) {
    switch (size) {
      case StatPillSize.small:
        return _PillDimensions(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.spacingSmall,
            vertical: AppSpacing.spacingXSmall,
          ),
          borderRadius: spacing.radiusSmall,
          iconSize: AppSpacing.iconSmall,
          iconSpacing: AppSpacing.spacingXSmall,
          trendSpacing: AppSpacing.spacingXSmall,
          trendIconSize: AppSpacing.iconXSmall,
          trendIconSpacing: 2,
        );
      case StatPillSize.medium:
        return _PillDimensions(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.spacingMedium,
            vertical: AppSpacing.spacingSmall,
          ),
          borderRadius: spacing.radiusMedium,
          iconSize: AppSpacing.iconMedium,
          iconSpacing: AppSpacing.spacingSmall,
          trendSpacing: AppSpacing.spacingSmall,
          trendIconSize: AppSpacing.iconSmall,
          trendIconSpacing: 4,
        );
      case StatPillSize.large:
        return _PillDimensions(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.spacingLarge,
            vertical: AppSpacing.spacingMedium,
          ),
          borderRadius: spacing.radiusLarge,
          iconSize: AppSpacing.iconLarge,
          iconSpacing: AppSpacing.spacingMedium,
          trendSpacing: AppSpacing.spacingMedium,
          trendIconSize: AppSpacing.iconMedium,
          trendIconSpacing: 6,
        );
    }
  }

  _PillTextStyles _getTextStyles(ThemeData theme) {
    switch (size) {
      case StatPillSize.small:
        return _PillTextStyles(
          labelStyle: AppTypography.textTheme.labelSmall!.copyWith(
            color: _getColors(theme).textColor,
          ),
          valueStyle: AppTypography.textTheme.bodySmall!.copyWith(
            color: _getColors(theme).textColor,
            fontWeight: FontWeight.w600,
          ),
        );
      case StatPillSize.medium:
        return _PillTextStyles(
          labelStyle: AppTypography.textTheme.labelMedium!.copyWith(
            color: _getColors(theme).textColor,
          ),
          valueStyle: AppTypography.textTheme.bodyMedium!.copyWith(
            color: _getColors(theme).textColor,
            fontWeight: FontWeight.w600,
          ),
        );
      case StatPillSize.large:
        return _PillTextStyles(
          labelStyle: AppTypography.textTheme.labelLarge!.copyWith(
            color: _getColors(theme).textColor,
          ),
          valueStyle: AppTypography.textTheme.bodyLarge!.copyWith(
            color: _getColors(theme).textColor,
            fontWeight: FontWeight.w600,
          ),
        );
    }
  }
}

// Enums
enum StatPillSize { small, medium, large }
enum StatPillVariant { filled, outlined, elevated }
enum StatTrendDirection { up, down }

// Helper classes
class _PillColors {
  final Color backgroundColor;
  final Color textColor;
  final Color iconColor;
  final Color borderColor;

  const _PillColors({
    required this.backgroundColor,
    required this.textColor,
    required this.iconColor,
    required this.borderColor,
  });
}

class _PillDimensions {
  final EdgeInsets padding;
  final double borderRadius;
  final double iconSize;
  final double iconSpacing;
  final double trendSpacing;
  final double trendIconSize;
  final double trendIconSpacing;

  const _PillDimensions({
    required this.padding,
    required this.borderRadius,
    required this.iconSize,
    required this.iconSpacing,
    required this.trendSpacing,
    required this.trendIconSize,
    required this.trendIconSpacing,
  });
}

class _PillTextStyles {
  final TextStyle labelStyle;
  final TextStyle valueStyle;

  const _PillTextStyles({
    required this.labelStyle,
    required this.valueStyle,
  });
}

// Predefined StatPill variants
class StatPillPresets {
  static StatPill score({
    required String value,
    StatPillSize size = StatPillSize.medium,
    VoidCallback? onTap,
  }) {
    return StatPill(
      label: 'Score',
      value: value,
      icon: Icons.star,
      variant: StatPillVariant.filled,
      size: size,
      onTap: onTap,
    );
  }

  static StatPill wins({
    required String value,
    StatPillSize size = StatPillSize.medium,
    VoidCallback? onTap,
  }) {
    return StatPill(
      label: 'Wins',
      value: value,
      icon: Icons.emoji_events,
      variant: StatPillVariant.elevated,
      size: size,
      onTap: onTap,
    );
  }

  static StatPill followers({
    required String value,
    StatPillSize size = StatPillSize.medium,
    VoidCallback? onTap,
  }) {
    return StatPill(
      label: 'Followers',
      value: value,
      icon: Icons.people,
      variant: StatPillVariant.outlined,
      size: size,
      onTap: onTap,
    );
  }

  static StatPill balance({
    required String value,
    StatPillSize size = StatPillSize.medium,
    VoidCallback? onTap,
  }) {
    return StatPill(
      label: 'Balance',
      value: value,
      icon: Icons.account_balance_wallet,
      variant: StatPillVariant.filled,
      size: size,
      onTap: onTap,
    );
  }
}
