import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';
import '../theme/app_theme.dart';

/// A colorful, layered "3D" style background with hills, clouds, and sparkles.
class ColorfulBackground extends StatefulWidget {
  final Widget child;
  final List<Color>? gradientColors;
  final bool showHills;
  final bool showStars;
  final bool animate;

  const ColorfulBackground({
    super.key,
    required this.child,
    this.gradientColors,
    this.showHills = true,
    this.showStars = true,
    this.animate = false,
  });

  @override
  State<ColorfulBackground> createState() => _ColorfulBackgroundState();
}

class _ColorfulBackgroundState extends State<ColorfulBackground>
    with SingleTickerProviderStateMixin {
  AnimationController? _controller;

  @override
  void initState() {
    super.initState();
    if (widget.animate) {
      _controller = AnimationController(
        vsync: this,
        duration: const Duration(seconds: 12),
      )..repeat();
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final content = Stack(
      children: [
        if (widget.showStars) ...[
          _animatedSparkle(60, 30, 26, Colors.white, 0.0),
          _animatedSparkle(120, null, 18, const Color(0xFFFFF59D), 0.35, right: 40),
          _animatedSparkle(200, 80, 14, Colors.white, 0.65),
          _animatedSparkle(90, null, 12, const Color(0xFFFFF59D), 0.2, right: 120),
          _animatedSparkle(260, null, 20, Colors.white70, 0.8, right: 24),
        ],
        // Soft blobs
        Positioned(
          top: -60,
          right: -40,
          child: _GlowBlob(size: 200, color: AppColors.pink.withValues(alpha: 0.45)),
        ),
        Positioned(
          top: 140,
          left: -50,
          child: _GlowBlob(size: 160, color: AppColors.sunshine.withValues(alpha: 0.5)),
        ),
        Positioned(
          bottom: 180,
          right: -30,
          child: _GlowBlob(size: 140, color: AppColors.mint.withValues(alpha: 0.4)),
        ),
        // Drifting clouds
        _animatedCloud(top: 70, baseLeft: -10, scale: 1.0, phase: 0.0),
        _animatedCloud(top: 130, baseRight: -20, scale: 0.75, phase: 0.4),
        _animatedCloud(top: 40, baseRight: 100, scale: 0.55, phase: 0.7),
        if (widget.showHills) ...[
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: CustomPaint(
              size: const Size(double.infinity, 260),
              painter: _HillsPainter(),
            ),
          ),
        ],
        // Foreground content
        Positioned.fill(child: SafeArea(child: widget.child)),
      ],
    );

    return Container(
      decoration: BoxDecoration(
        gradient: widget.gradientColors != null
            ? LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: widget.gradientColors!,
              )
            : AppColors.sunsetSky,
      ),
      child: _controller == null
          ? content
          : AnimatedBuilder(
              animation: _controller!,
              builder: (context, _) => content,
            ),
    );
  }

  Widget _animatedSparkle(
    double top,
    double? left,
    double size,
    Color color,
    double phase, {
    double? right,
  }) {
    final t = _controller?.value ?? 0.0;
    final pulse = widget.animate
        ? 0.75 + 0.25 * math.sin((t + phase) * math.pi * 2)
        : 1.0;
    return Positioned(
      top: top,
      left: left,
      right: right,
      child: Transform.scale(
        scale: pulse,
        child: _Sparkle(size: size, color: color),
      ),
    );
  }

  Widget _animatedCloud({
    required double top,
    double? baseLeft,
    double? baseRight,
    required double scale,
    required double phase,
  }) {
    final t = _controller?.value ?? 0.0;
    final dx = widget.animate ? math.sin((t + phase) * math.pi * 2) * 18.0 : 0.0;
    return Positioned(
      top: top,
      left: baseLeft != null ? baseLeft + dx : null,
      right: baseRight != null ? baseRight - dx : null,
      child: _Cloud(scale: scale),
    );
  }
}

