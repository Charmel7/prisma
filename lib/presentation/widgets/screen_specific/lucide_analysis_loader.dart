import 'dart:math' as math;
import 'package:flutter/material.dart';

/// Animation de chargement pour l'écran Analyse.
///
/// Les deux verres du logo se remplissent par paliers au fil des étapes
/// narrées (pas de pourcentage brut affiché). Le pont pulse en continu.
/// Quand [complete] passe à true, un checkmark se dessine dans le verre
/// senior avant la transition vers Résultat.
///
/// Usage :
/// ```dart
/// LucideAnalysisLoader(
///   currentStep: stepIndex,   // ex: 0, 1, 2, 3
///   totalSteps: steps.length, // ex: 4
///   complete: analysisDone,
/// )
/// ```
class LucideAnalysisLoader extends StatefulWidget {
  const LucideAnalysisLoader({
    super.key,
    required this.currentStep,
    required this.totalSteps,
    this.complete = false,
    this.size = 180,
    this.onCheckmarkFinished,
  });

  final int currentStep;
  final int totalSteps;
  final bool complete;
  final double size;
  final VoidCallback? onCheckmarkFinished;

  @override
  State<LucideAnalysisLoader> createState() => _LucideAnalysisLoaderState();
}

class _LucideAnalysisLoaderState extends State<LucideAnalysisLoader>
    with TickerProviderStateMixin {
  static const _teal = Color(0xFF0F9E96);
  static const _violet = Color(0xFF7C6FE0);
  static const _gold = Color(0xFFF4A93B);

  // Anime le niveau de remplissage (transition douce entre paliers).
  late final AnimationController _fillController;
  late Animation<double> _fillAnim;
  double _fillFrom = 0;
  double _fillTo = 0;

  // Boucle continue : vague + pulsation du pont.
  late final AnimationController _pulseController;

  // Dessin progressif du checkmark final.
  late final AnimationController _checkController;

  @override
  void initState() {
    super.initState();
    _fillTo = _progressFor(widget.currentStep, widget.totalSteps);

    _fillController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 650),
    );
    _fillAnim = CurvedAnimation(
      parent: _fillController,
      curve: Curves.easeInOut,
    );

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();

    _checkController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    if (widget.complete) _checkController.value = 1;
    _fillController.value = 1; // affiche directement _fillTo au départ
  }

  double _progressFor(int step, int total) {
    if (total <= 0) return 0;
    return (step / total).clamp(0.0, 1.0);
  }

  @override
  void didUpdateWidget(covariant LucideAnalysisLoader old) {
    super.didUpdateWidget(old);

    final newProgress = _progressFor(widget.currentStep, widget.totalSteps);
    if (newProgress != _fillTo) {
      _fillFrom = _currentFill();
      _fillTo = newProgress;
      _fillController
        ..value = 0
        ..forward();
    }

    if (widget.complete && !old.complete) {
      _checkController.forward(from: 0).then((_) {
        widget.onCheckmarkFinished?.call();
      });
    }
  }

  double _currentFill() =>
      _fillFrom + (_fillTo - _fillFrom) * _fillAnim.value;

  @override
  void dispose() {
    _fillController.dispose();
    _pulseController.dispose();
    _checkController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.size,
      height: widget.size * 0.62,
      child: AnimatedBuilder(
        animation: Listenable.merge(
          [_fillController, _pulseController, _checkController],
        ),
        builder: (context, _) {
          final progress = _currentFill();
          final lens1Fill = (progress * 2).clamp(0.0, 1.0);
          final lens2Fill = ((progress * 2) - 1).clamp(0.0, 1.0);
          return CustomPaint(
            painter: _LoaderPainter(
              lens1Fill: lens1Fill,
              lens2Fill: lens2Fill,
              wavePhase: _pulseController.value * 2 * math.pi,
              bridgePulse: 0.55 +
                  0.45 * (0.5 + 0.5 * math.sin(_pulseController.value * 2 * math.pi)),
              checkProgress: _checkController.value,
              teal: _teal,
              violet: _violet,
              gold: _gold,
            ),
          );
        },
      ),
    );
  }
}

class _LoaderPainter extends CustomPainter {
  _LoaderPainter({
    required this.lens1Fill,
    required this.lens2Fill,
    required this.wavePhase,
    required this.bridgePulse,
    required this.checkProgress,
    required this.teal,
    required this.violet,
    required this.gold,
  });

