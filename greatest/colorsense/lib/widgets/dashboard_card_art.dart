import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';

/// Displays a local 3D storybook illustration asset with a rich layered
/// vector/gradient fallback illustration if the asset cannot be loaded.
class DashboardCardIllustration extends StatelessWidget {
  final String assetPath;
  final List<Color> gradientColors;
  final IconData icon;
  final int seed;

  const DashboardCardIllustration({
    super.key,
    required this.assetPath,
    required this.gradientColors,
    required this.icon,
    required this.seed,
  });

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      assetPath,
      fit: BoxFit.cover,
      width: double.infinity,
      height: double.infinity,
      errorBuilder: (context, error, stackTrace) {
        return CustomPaint(
          painter: _StorybookFallbackPainter(
            colors: gradientColors,
            seed: seed,
          ),
          child: Center(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 26),
              child: Icon(
                icon,
                size: 56,
                color: Colors.white.withValues(alpha: 0.35),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _StorybookFallbackPainter extends CustomPainter {
  final List<Color> colors;
  final int seed;

  _StorybookFallbackPainter({required this.colors, required this.seed});

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final bgPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: colors,
      ).createShader(rect);
    canvas.drawRect(rect, bgPaint);

    // Soft glowing sun / moon orb
    final orbCenter = Offset(
      size.width * (0.2 + ((seed * 17) % 60) / 100),
      size.height * 0.25,
    );
    canvas.drawCircle(
      orbCenter,
      size.width * 0.22,
      Paint()..color = Colors.white.withValues(alpha: 0.24),
    );
    canvas.drawCircle(
      orbCenter,
      size.width * 0.13,
      Paint()..color = Colors.white.withValues(alpha: 0.22),
    );

    // Rolling storybook hills
    final hillPaint = Paint()..color = Colors.white.withValues(alpha: 0.16);
    final hillPath = Path()
      ..moveTo(0, size.height * 0.68)
      ..quadraticBezierTo(
        size.width * 0.35,
        size.height * 0.52,
        size.width * 0.7,
        size.height * 0.66,
      )
      ..quadraticBezierTo(
        size.width * 0.88,
        size.height * 0.72,
        size.width,
        size.height * 0.62,
      )
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(hillPath, hillPaint);

    // Decorative sparkles
    final sparklePaint = Paint()..color = Colors.white.withValues(alpha: 0.45);
    for (int i = 0; i < 6; i++) {
      final angle = (seed + i) * 1.1;
      final sx = size.width * (0.15 + ((i * 23 + seed * 11) % 70) / 100);
      final sy = size.height * (0.12 + ((i * 19 + seed * 7) % 45) / 100);
      final r = 2.5 + (math.sin(angle).abs() * 3.0);
      canvas.drawCircle(Offset(sx, sy), r, sparklePaint);
    }
  }

  @override
  bool shouldRepaint(covariant _StorybookFallbackPainter oldDelegate) =>
      oldDelegate.seed != seed;
}
