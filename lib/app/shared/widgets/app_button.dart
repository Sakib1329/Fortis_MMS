import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';

enum AppButtonVariant { primary, secondary, outlined, ghost, danger }

enum AppButtonSize { sm, md, lg }

class AppButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final AppButtonSize size;
  final bool isLoading;
  final bool isFullWidth;
  final IconData? prefixIcon;
  final IconData? suffixIcon;

  const AppButton({
    super.key,
    required this.label,
    this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.size = AppButtonSize.md,
    this.isLoading = false,
    this.isFullWidth = false,
    this.prefixIcon,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = _getColors(theme);
    final sizing = _getSizing();

    Widget child = isLoading
        ? SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: colors.foreground,
            ),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (prefixIcon != null) ...[
                Icon(
                  prefixIcon,
                  size: sizing.iconSize,
                  color: colors.foreground,
                ),
                const SizedBox(width: AppSpacing.sm),
              ],
              Text(
                label,
                style: TextStyle(
                  fontSize: sizing.fontSize,
                  fontWeight: FontWeight.w600,
                  color: colors.foreground,
                ),
              ),
              if (suffixIcon != null) ...[
                const SizedBox(width: AppSpacing.sm),
                Icon(
                  suffixIcon,
                  size: sizing.iconSize,
                  color: colors.foreground,
                ),
              ],
            ],
          );

    final button = ElevatedButton(
      onPressed: isLoading ? null : onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: colors.background,
        foregroundColor: colors.foreground,
        side: colors.border != null
            ? BorderSide(color: colors.border!)
            : BorderSide.none,
        padding: sizing.padding,
        minimumSize: Size(0, sizing.height),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(
            AppSpacing.radiusLg,
          ),
        ),
        elevation: 0,
      ),
      child: child,
    );

    return isFullWidth
        ? SizedBox(width: double.infinity, child: button)
        : button;
  }

  _ButtonColors _getColors(ThemeData theme) {
    return switch (variant) {
      AppButtonVariant.primary => _ButtonColors(
          background: AppColors.primary,
          foreground: Colors.white,
        ),
      AppButtonVariant.secondary => _ButtonColors(
          background: AppColors.primary.withValues(alpha: 0.1),
          foreground: AppColors.primary,
        ),
      AppButtonVariant.outlined => _ButtonColors(
          background: Colors.transparent,
          foreground: AppColors.primary,
          border: AppColors.primary,
        ),
      AppButtonVariant.ghost => _ButtonColors(
          background: Colors.transparent,
          foreground: theme.colorScheme.onSurface,
        ),
      AppButtonVariant.danger => _ButtonColors(
          background: AppColors.error,
          foreground: Colors.white,
        ),
    };
  }

  _ButtonSizing _getSizing() {
    return switch (size) {
      AppButtonSize.sm => _ButtonSizing(
          height: 36,
          fontSize: 13,
          iconSize: 16,
          padding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 8,
          ),
        ),
      AppButtonSize.md => _ButtonSizing(
          height: 48,
          fontSize: 15,
          iconSize: 18,
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 12,
          ),
        ),
      AppButtonSize.lg => _ButtonSizing(
          height: 56,
          fontSize: 16,
          iconSize: 20,
          padding: const EdgeInsets.symmetric(
            horizontal: 24,
            vertical: 16,
          ),
        ),
    };
  }
}

class _ButtonColors {
  final Color background;
  final Color foreground;
  final Color? border;
  const _ButtonColors({
    required this.background,
    required this.foreground,
    this.border,
  });
}

class _ButtonSizing {
  final double height;
  final double fontSize;
  final double iconSize;
  final EdgeInsets padding;
  const _ButtonSizing({
    required this.height,
    required this.fontSize,
    required this.iconSize,
    required this.padding,
  });
}