  final double lens1Fill;
  final double lens2Fill;
  final double wavePhase;
  final double bridgePulse;
  final double checkProgress;
  final Color teal;
  final Color violet;
  final Color gold;

  // Coordonnées de référence (viewBox 240x150), mises à l'échelle ensuite.
  static const _refW = 240.0;
  static const _refH = 150.0;
  static const _c1 = Offset(80, 78); // centre verre senior
  static const _r1 = 46.0;
  static const _c2 = Offset(185, 78); // centre verre junior
  static const _r2 = 30.0;

  @override
  void paint(Canvas canvas, Size size) {
    final scale = math.min(size.width / _refW, size.height / _refH);
    canvas.save();
    canvas.translate(
      (size.width - _refW * scale) / 2,
      (size.height - _refH * scale) / 2,
    );
    canvas.scale(scale);

    final strokeSenior = Paint()
      ..color = teal
      ..style = PaintingStyle.stroke
      ..strokeWidth = 8
      ..strokeCap = StrokeCap.round;
    final strokeJunior = Paint()
      ..color = violet
      ..style = PaintingStyle.stroke
      ..strokeWidth = 8
      ..strokeCap = StrokeCap.round;

    // branches
    canvas.drawLine(const Offset(40, 55), const Offset(18, 40), strokeSenior);
    canvas.drawLine(const Offset(207, 62), const Offset(228, 48), strokeJunior);

    // remplissage (vague), clippé au cercle de chaque verre
    _paintFill(canvas, _c1, _r1, lens1Fill, teal);
    _paintFill(canvas, _c2, _r2, lens2Fill, violet);

    // contours des verres, par-dessus le remplissage
    canvas.drawCircle(_c1, _r1, strokeSenior);
    canvas.drawCircle(_c2, _r2, strokeJunior);

    // pont, pulsant
    final bridgePaint = Paint()
      ..color = gold.withOpacity(bridgePulse)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 8
      ..strokeCap = StrokeCap.round;
    final bridge = Path()
      ..moveTo(128, 72)
      ..quadraticBezierTo(141, 50, 155, 64);
    canvas.drawPath(bridge, bridgePaint);
    canvas.drawCircle(
      const Offset(141, 57),
      8,
      Paint()..color = gold.withOpacity(bridgePulse),
    );

    // checkmark final, dessiné progressivement dans le verre senior
    if (checkProgress > 0) {
      final check = Path()
        ..moveTo(_c1.dx - 15, _c1.dy)
        ..lineTo(_c1.dx - 4, _c1.dy + 13)
        ..lineTo(_c1.dx + 16, _c1.dy - 12);
      final metrics = check.computeMetrics().first;
      final drawn = metrics.extractPath(0, metrics.length * checkProgress);
      canvas.drawPath(
        drawn,
        Paint()
          ..color = gold
          ..style = PaintingStyle.stroke
          ..strokeWidth = 7
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round,
      );
    }

    canvas.restore();
  }

  void _paintFill(Canvas canvas, Offset center, double r, double fill, Color color) {
    if (fill <= 0) return;
    canvas.save();
    final clip = Path()..addOval(Rect.fromCircle(center: center, radius: r));
    canvas.clipPath(clip);

    final waterTopY = center.dy + r - (2 * r * fill);
    const amplitude = 3.0;
    final wave = Path()..moveTo(center.dx - r * 1.3, waterTopY);
    for (double x = -r * 1.3; x <= r * 1.3; x += 6) {
      final y = waterTopY + amplitude * math.sin((x / r) * 2 * math.pi + wavePhase);
      wave.lineTo(center.dx + x, y);
    }
    wave
      ..lineTo(center.dx + r * 1.3, center.dy + r * 1.3)
      ..lineTo(center.dx - r * 1.3, center.dy + r * 1.3)
      ..close();

    canvas.drawPath(wave, Paint()..color = color.withOpacity(0.85));
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _LoaderPainter old) {
    return old.lens1Fill != lens1Fill ||
        old.lens2Fill != lens2Fill ||
        old.wavePhase != wavePhase ||
        old.bridgePulse != bridgePulse ||
        old.checkProgress != checkProgress;
  }
}
