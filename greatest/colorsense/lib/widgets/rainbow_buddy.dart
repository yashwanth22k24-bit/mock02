import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';
import '../theme/app_theme.dart';

/// A cute rainbow mascot drawn with widgets (no image assets).
class RainbowBuddy extends StatefulWidget {
  final double size;
  final bool smiling;
  final bool wave;
  final String? costumeId;
  final bool animate;

  const RainbowBuddy({
    super.key,
    this.size = 180,
    this.smiling = true,
    this.wave = false,
    this.costumeId,
    this.animate = false,
  });

  @override
  State<RainbowBuddy> createState() => _RainbowBuddyState();
}

class _RainbowBuddyState extends State<RainbowBuddy>
    with SingleTickerProviderStateMixin {
  AnimationController? _motionController;

  @override
  void initState() {
    super.initState();
    if (widget.animate) {
      _motionController = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 2400),
      )..repeat();
    }
  }

  @override
  void dispose() {
    _motionController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_motionController == null) {
      return _buildBuddy(0.0);
    }
    return AnimatedBuilder(
      animation: _motionController!,
      builder: (context, _) => _buildBuddy(_motionController!.value),
    );
  }

  Widget _buildBuddy(double t) {
    final s = widget.size;
    final costume = widget.costumeId ?? 'classic';
    final waveAngle = widget.wave
        ? (widget.animate ? -0.8 + math.sin(t * math.pi * 4) * 0.25 : -0.8)
        : 0.5;
    final breathScale = widget.animate ? 1.0 + math.sin(t * math.pi * 2) * 0.025 : 1.0;

    return Transform.scale(
      scale: breathScale,
      child: SizedBox(
        width: s,
        height: s * 1.1,
        child: Stack(
          alignment: Alignment.center,
          clipBehavior: Clip.none,
          children: [
          // Superhero cape behind body
          if (costume == 'super_cape')
            Positioned(
              top: s * 0.38,
              child: Container(
                width: s * 0.86,
                height: s * 0.58,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0xFFFF5E7E), Color(0xFFD92B56)],
                  ),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(s * 0.2),
                    topRight: Radius.circular(s * 0.2),
                    bottomLeft: Radius.circular(s * 0.38),
                    bottomRight: Radius.circular(s * 0.38),
                  ),
                  border: Border.all(color: const Color(0xFFFFD86B), width: 2.5),
                ),
              ),
            ),

          // Rainbow arc behind
          Positioned(
            top: s * 0.02,
            child: CustomPaint(
              size: Size(s * 1.1, s * 0.7),
              painter: _RainbowArcPainter(),
            ),
          ),
          // Little clouds at rainbow ends
          Positioned(top: s * 0.42, left: -s * 0.02, child: _MiniCloud(size: s * 0.22)),
          Positioned(top: s * 0.42, right: -s * 0.02, child: _MiniCloud(size: s * 0.22)),

          // Body (rounded blob)
          Positioned(
            top: s * 0.28,
            child: Container(
              width: s * 0.72,
              height: s * 0.68,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFFFFF7FB), Color(0xFFFFE6F2), Color(0xFFFFD6EA)],
                ),
                borderRadius: BorderRadius.circular(s * 0.36),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFE88BB5).withValues(alpha: 0.45),
                    blurRadius: 0,
                    offset: Offset(0, s * 0.06),
                  ),
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.12),
                    blurRadius: 18,
                    offset: Offset(0, s * 0.1),
                  ),
                ],
                border: Border.all(color: Colors.white, width: s * 0.025),
              ),
            ),
          ),

          // Rosy cheeks
          Positioned(
            top: s * 0.6,
            left: s * 0.18,
            child: _Cheek(size: s * 0.11),
          ),
          Positioned(
            top: s * 0.6,
            right: s * 0.18,
            child: _Cheek(size: s * 0.11),
          ),

          // Eyes
          Positioned(
            top: s * 0.52,
            left: s * 0.32,
            child: _Eye(size: s * 0.11),
          ),
          Positioned(
            top: s * 0.52,
            right: s * 0.32,
            child: _Eye(size: s * 0.11),
          ),

          // Mouth
          Positioned(
            top: s * 0.64,
            child: widget.smiling
                ? Container(
                    width: s * 0.16,
                    height: s * 0.1,
                    decoration: const BoxDecoration(
                      color: Color(0xFF7A4A6A),
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(40),
                        bottomRight: Radius.circular(40),
                      ),
                    ),
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      child: Container(
                        width: s * 0.1,
                        height: s * 0.05,
                        decoration: const BoxDecoration(
                          color: Color(0xFFFF8FB7),
                          borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(20),
                            bottomRight: Radius.circular(20),
                          ),
                        ),
                      ),
                    ),
                  )
                : Container(
                    width: s * 0.1,
                    height: s * 0.04,
                    decoration: BoxDecoration(
                      border: Border.all(color: const Color(0xFF7A4A6A), width: 3),
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
          ),

          // Little feet
          Positioned(
            bottom: s * 0.02,
            left: s * 0.3,
            child: _Foot(size: s * 0.16),
          ),
          Positioned(
            bottom: s * 0.02,
            right: s * 0.3,
            child: _Foot(size: s * 0.16),
          ),

          // Arms
          Positioned(
            top: s * 0.62,
            left: s * 0.05,
            child: Transform.rotate(
              angle: -0.5,
              child: _Arm(size: s * 0.18),
            ),
          ),
          Positioned(
            top: s * 0.58,
            right: s * 0.02,
            child: Transform.rotate(
              angle: waveAngle,
              alignment: Alignment.bottomLeft,
              child: _Arm(size: s * 0.18),
            ),
          ),

          // Star badge on belly
          Positioned(
            top: s * 0.74,
            child: Container(
              width: s * 0.2,
              height: s * 0.2,
              decoration: BoxDecoration(
                color: costume == 'super_cape'
                    ? const Color(0xFFFFD86B)
                    : const Color(0xFFFFF3B0),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 3),
              ),
              child: Icon(
                costume == 'super_cape' ? Icons.bolt_rounded : Icons.auto_awesome,
                color: costume == 'super_cape' ? const Color(0xFFD92B56) : AppColors.orange,
                size: s * 0.12,
              ),
            ),
          ),

          // Cool shades over eyes
          if (costume == 'cool_shades')
            Positioned(
              top: s * 0.49,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: s * 0.18,
                    height: s * 0.12,
                    decoration: BoxDecoration(
                      color: const Color(0xFF2B1E40),
                      borderRadius: BorderRadius.circular(s * 0.05),
                      border: Border.all(color: const Color(0xFF7DD3FC), width: 2),
                    ),
                  ),
                  Container(
                    width: s * 0.07,
                    height: s * 0.03,
                    color: const Color(0xFF7DD3FC),
                  ),
                  Container(
                    width: s * 0.18,
                    height: s * 0.12,
                    decoration: BoxDecoration(
                      color: const Color(0xFF2B1E40),
                      borderRadius: BorderRadius.circular(s * 0.05),
                      border: Border.all(color: const Color(0xFF7DD3FC), width: 2),
                    ),
                  ),
                ],
              ),
            ),

          // Party hat
          if (costume == 'party_hat')
            Positioned(
              top: s * 0.07,
              child: SizedBox(
                width: s * 0.26,
                height: s * 0.26,
                child: CustomPaint(painter: _PartyHatPainter()),
              ),
            ),

          // Royal crown
          if (costume == 'royal_crown')
            Positioned(
              top: s * 0.11,
              child: SizedBox(
                width: s * 0.34,
                height: s * 0.2,
                child: CustomPaint(painter: _CrownPainter()),
              ),
            ),

          // Wizard hat
          if (costume == 'wizard_hat')
            Positioned(
              top: s * 0.04,
              child: SizedBox(
                width: s * 0.42,
                height: s * 0.28,
                child: CustomPaint(painter: _WizardHatPainter()),
              ),
            ),
        ],
      ),
    ),
    );
  }
}

