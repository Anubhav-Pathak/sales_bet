import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';

class GlobalToast {
  static OverlayEntry? _currentToast;
  static final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  static void show({
    required String message,
    ToastType type = ToastType.info,
    Duration duration = const Duration(seconds: 3),
    ToastPosition position = ToastPosition.top,
    VoidCallback? onTap,
    String? actionLabel,
    VoidCallback? onAction,
  }) {
    _dismissCurrent();
    
    final context = navigatorKey.currentContext;
    if (context == null) return;

    _currentToast = OverlayEntry(
      builder: (context) => _ToastOverlay(
        message: message,
        type: type,
        position: position,
        onTap: onTap,
        actionLabel: actionLabel,
        onAction: onAction,
        onDismiss: _dismissCurrent,
      ),
    );

    Overlay.of(context).insert(_currentToast!);

    if (duration != Duration.zero) {
      Future.delayed(duration, _dismissCurrent);
    }
  }

  static void success(String message, {Duration? duration}) {
    show(
      message: message,
      type: ToastType.success,
      duration: duration ?? const Duration(seconds: 2),
    );
  }

  static void error(String message, {Duration? duration}) {
    show(
      message: message,
      type: ToastType.error,
      duration: duration ?? const Duration(seconds: 4),
    );
  }

  static void warning(String message, {Duration? duration}) {
    show(
      message: message,
      type: ToastType.warning,
      duration: duration ?? const Duration(seconds: 3),
    );
  }

  static void info(String message, {Duration? duration}) {
    show(
      message: message,
      type: ToastType.info,
      duration: duration ?? const Duration(seconds: 3),
    );
  }

  static void dismiss() {
    _dismissCurrent();
  }

  static void _dismissCurrent() {
    _currentToast?.remove();
    _currentToast = null;
  }
}

class _ToastOverlay extends StatefulWidget {
  final String message;
  final ToastType type;
  final ToastPosition position;
  final VoidCallback? onTap;
  final String? actionLabel;
  final VoidCallback? onAction;
  final VoidCallback onDismiss;

  const _ToastOverlay({
    required this.message,
    required this.type,
    required this.position,
    this.onTap,
    this.actionLabel,
    this.onAction,
    required this.onDismiss,
  });

  @override
  State<_ToastOverlay> createState() => _ToastOverlayState();
}

class _ToastOverlayState extends State<_ToastOverlay>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: AppSpacing.animationMedium,
      vsync: this,
    );

    final beginOffset = widget.position == ToastPosition.top
        ? const Offset(0, -1)
        : const Offset(0, 1);
    const endOffset = Offset.zero;

    _slideAnimation = Tween<Offset>(
      begin: beginOffset,
      end: endOffset,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutBack,
    ));

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOut,
    ));

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: widget.position == ToastPosition.top ? 50 : null,
      bottom: widget.position == ToastPosition.bottom ? 100 : null,
      left: 16,
      right: 16,
      child: SlideTransition(
        position: _slideAnimation,
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: Material(
            color: Colors.transparent,
            child: _ToastWidget(
              message: widget.message,
              type: widget.type,
              onTap: widget.onTap,
              actionLabel: widget.actionLabel,
              onAction: widget.onAction,
              onDismiss: () {
                _animationController.reverse().then((_) {
                  widget.onDismiss();
                });
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _ToastWidget extends StatelessWidget {
  final String message;
  final ToastType type;
  final VoidCallback? onTap;
  final String? actionLabel;
  final VoidCallback? onAction;
  final VoidCallback onDismiss;

  const _ToastWidget({
    required this.message,
    required this.type,
    this.onTap,
    this.actionLabel,
    this.onAction,
    required this.onDismiss,
  });

  @override
  Widget build(BuildContext context) {
    final colors = _getColors();
    final icon = _getIcon();

    return Semantics(
      label: 'Toast: $message',
      liveRegion: true,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.spacingMedium),
          decoration: BoxDecoration(
            color: colors.backgroundColor,
            borderRadius: BorderRadius.circular(AppSpacing.radiusMedium),
            border: Border.all(
              color: colors.borderColor,
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: colors.shadowColor,
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              Icon(
                icon,
                color: colors.iconColor,
                size: AppSpacing.iconMedium,
              ),
              const SizedBox(width: AppSpacing.spacingMedium),
              Expanded(
                child: Text(
                  message,
                  style: AppTypography.textTheme.bodyMedium?.copyWith(
                    color: colors.textColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              if (actionLabel != null && onAction != null) ...[
                const SizedBox(width: AppSpacing.spacingSmall),
                TextButton(
                  onPressed: onAction,
                  style: TextButton.styleFrom(
                    foregroundColor: colors.actionColor,
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.spacingSmall,
                      vertical: AppSpacing.spacingXSmall,
                    ),
                  ),
                  child: Text(actionLabel!),
                ),
              ],
              const SizedBox(width: AppSpacing.spacingSmall),
              IconButton(
                onPressed: onDismiss,
                icon: const Icon(Icons.close),
                iconSize: AppSpacing.iconSmall,
                color: colors.textColor,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(
                  minWidth: 24,
                  minHeight: 24,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  _ToastColors _getColors() {
    switch (type) {
      case ToastType.success:
        return _ToastColors(
          backgroundColor: AppColors.successContainer,
          textColor: AppColors.onSuccessContainer,
          iconColor: AppColors.success,
          borderColor: AppColors.success.withOpacity(0.3),
          shadowColor: AppColors.success.withOpacity(0.2),
          actionColor: AppColors.success,
        );
      case ToastType.error:
        return _ToastColors(
          backgroundColor: AppColors.errorContainer,
          textColor: AppColors.onErrorContainer,
          iconColor: AppColors.error,
          borderColor: AppColors.error.withOpacity(0.3),
          shadowColor: AppColors.error.withOpacity(0.2),
          actionColor: AppColors.error,
        );
      case ToastType.warning:
        return _ToastColors(
          backgroundColor: AppColors.warningContainer,
          textColor: AppColors.onWarningContainer,
          iconColor: AppColors.warning,
          borderColor: AppColors.warning.withOpacity(0.3),
          shadowColor: AppColors.warning.withOpacity(0.2),
          actionColor: AppColors.warning,
        );
      case ToastType.info:
        return _ToastColors(
          backgroundColor: AppColors.infoContainer,
          textColor: AppColors.onInfoContainer,
          iconColor: AppColors.info,
          borderColor: AppColors.info.withOpacity(0.3),
          shadowColor: AppColors.info.withOpacity(0.2),
          actionColor: AppColors.info,
        );
    }
  }

  IconData _getIcon() {
    switch (type) {
      case ToastType.success:
        return Icons.check_circle;
      case ToastType.error:
        return Icons.error;
      case ToastType.warning:
        return Icons.warning;
      case ToastType.info:
        return Icons.info;
    }
  }
}

// Enums
enum ToastType { success, error, warning, info }
enum ToastPosition { top, bottom }

// Helper class
class _ToastColors {
  final Color backgroundColor;
  final Color textColor;
  final Color iconColor;
  final Color borderColor;
  final Color shadowColor;
  final Color actionColor;

  const _ToastColors({
    required this.backgroundColor,
    required this.textColor,
    required this.iconColor,
    required this.borderColor,
    required this.shadowColor,
    required this.actionColor,
  });
}
