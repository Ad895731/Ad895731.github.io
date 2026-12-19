import 'package:flutter/material.dart';
import 'package:portfolio/ui/core/theme.dart';

/// Subtle obsidian dot-grid and ambient emerald radial glow behind the canvas.
class GridBackground extends StatelessWidget {
  const GridBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const Positioned.fill(
          child: IgnorePointer(
            child: RepaintBoundary(
              child: CustomPaint(painter: _EngineerGridPainter()),
            ),
          ),
        ),
        child,
      ],
    );
  }
}

class _EngineerGridPainter extends CustomPainter {
  const _EngineerGridPainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = PortfolioColors.canvas,
    );

    // Subtle top-right emerald radial glow.
    final heroGlowRect = Rect.fromCircle(
      center: Offset(size.width * 0.72, 120),
      radius: size.width.clamp(380.0, 960.0) * 0.65,
    );
    canvas.drawRect(
      heroGlowRect,
      Paint()
        ..shader = const RadialGradient(
          colors: [Color(0x1E10B981), Color(0x0A10B981), Colors.transparent],
          stops: [0.0, 0.45, 1.0],
        ).createShader(heroGlowRect),
    );

    // Secondary muted glow on the left edge for subtle depth.
    final leftGlowRect = Rect.fromCircle(
      center: Offset(size.width * 0.08, 420),
      radius: 360,
    );
    canvas.drawRect(
      leftGlowRect,
      Paint()
        ..shader = const RadialGradient(
          colors: [Color(0x0E34D399), Colors.transparent],
        ).createShader(leftGlowRect),
    );

    // Fine engineering grid lines clipped gently toward the top.
    const spacing = 48.0;
    final maxGridHeight = size.height.clamp(0.0, 960.0);
    final linePaint = Paint()..strokeWidth = 1.0;

    for (double x = 0; x <= size.width; x += spacing) {
      linePaint.shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0x14FFFFFF), Color(0x0AFFFFFF), Colors.transparent],
      ).createShader(Rect.fromLTWH(x, 0, 1, maxGridHeight));
      canvas.drawLine(Offset(x, 0), Offset(x, maxGridHeight), linePaint);
    }

    for (double y = 0; y <= maxGridHeight; y += spacing) {
      final alpha = (1.0 - (y / maxGridHeight)).clamp(0.0, 1.0) * 0.06;
      final horizontalPaint = Paint()
        ..color = Colors.white.withValues(alpha: alpha)
        ..strokeWidth = 1.0;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), horizontalPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _EngineerGridPainter oldDelegate) => false;
}