class _Eye extends StatelessWidget {
  final double size;
  const _Eye({required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size * 1.15,
      decoration: const BoxDecoration(
        color: Color(0xFF4A3358),
        borderRadius: BorderRadius.all(Radius.circular(20)),
      ),
      child: Align(
        alignment: const Alignment(-0.3, -0.4),
        child: Container(
          width: size * 0.35,
          height: size * 0.35,
          decoration: const BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
          ),
        ),
      ),
    );
  }
}

class _Cheek extends StatelessWidget {
  final double size;
  const _Cheek({required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size * 0.6,
      decoration: BoxDecoration(
        color: const Color(0xFFFF9DC0).withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(size),
      ),
    );
  }
}

class _Arm extends StatelessWidget {
  final double size;
  const _Arm({required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size * 0.45,
      decoration: BoxDecoration(
        color: const Color(0xFFFFE6F2),
        borderRadius: BorderRadius.circular(size),
        border: Border.all(color: Colors.white, width: 2.5),
      ),
    );
  }
}

class _Foot extends StatelessWidget {
  final double size;
  const _Foot({required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size * 0.55,
      decoration: BoxDecoration(
        color: const Color(0xFFFFC9DE),
        borderRadius: BorderRadius.circular(size),
        border: Border.all(color: Colors.white, width: 2.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 4,
            offset: const Offset(0, 3),
          ),
        ],
      ),
    );
  }
}

