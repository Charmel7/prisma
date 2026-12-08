import 'package:flutter/material.dart';
import 'package:prisma/core/constants/app_colors.dart';
import 'package:prisma/core/constants/app_dimensions.dart';

enum PrismaButtonVariant { primary, secondary, tertiary }

class PrismaButton extends StatelessWidget {
  const PrismaButton({
    super.key,
    required this.label,
    this.variant = PrismaButtonVariant.primary,
    this.onPressed,
    this.isLoading = false,
    this.isFullWidth = true,
    this.icon,
    this.height = AppDimensions.buttonHeight,
  });

  final String label;
  final PrismaButtonVariant variant;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isFullWidth;
  final IconData? icon;
  final double height;

  @override
  Widget build(BuildContext context) {
    final bool enabled = onPressed != null && !isLoading;

    Widget child;
    if (isLoading) {
      child = const SizedBox(
        height: 24,
        width: 24,
        child: CircularProgressIndicator(
          strokeWidth: 2.5,
          valueColor: AlwaysStoppedAnimation<Color>(AppColors.onPrimary),
        ),
      );
    } else {
      child = Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 20),
            const SizedBox(width: AppDimensions.space8),
          ],
          Text(label),
        ],
      );
    }

    final buttonStyle = switch (variant) {
      PrismaButtonVariant.primary => ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.onPrimary,
          minimumSize: isFullWidth ? Size(double.infinity, height) : Size(0, height),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDimensions.radiusSmall),
          ),
          elevation: enabled ? 2 : 0,
          shadowColor: AppColors.primary.withOpacity(0.3),
        ),
      PrismaButtonVariant.secondary => OutlinedButton.styleFrom(
          foregroundColor: AppColors.primary,
          side: const BorderSide(color: AppColors.primary, width: 1.5),
          minimumSize: isFullWidth ? Size(double.infinity, height) : Size(0, height),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDimensions.radiusSmall),
          ),
        ),
      PrismaButtonVariant.tertiary => TextButton.styleFrom(
          foregroundColor: AppColors.primary,
          minimumSize: isFullWidth ? Size(double.infinity, height) : Size(0, height),
        ),
    };

    return Opacity(
      opacity: enabled ? 1.0 : 0.4,
      child: switch (variant) {
        PrismaButtonVariant.primary => ElevatedButton(
            onPressed: enabled ? onPressed : null,
            style: buttonStyle,
            child: child,
          ),
        PrismaButtonVariant.secondary => OutlinedButton(
            onPressed: enabled ? onPressed : null,
            style: buttonStyle,
            child: child,
          ),
        PrismaButtonVariant.tertiary => TextButton(
            onPressed: enabled ? onPressed : null,
            style: buttonStyle,
            child: child,
          ),
      },
    );
  }
}
