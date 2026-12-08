import 'package:flutter/material.dart';
import 'package:prisma/core/constants/app_colors.dart';
import 'package:prisma/core/constants/app_dimensions.dart';

enum PrismaCardVariant { surface, primary, secondary, accent, flat }

class PrismaCard extends StatelessWidget {
  const PrismaCard({
    super.key,
    required this.child,
    this.variant = PrismaCardVariant.surface,
    this.padding = AppDimensions.cardPaddingSmall,
    this.width,
    this.height,
    this.onTap,
    this.borderRadius,
  });

  final Widget child;
  final PrismaCardVariant variant;
  final EdgeInsets padding;
  final double? width;
  final double? height;
  final VoidCallback? onTap;
  final BorderRadius? borderRadius;

  Color get _backgroundColor => switch (variant) {
        PrismaCardVariant.surface => AppColors.surface,
        PrismaCardVariant.primary => AppColors.primary,
        PrismaCardVariant.secondary => AppColors.secondaryLight,
        PrismaCardVariant.accent => AppColors.accentLight,
        PrismaCardVariant.flat => AppColors.background,
      };

  List<BoxShadow> get _shadow => switch (variant) {
        PrismaCardVariant.surface => AppDimensions.elevationLow,
        PrismaCardVariant.primary => AppDimensions.elevationNone,
        PrismaCardVariant.secondary => AppDimensions.elevationLow,
        PrismaCardVariant.accent => AppDimensions.elevationLow,
        PrismaCardVariant.flat => AppDimensions.elevationNone,
      };

  BorderRadius get _radius => borderRadius ??
      BorderRadius.circular(switch (variant) {
        PrismaCardVariant.surface => AppDimensions.radiusMedium,
        PrismaCardVariant.primary => AppDimensions.radiusMedium,
        PrismaCardVariant.secondary => AppDimensions.radiusMedium,
        PrismaCardVariant.accent => AppDimensions.radiusMedium,
        PrismaCardVariant.flat => AppDimensions.radiusMedium,
      });

  @override
  Widget build(BuildContext context) {
    Widget content = Container(
      width: width,
      height: height,
      padding: padding,
      decoration: BoxDecoration(
        color: _backgroundColor,
        borderRadius: _radius,
        boxShadow: _shadow,
      ),
      child: child,
    );

    if (onTap != null) {
      content = Material(
        color: Colors.transparent,
        borderRadius: _radius,
        child: InkWell(
          onTap: onTap,
          borderRadius: _radius,
          splashColor: AppColors.primary.withOpacity(0.08),
          highlightColor: AppColors.primary.withOpacity(0.04),
          child: content,
        ),
      );
    }

    return content;
  }
}