class _MiniCloud extends StatelessWidget {
  final double size;
  const _MiniCloud({required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size * 0.6,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(size),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
    );
  }
}

class _RainbowArcPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final colors = [
      const Color(0xFFFF6B8A),
      const Color(0xFFFFB86B),
      const Color(0xFFFFF06A),
      const Color(0xFF7EE08A),
      const Color(0xFF7DD3FC),
      const Color(0xFFA78BFA),
    ];
    final stroke = size.width * 0.06;
    final rect = Rect.fromLTWH(
      stroke / 2,
      stroke / 2,
      size.width - stroke,
      (size.height - stroke) * 2,
    );

    for (int i = 0; i < colors.length; i++) {
      final inset = i * stroke * 0.7;
      final r = Rect.fromLTWH(
        rect.left + inset,
        rect.top + inset,
        rect.width - inset * 2,
        rect.height - inset * 2,
      );
      final paint = Paint()
        ..color = colors[i]
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke * 0.7
        ..strokeCap = StrokeCap.round;
      canvas.drawArc(r, math.pi, math.pi, false, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _PartyHatPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final cone = Path()
      ..moveTo(size.width * 0.5, size.height * 0.14)
      ..lineTo(size.width * 0.12, size.height * 0.94)
      ..lineTo(size.width * 0.88, size.height * 0.94)
      ..close();
    canvas.drawPath(cone, Paint()..color = const Color(0xFFFF6B9D));
    canvas.drawPath(
      cone,
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5,
    );
    // Stripes
    canvas.drawLine(
      Offset(size.width * 0.31, size.height * 0.54),
      Offset(size.width * 0.69, size.height * 0.54),
      Paint()
        ..color = const Color(0xFFFFE66D)
        ..strokeWidth = 4
        ..strokeCap = StrokeCap.round,
    );
    // Pom-pom
    canvas.drawCircle(
      Offset(size.width * 0.5, size.height * 0.12),
      size.width * 0.13,
      Paint()..color = const Color(0xFF7DD3FC),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _CrownPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(size.width * 0.1, size.height * 0.88)
      ..lineTo(size.width * 0.12, size.height * 0.25)
      ..lineTo(size.width * 0.32, size.height * 0.55)
      ..lineTo(size.width * 0.5, size.height * 0.12)
      ..lineTo(size.width * 0.68, size.height * 0.55)
      ..lineTo(size.width * 0.88, size.height * 0.25)
      ..lineTo(size.width * 0.9, size.height * 0.88)
      ..close();
    canvas.drawPath(path, Paint()..color = const Color(0xFFFFC83D));
    canvas.drawPath(
      path,
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5,
    );
    canvas.drawCircle(
      Offset(size.width * 0.5, size.height * 0.64),
      size.width * 0.08,
      Paint()..color = const Color(0xFFFF5E7E),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _WizardHatPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final cone = Path()
      ..moveTo(size.width * 0.52, size.height * 0.06)
      ..lineTo(size.width * 0.22, size.height * 0.78)
      ..lineTo(size.width * 0.8, size.height * 0.78)
      ..close();
    canvas.drawPath(cone, Paint()..color = const Color(0xFF6D4CC2));
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(size.width * 0.06, size.height * 0.74, size.width * 0.88, size.height * 0.18),
        const Radius.circular(12),
      ),
      Paint()..color = const Color(0xFF5638A6),
    );
    canvas.drawCircle(
      Offset(size.width * 0.5, size.height * 0.46),
      size.width * 0.07,
      Paint()..color = const Color(0xFFFFE66D),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

