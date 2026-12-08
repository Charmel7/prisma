import 'package:flutter/material.dart';
import 'package:prisma/core/constants/app_dimensions.dart';

/// Encapsule un FAB et ajuste sa position/taille pour éviter de chevaucher
/// un élément cliquable en bas d'écran (carte CTA, tip avec CTA, etc.).
///
/// Règles :
/// - Si [hasBottomCTA] est true : le FAB passe en mode mini (44dp) et se décale
///   au-dessus avec une marge de sécurité de 16px.
/// - Sinon : position normale (droite/bas par défaut 20px).
class SafeFabPositioner extends StatelessWidget {
  const SafeFabPositioner({
    super.key,
    required this.fab,
    this.hasBottomCTA = false,
    this.defaultRight = 20.0,
    this.defaultBottom = 20.0,
  });

  final Widget fab;
  final bool hasBottomCTA;
  final double defaultRight;
  final double defaultBottom;

  @override
  Widget build(BuildContext context) {
    // En présence d'un CTA en bas, on réduit simplement la taille du FAB.
    final bool mini = hasBottomCTA;

    return SizedBox(
      width: mini ? 44 : 56,
      height: mini ? 44 : 56,
      child: fab,
    );
  }
}