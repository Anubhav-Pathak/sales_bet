import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';

class AsyncCard extends StatefulWidget {
  final Future<void> Function()? onRefresh;
  final Widget? child;
  final Widget? loadingWidget;
  final Widget? errorWidget;
  final String? errorMessage;
  final bool isLoading;
  final bool hasError;
  final EdgeInsets? padding;
  final EdgeInsets? margin;
  final double? elevation;
  final Color? backgroundColor;
  final BorderRadius? borderRadius;
  final VoidCallback? onTap;
  final bool showRefreshButton;
  final String? semanticLabel;

  const AsyncCard({
    super.key,
    this.onRefresh,
    this.child,
    this.loadingWidget,
    this.errorWidget,
    this.errorMessage,
    this.isLoading = false,
    this.hasError = false,
    this.padding,
    this.margin,
    this.elevation,
    this.backgroundColor,
    this.borderRadius,
    this.onTap,
    this.showRefreshButton = true,
    this.semanticLabel,
  });

  @override
  State<AsyncCard> createState() => _AsyncCardState();
}

class _AsyncCardState extends State<AsyncCard> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: AppSpacing.animationFast,
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.95,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final spacing = theme.extension<SpacingExtension>() ?? const SpacingExtension();

    return Semantics(
      label: widget.semanticLabel,
      button: widget.onTap != null,
      child: AnimatedBuilder(
        animation: _scaleAnimation,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: Card(
              elevation: widget.elevation ?? 2,
              shadowColor: AppColors.shadow,
              color: widget.backgroundColor ?? theme.colorScheme.surface,
              shape: RoundedRectangleBorder(
                borderRadius: widget.borderRadius ?? 
                    BorderRadius.circular(spacing.radiusMedium),
              ),
              margin: widget.margin ?? Spacing.allSmall,
              child: InkWell(
                onTap: widget.onTap,
                onTapDown: widget.onTap != null ? (_) => _animationController.forward() : null,
                onTapUp: widget.onTap != null ? (_) => _animationController.reverse() : null,
                onTapCancel: widget.onTap != null ? () => _animationController.reverse() : null,
                borderRadius: widget.borderRadius ?? 
                    BorderRadius.circular(spacing.radiusMedium),
                child: Container(
                  padding: widget.padding ?? Spacing.allMedium,
                  child: _buildContent(),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildContent() {
    if (widget.isLoading) {
      return widget.loadingWidget ?? _buildDefaultLoading();
    }

    if (widget.hasError) {
      return widget.errorWidget ?? _buildDefaultError();
    }

    return widget.child ?? const SizedBox.shrink();
  }

  Widget _buildDefaultLoading() {
    return const Center(
      child: Padding(
        padding: Spacing.allLarge,
        child: CircularProgressIndicator(),
      ),
    );
  }

  Widget _buildDefaultError() {
    final theme = Theme.of(context);
    
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          Icons.error_outline,
          size: AppSpacing.iconLarge,
          color: theme.colorScheme.error,
        ),
        const SizedBox(height: AppSpacing.spacingMedium),
        Text(
          widget.errorMessage ?? 'Something went wrong',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.error,
          ),
          textAlign: TextAlign.center,
        ),
        if (widget.showRefreshButton && widget.onRefresh != null) ...[
          const SizedBox(height: AppSpacing.spacingMedium),
          ElevatedButton.icon(
            onPressed: widget.onRefresh,
            icon: const Icon(Icons.refresh),
            label: const Text('Retry'),
            style: ElevatedButton.styleFrom(
              backgroundColor: theme.colorScheme.error,
              foregroundColor: theme.colorScheme.onError,
            ),
          ),
        ],
      ],
    );
  }
}

// Specialized AsyncCard variants
class LoadingCard extends StatelessWidget {
  final String? message;
  final EdgeInsets? padding;
  final EdgeInsets? margin;

  const LoadingCard({
    super.key,
    this.message,
    this.padding,
    this.margin,
  });

  @override
  Widget build(BuildContext context) {
    return AsyncCard(
      isLoading: true,
      padding: padding,
      margin: margin,
      loadingWidget: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const CircularProgressIndicator(),
          if (message != null) ...[
            const SizedBox(height: AppSpacing.spacingMedium),
            Text(
              message!,
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ),
    );
  }
}

class ErrorCard extends StatelessWidget {
  final String message;
  final VoidCallback? onRetry;
  final EdgeInsets? padding;
  final EdgeInsets? margin;

  const ErrorCard({
    super.key,
    required this.message,
    this.onRetry,
    this.padding,
    this.margin,
  });

  @override
  Widget build(BuildContext context) {
    return AsyncCard(
      hasError: true,
      errorMessage: message,
      onRefresh: onRetry != null ? () async => onRetry!() : null,
      padding: padding,
      margin: margin,
    );
  }
}

class EmptyCard extends StatelessWidget {
  final String message;
  final IconData? icon;
  final Widget? action;
  final EdgeInsets? padding;
  final EdgeInsets? margin;

  const EmptyCard({
    super.key,
    required this.message,
    this.icon,
    this.action,
    this.padding,
    this.margin,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return AsyncCard(
      padding: padding,
      margin: margin,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon ?? Icons.inbox_outlined,
            size: AppSpacing.iconXLarge,
            color: theme.colorScheme.onSurfaceVariant,
          ),
          const SizedBox(height: AppSpacing.spacingMedium),
          Text(
            message,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
          if (action != null) ...[
            const SizedBox(height: AppSpacing.spacingMedium),
            action!,
          ],
        ],
      ),
    );
  }
}
