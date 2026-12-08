import 'package:flutter/material.dart';
import 'package:prisma/core/constants/app_dimensions.dart';
import 'package:prisma/presentation/widgets/design_system/illustration_container.dart';

/// Disposition carte : texte contraint à gauche, grande illustration à droite.
class IllustratedCardLayout extends StatelessWidget {
  const IllustratedCardLayout({
    super.key,
    required this.height,
    required this.illustrationAsset,
    required this.blendBackgroundColor,
    required this.content,
    this.illustrationAlignment = Alignment.center,
    this.illustrationFraction = 0.44,
    this.illustrationBleed = 14,
    this.padding = AppDimensions.cardPadding,
    this.textVerticalAlignment = Alignment.centerLeft,
  });

  final double height;
  final String illustrationAsset;
  final Color blendBackgroundColor;
  final Widget content;
  final double illustrationFraction;
  final double illustrationBleed;
  final EdgeInsets padding;
  final Alignment textVerticalAlignment;
  final Alignment illustrationAlignment;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final cardWidth = constraints.maxWidth;
        // Limit illustration width to never exceed card bounds
        final maxIllustrationWidth = cardWidth * 0.5;
        final illustrationWidth = (cardWidth * illustrationFraction)
            .clamp(0.0, maxIllustrationWidth).toDouble();
        final textWidth = cardWidth - illustrationWidth - padding.left;

        return SizedBox(
          height: height,
          child: Stack(
            clipBehavior: Clip.hardEdge,
            children: [
              Positioned(
                right: 10,
                top: 0,
                bottom: 0,
                width: illustrationWidth.toDouble(),
                child: IllustrationContainer(
                  assetPath: illustrationAsset,
                  height: height.toDouble(),
                  width: illustrationWidth.toDouble(),
                  fit: BoxFit.contain,
                  alignment: illustrationAlignment,
                  blendBackgroundColor: blendBackgroundColor,
                ),
              ),
              Positioned.fill(
                child: Padding(
                  padding: padding,
                  child: Align(
                    alignment: textVerticalAlignment,
                    child: SizedBox(
                      width: textWidth.clamp(0, cardWidth),
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          maxHeight: height - padding.vertical,
                        ),
                        child: content,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

/// Illustration dominante en bas à droite, texte court en haut à gauche.
class CompactIllustratedCardLayout extends StatelessWidget {
  const CompactIllustratedCardLayout({
    super.key,
    required this.height,
    required this.illustrationAsset,
    required this.blendBackgroundColor,
    required this.content,
    this.illustrationSize = 118,
    this.illustrationBleed = 10,
    this.padding = AppDimensions.cardPadding,
    this.illustrationAlignment = Alignment.center,
  });

  final double height;
  final String illustrationAsset;
  final Color blendBackgroundColor;
  final Widget content;
  final double illustrationSize;
  final double illustrationBleed;
  final EdgeInsets padding;
  final Alignment illustrationAlignment;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: Stack(
        clipBehavior: Clip.hardEdge,
        children: [
          Positioned(
            right: 0,
            bottom: 0,
            child: IllustrationContainer(
              assetPath: illustrationAsset,
              height: illustrationSize,
              width: illustrationSize,
              fit: BoxFit.contain,
              alignment: illustrationAlignment,
              blendBackgroundColor: blendBackgroundColor,
            ),
          ),
          Padding(
            padding: padding,
            child: content,
          ),
        ],
      ),
    );
  }
}