class _GlowBlob extends StatelessWidget {
  final double size;
  final Color color;
  const _GlowBlob({required this.size, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [color, color.withValues(alpha: 0.0)],
        ),
      ),
    );
  }
}

class _Sparkle extends StatelessWidget {
  final double size;
  final Color color;
  const _Sparkle({required this.size, required this.color});

  @override
  Widget build(BuildContext context) {
    return Icon(Icons.star_rounded, size: size, color: color.withValues(alpha: 0.9));
  }
}

class _Cloud extends StatelessWidget {
  final double scale;
  const _Cloud({required this.scale});

  @override
  Widget build(BuildContext context) {
    return Transform.scale(
      scale: scale,
      child: SizedBox(
        width: 160,
        height: 80,
        child: CustomPaint(painter: _CloudPainter()),
      ),
    );
  }
}

class _CloudPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.white.withValues(alpha: 0.75);
    final shadow = Paint()
      ..color = Colors.white.withValues(alpha: 0.35)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6);

    final base = Path()
      ..addRRect(RRect.fromRectAndRadius(
        Rect.fromLTWH(10, 35, size.width - 20, 35),
        const Radius.circular(30),
      ));
    canvas.drawPath(base.shift(const Offset(0, 4)), shadow);
    canvas.drawPath(base, paint);

    for (final c in [
      Offset(size.width * 0.28, 38),
      Offset(size.width * 0.5, 28),
      Offset(size.width * 0.72, 38),
    ]) {
      canvas.drawCircle(c + const Offset(0, 4), 28, shadow);
      canvas.drawCircle(c, 28, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _HillsPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Far hill
    final far = Path()
      ..moveTo(0, size.height * 0.55)
      ..quadraticBezierTo(size.width * 0.25, size.height * 0.2, size.width * 0.55, size.height * 0.45)
      ..quadraticBezierTo(size.width * 0.8, size.height * 0.65, size.width, size.height * 0.4)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(
      far,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF9AE6B4), Color(0xFF68D391)],
        ).createShader(Rect.fromLTWH(0, 0, size.width, size.height)),
    );

    // Mid hill
    final mid = Path()
      ..moveTo(0, size.height * 0.75)
      ..quadraticBezierTo(size.width * 0.2, size.height * 0.5, size.width * 0.45, size.height * 0.7)
      ..quadraticBezierTo(size.width * 0.75, size.height * 0.95, size.width, size.height * 0.65)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(
      mid,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF6DDCCF), Color(0xFF4ECDC4)],
        ).createShader(Rect.fromLTWH(0, 0, size.width, size.height)),
    );

    // Front hill
    final front = Path()
      ..moveTo(0, size.height * 0.85)
      ..quadraticBezierTo(size.width * 0.3, size.height * 0.7, size.width * 0.6, size.height * 0.85)
      ..quadraticBezierTo(size.width * 0.85, size.height * 0.95, size.width, size.height * 0.82)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(
      front,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF86E8A0), Color(0xFF55C97A)],
        ).createShader(Rect.fromLTWH(0, 0, size.width, size.height)),
    );

    // Tiny flowers
    final rnd = math.Random(42);
    for (int i = 0; i < 18; i++) {
      final x = rnd.nextDouble() * size.width;
      final y = size.height * (0.72 + rnd.nextDouble() * 0.22);
      _drawFlower(canvas, Offset(x, y), 5 + rnd.nextDouble() * 3,
          [AppColors.pink, AppColors.sunshine, AppColors.coral, Colors.white][i % 4]);
    }
  }

  void _drawFlower(Canvas canvas, Offset center, double radius, Color color) {
    final petalPaint = Paint()..color = color.withValues(alpha: 0.9);
    for (int i = 0; i < 5; i++) {
      final angle = (i * 72) * math.pi / 180;
      final p = Offset(center.dx + math.cos(angle) * radius, center.dy + math.sin(angle) * radius);
      canvas.drawCircle(p, radius * 0.7, petalPaint);
    }
    canvas.drawCircle(center, radius * 0.45, Paint()..color = const Color(0xFFFFF59D));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

