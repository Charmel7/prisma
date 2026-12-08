import 'dart:math';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/tts/speech_segment.dart';
import '../../../core/tts/tts_state.dart';
import '../../providers/tts_provider.dart';

/// Bouton d'écoute avec blobs animés en rotation.
///
/// États visuels :
/// • [TtsState.idle]     → icône haut-parleur, blobs atténués.
/// • [TtsState.loading]  → petit spinner blanc, pas de pulsation.
/// • [TtsState.playing]  → icône stop + blobs en rotation + pulsation.
///
/// Style : fond `#0F9E96`, icône blanche. Pas de bordure ni de changement de
/// couleur selon l'état — seulement blobs + icône.
///
/// Taille : 56dp standard ou 44dp en mode `isMini`.
class TtsFloatingActionButton extends StatefulWidget {
  const TtsFloatingActionButton({
    super.key,
    required this.segments,
    this.isMini = false,
  });

  final List<SpeechSegment> segments;
  final bool isMini;

  @override
  State<TtsFloatingActionButton> createState() =>
      _TtsFloatingActionButtonState();
}

class _TtsFloatingActionButtonState extends State<TtsFloatingActionButton>
    with TickerProviderStateMixin {
  late final AnimationController _rotationController;
  late final AnimationController _pulseController;
  late final Animation<double> _pulseScale;
  late final Animation<double> _pulseOpacity;

  static const List<Color> _blobColors = [
    Color(0xFF0F9E96), // turquoise
    Color(0xFFF4A93B), // doré
    Color(0xFF7C6FE0), // violet
  ];

  static const double _standardSize = 56;
  static const double _miniSize = 44;

  @override
  void initState() {
    super.initState();
    _rotationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat();

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    _pulseScale = Tween<double>(begin: 1.0, end: 1.06).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
    _pulseOpacity = Tween<double>(begin: 1.0, end: 0.85).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _rotationController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  void _toggle() {
    final provider = context.read<TtsProvider>();
    if (provider.isPlaying) {
      provider.stop();
    } else {
      provider.speakSegments(widget.segments);
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TtsProvider>();
    final state = provider.state;
    final double size = widget.isMini ? _miniSize : _standardSize;

    // Pulsation uniquement pendant la lecture.
    if (state == TtsState.playing && !_pulseController.isAnimating) {
      _pulseController.repeat(reverse: true);
    } else if (state != TtsState.playing && _pulseController.isAnimating) {
      _pulseController.stop();
      _pulseController.reset();
    }

    // Icône selon l'état.
    Widget icon;
    if (state == TtsState.loading) {
      icon = const SizedBox(
        width: 22,
        height: 22,
        child: CircularProgressIndicator(
          strokeWidth: 2.5,
          color: Colors.white,
        ),
      );
    } else if (state == TtsState.playing) {
      icon = const Icon(Icons.stop, color: Colors.white, size: 24);
    } else {
      icon = const Icon(Icons.volume_up, color: Colors.white, size: 24);
    }

    return SizedBox(
      width: size,
      height: size,
      child: AnimatedBuilder(
        animation: _rotationController,
        builder: (context, _) {
          final isPlaying = state == TtsState.playing;

          // Animation de pulsation isolée.
          final pulseScale = isPlaying ? _pulseScale.value : 1.0;
          final pulseOpacity = isPlaying ? _pulseOpacity.value : 1.0;

          return GestureDetector(
            onTap: state == TtsState.loading ? null : _toggle,
            child: CustomPaint(
              painter: _BlobPainter(
                angle: _rotationController.value * 2 * pi,
                intensity: isPlaying ? 1.0 : 0.3,
                colors: _blobColors,
              ),
              child: Transform.scale(
                scale: pulseScale,
                child: Opacity(
                  opacity: pulseOpacity,
                  child: Container(
                    width: size,
                    height: size,
                    decoration: const BoxDecoration(
                      color: Color(0xFF0F9E96),
                      shape: BoxShape.circle,
                    ),
                    child: Center(child: icon),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _BlobPainter extends CustomPainter {
  final double angle;
  final double intensity;
  final List<Color> colors;

  const _BlobPainter({
    required this.angle,
    required this.intensity,
    required this.colors,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    final blobCount = colors.length;

    for (int i = 0; i < blobCount; i++) {
      final baseAngle = angle + (i * 2 * pi / blobCount);
      final distance = radius * 0.6 * (0.5 + 0.5 * intensity);
      final blobRadius = radius * 0.2 * (0.8 + 0.4 * intensity);

      final x = center.dx + distance * cos(baseAngle);
      final y = center.dy + distance * sin(baseAngle);

      final paint = Paint()
        ..color = colors[i].withOpacity(0.6 + 0.3 * intensity)
        ..style = PaintingStyle.fill;

      final path = Path()
        ..addOval(
          Rect.fromCenter(
            center: Offset(x, y),
            width: blobRadius * 2,
            height: blobRadius * 2 * (0.8 + 0.4 * sin(angle + i)),
          ),
        );

      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _BlobPainter oldDelegate) {
    return oldDelegate.angle != angle || oldDelegate.intensity != intensity;
  }
}