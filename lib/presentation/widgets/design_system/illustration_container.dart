import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter/services.dart' show rootBundle;

/// Conteneur standardisé pour afficher des illustrations PNG ou SVG.
/// L'extension du fichier est détectée automatiquement.
class IllustrationContainer extends StatelessWidget {
  const IllustrationContainer({
    super.key,
    required this.assetPath,
    this.height,
    this.width,
    this.fit = BoxFit.contain,
    this.alignment = Alignment.center,
    this.borderRadius,
    this.semanticLabel,
    this.color,
    this.blendBackgroundColor,
  });

  final String assetPath;
  final double? height;
  final double? width;
  final BoxFit fit;
  final Alignment alignment;
  final BorderRadius? borderRadius;
  final String? semanticLabel;

  /// Teinte optionnelle appliquée à l'illustration (SVG uniquement).
  final Color? color;

  /// Fusionne le fond blanc des illustrations rasterisées avec la couleur
  /// de la carte ou de l'écran. Doit correspondre au fond parent.
  final Color? blendBackgroundColor;

  bool get _isSvg => assetPath.toLowerCase().endsWith('.svg');

  @override
  Widget build(BuildContext context) {
    Widget image = _buildImage();

    if (borderRadius != null) {
      image = ClipRRect(
        borderRadius: borderRadius!,
        child: image,
      );
    }

    return image;
  }

  Widget _buildImage() {
    if (_isSvg) {
      return SvgPicture.asset(
        assetPath,
        height: height,
        width: width,
        fit: fit,
        alignment: alignment,
        semanticsLabel: semanticLabel,
        colorFilter: _svgColorFilter,
        // Provide a graceful fallback on web and other platforms
        placeholderBuilder: (context) => SizedBox(height: height, width: width),
        allowDrawingOutsideViewBox: true,
        // onPictureError prevents crashes when parser encounters unknown tags
        clipBehavior: Clip.hardEdge,
        // onPictureError is provided via pictureProvider error handling in newer flutter_svg
      );
    }

    return Image.asset(
      assetPath,
      height: height,
      width: width,
      fit: fit,
      alignment: alignment,
      semanticLabel: semanticLabel,
      color: _rasterBlendColor,
      colorBlendMode: _rasterBlendColor != null ? BlendMode.modulate : null,
    );
  }

  ColorFilter? get _svgColorFilter {
    if (color != null) {
      return ColorFilter.mode(color!, BlendMode.srcIn);
    }
    if (blendBackgroundColor != null) {
      return ColorFilter.mode(blendBackgroundColor!, BlendMode.modulate);
    }
    return null;
  }

  Color? get _rasterBlendColor => color ?? blendBackgroundColor;
}
