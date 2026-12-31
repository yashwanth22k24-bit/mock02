import 'package:material_ui/material_ui.dart';
import '../models/emotion.dart';

/// A colorful character face that changes expression.
class EmotionCharacter extends StatelessWidget {
  final Emotion emotion;
  final double size;

  const EmotionCharacter({super.key, required this.emotion, this.size = 160});

  @override
  Widget build(BuildContext context) {
    final s = size;
    return SizedBox(
      width: s,
      height: s,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Outer glow
          Container(
            width: s,
            height: s,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: emotion.color.withValues(alpha: 0.25),
            ),
          ),
          // Face
          Container(
            width: s * 0.86,
            height: s * 0.86,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color.lerp(emotion.color, Colors.white, 0.35)!,
                  emotion.color,
                  emotion.darkColor.withValues(alpha: 0.9),
                ],
                stops: const [0.0, 0.55, 1.0],
              ),
              border: Border.all(color: Colors.white, width: s * 0.035),
              boxShadow: [
                BoxShadow(
                  color: emotion.darkColor.withValues(alpha: 0.45),
                  blurRadius: 0,
                  offset: Offset(0, s * 0.05),
                ),
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.12),
                  blurRadius: 18,
                  offset: Offset(0, s * 0.08),
                ),
              ],
            ),
          ),
          // Highlight
          Positioned(
            top: s * 0.16,
            left: s * 0.25,
            child: Container(
              width: s * 0.22,
              height: s * 0.12,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.55),
                borderRadius: BorderRadius.circular(s),
              ),
            ),
          ),
          // Face features
          _buildFace(s),
          // Cheeks for certain emotions
          if (_showCheeks) ...[
            Positioned(left: s * 0.18, top: s * 0.56, child: _cheek(s)),
            Positioned(right: s * 0.18, top: s * 0.56, child: _cheek(s)),
          ],
        ],
      ),
    );
  }

  bool get _showCheeks =>
      ['happy', 'excited', 'loved', 'silly', 'shy', 'proud'].contains(emotion.expression);

  Widget _cheek(double s) {
    return Container(
      width: s * 0.13,
      height: s * 0.08,
      decoration: BoxDecoration(
        color: const Color(0xFFFF9DC0).withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(s),
      ),
    );
  }

  Widget _buildFace(double s) {
    switch (emotion.expression) {
      case 'happy':
        return _FaceLayout(s: s, leftEye: _HappyEye(s: s), rightEye: _HappyEye(s: s), mouth: _SmileMouth(s: s));
      case 'sad':
        return _FaceLayout(
          s: s,
          leftEye: _SadEye(s: s),
          rightEye: _SadEye(s: s),
          mouth: _FrownMouth(s: s),
          extra: Positioned(top: s * 0.58, left: s * 0.32, child: _Tear(s: s * 0.07)),
        );
      case 'angry':
        return _FaceLayout(
          s: s,
          leftEye: _AngryEye(s: s, flip: false),
          rightEye: _AngryEye(s: s, flip: true),
          mouth: _AngryMouth(s: s),
        );
      case 'scared':
        return _FaceLayout(
          s: s,
          leftEye: _ScaredEye(s: s),
          rightEye: _ScaredEye(s: s),
          mouth: _OMouth(s: s, width: 0.16, height: 0.14),
        );
      case 'surprised':
        return _FaceLayout(
          s: s,
          leftEye: _RoundEye(s: s, big: true),
          rightEye: _RoundEye(s: s, big: true),
          mouth: _OMouth(s: s, width: 0.14, height: 0.16),
          browRaise: true,
        );
      case 'excited':
        return _FaceLayout(
          s: s,
          leftEye: _StarEye(s: s),
          rightEye: _StarEye(s: s),
          mouth: _BigSmileMouth(s: s),
        );
      case 'calm':
        return _FaceLayout(
          s: s,
          leftEye: _ClosedEye(s: s),
          rightEye: _ClosedEye(s: s),
          mouth: _GentleSmile(s: s),
        );
      case 'silly':
        return _FaceLayout(
          s: s,
          leftEye: _WinkEye(s: s),
          rightEye: _RoundEye(s: s, big: false),
          mouth: _TongueMouth(s: s),
        );
      case 'proud':
        return _FaceLayout(
          s: s,
          leftEye: _ProudEye(s: s),
          rightEye: _ProudEye(s: s),
          mouth: _SmileMouth(s: s),
        );
      case 'shy':
        return _FaceLayout(
          s: s,
          leftEye: _ShyEye(s: s, left: true),
          rightEye: _ShyEye(s: s, left: false),
          mouth: _SmallSmile(s: s),
        );
      case 'confused':
        return _FaceLayout(
          s: s,
          leftEye: _RoundEye(s: s, big: false),
          rightEye: _RaisedEye(s: s),
          mouth: _WavyMouth(s: s),
        );
      case 'loved':
        return _FaceLayout(
          s: s,
          leftEye: _HeartEye(s: s),
          rightEye: _HeartEye(s: s),
          mouth: _SmileMouth(s: s),
        );
      default:
        return _FaceLayout(
          s: s,
          leftEye: _RoundEye(s: s, big: false),
          rightEye: _RoundEye(s: s, big: false),
          mouth: _SmileMouth(s: s),
        );
    }
  }
}

class _FaceLayout extends StatelessWidget {
  final double s;
  final Widget leftEye;
  final Widget rightEye;
  final Widget mouth;
  final Widget? extra;
  final bool browRaise;
  const _FaceLayout({
    required this.s,
    required this.leftEye,
    required this.rightEye,
    required this.mouth,
    this.extra,
    this.browRaise = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: s,
      height: s,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(top: s * 0.40, left: s * 0.27, child: leftEye),
          Positioned(top: s * 0.40, right: s * 0.27, child: rightEye),
          Positioned(top: s * 0.62, child: mouth),
          ?extra,
        ],
      ),
    );
  }
}

// --- Eyes ---
class _RoundEye extends StatelessWidget {
  final double s;
  final bool big;
  const _RoundEye({required this.s, required this.big});

  @override
  Widget build(BuildContext context) {
    final d = s * (big ? 0.14 : 0.11);
    return Container(
      width: d,
      height: d * 1.1,
      decoration: const BoxDecoration(color: Color(0xFF3D2C3E), borderRadius: BorderRadius.all(Radius.circular(20))),
      child: Align(
        alignment: const Alignment(-0.3, -0.35),
        child: Container(width: d * 0.35, height: d * 0.35, decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle)),
      ),
    );
  }
}

class _HappyEye extends StatelessWidget {
  final double s;
  const _HappyEye({required this.s});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: s * 0.14,
      height: s * 0.1,
      child: CustomPaint(painter: _ArcPainter(color: const Color(0xFF3D2C3E), stroke: s * 0.022)),
    );
  }
}

class _SadEye extends StatelessWidget {
  final double s;
  const _SadEye({required this.s});

  @override
  Widget build(BuildContext context) {
    final d = s * 0.11;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(width: d * 1.2, height: s * 0.018, decoration: BoxDecoration(color: const Color(0xFF3D2C3E), borderRadius: BorderRadius.circular(4))),
        const SizedBox(height: 3),
        Container(
          width: d,
          height: d * 1.05,
          decoration: const BoxDecoration(color: Color(0xFF3D2C3E), borderRadius: BorderRadius.all(Radius.circular(20))),
          child: Align(
            alignment: const Alignment(-0.2, -0.2),
            child: Container(width: d * 0.35, height: d * 0.35, decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle)),
          ),
        ),
      ],
    );
  }
}

class _AngryEye extends StatelessWidget {
  final double s;
  final bool flip;
  const _AngryEye({required this.s, required this.flip});

  @override
  Widget build(BuildContext context) {
    final d = s * 0.11;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Transform.rotate(
          angle: flip ? -0.35 : 0.35,
          child: Container(width: d * 1.4, height: s * 0.028, decoration: BoxDecoration(color: const Color(0xFF3D2C3E), borderRadius: BorderRadius.circular(4))),
        ),
        const SizedBox(height: 4),
        Container(
          width: d,
          height: d * 0.9,
          decoration: const BoxDecoration(color: Color(0xFF3D2C3E), borderRadius: BorderRadius.all(Radius.circular(20))),
          child: Align(
            alignment: const Alignment(0, -0.2),
            child: Container(width: d * 0.32, height: d * 0.32, decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle)),
          ),
        ),
      ],
    );
  }
}

class _ScaredEye extends StatelessWidget {
  final double s;
  const _ScaredEye({required this.s});
  @override
  Widget build(BuildContext context) {
    final d = s * 0.15;
    return Container(
      width: d,
      height: d,
      decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, border: Border.all(color: const Color(0xFF3D2C3E), width: 2.5)),
      child: Center(
        child: Container(width: d * 0.45, height: d * 0.45, decoration: const BoxDecoration(color: Color(0xFF3D2C3E), shape: BoxShape.circle)),
      ),
    );
  }
}

class _StarEye extends StatelessWidget {
  final double s;
  const _StarEye({required this.s});
  @override
  Widget build(BuildContext context) {
    return Icon(Icons.star_rounded, color: const Color(0xFFFF6FA5), size: s * 0.16);
  }
}

class _ClosedEye extends StatelessWidget {
  final double s;
  const _ClosedEye({required this.s});
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: s * 0.14,
      height: s * 0.08,
      child: CustomPaint(painter: _ArcPainter(color: const Color(0xFF3D2C3E), stroke: s * 0.022)),
    );
  }
}

class _WinkEye extends StatelessWidget {
  final double s;
  const _WinkEye({required this.s});
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: s * 0.14,
      height: s * 0.08,
      child: CustomPaint(painter: _ArcPainter(color: const Color(0xFF3D2C3E), stroke: s * 0.022)),
    );
  }
}

class _ProudEye extends StatelessWidget {
  final double s;
  const _ProudEye({required this.s});
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: s * 0.14,
      height: s * 0.08,
      child: CustomPaint(painter: _ArcPainter(color: const Color(0xFF3D2C3E), stroke: s * 0.022, flip: true)),
    );
  }
}

class _ShyEye extends StatelessWidget {
  final double s;
  final bool left;
  const _ShyEye({required this.s, required this.left});
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: s * 0.13,
      height: s * 0.08,
      child: CustomPaint(painter: _ArcPainter(color: const Color(0xFF3D2C3E), stroke: s * 0.022)),
    );
  }
}

class _RaisedEye extends StatelessWidget {
  final double s;
  const _RaisedEye({required this.s});
  @override
  Widget build(BuildContext context) {
    final d = s * 0.11;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(width: d * 1.3, height: s * 0.02, margin: const EdgeInsets.only(bottom: 6), decoration: BoxDecoration(color: const Color(0xFF3D2C3E), borderRadius: BorderRadius.circular(4))),
        Container(
          width: d,
          height: d * 1.1,
          decoration: const BoxDecoration(color: Color(0xFF3D2C3E), borderRadius: BorderRadius.all(Radius.circular(20))),
          child: Align(
            alignment: const Alignment(-0.2, -0.3),
            child: Container(width: d * 0.35, height: d * 0.35, decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle)),
          ),
        ),
      ],
    );
  }
}

class _HeartEye extends StatelessWidget {
  final double s;
  const _HeartEye({required this.s});
  @override
  Widget build(BuildContext context) {
    return Icon(Icons.favorite, color: const Color(0xFFFF4F8B), size: s * 0.15);
  }
}

// --- Mouths ---
class _SmileMouth extends StatelessWidget {
  final double s;
  const _SmileMouth({required this.s});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: s * 0.26,
      height: s * 0.14,
      decoration: const BoxDecoration(
        color: Color(0xFF5A3A4A),
        borderRadius: BorderRadius.only(bottomLeft: Radius.circular(40), bottomRight: Radius.circular(40)),
      ),
      child: Align(
        alignment: Alignment.bottomCenter,
        child: Container(
          width: s * 0.16,
          height: s * 0.07,
          decoration: const BoxDecoration(color: Color(0xFFFF8FB7), borderRadius: BorderRadius.only(bottomLeft: Radius.circular(20), bottomRight: Radius.circular(20))),
        ),
      ),
    );
  }
}

class _BigSmileMouth extends StatelessWidget {
  final double s;
  const _BigSmileMouth({required this.s});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: s * 0.3,
      height: s * 0.18,
      decoration: const BoxDecoration(
        color: Color(0xFF5A3A4A),
        borderRadius: BorderRadius.only(bottomLeft: Radius.circular(50), bottomRight: Radius.circular(50)),
      ),
      child: Align(
        alignment: Alignment.bottomCenter,
        child: Container(
          width: s * 0.18,
          height: s * 0.09,
          decoration: const BoxDecoration(color: Color(0xFFFF8FB7), borderRadius: BorderRadius.only(bottomLeft: Radius.circular(24), bottomRight: Radius.circular(24))),
        ),
      ),
    );
  }
}

class _FrownMouth extends StatelessWidget {
  final double s;
  const _FrownMouth({required this.s});
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: s * 0.2,
      height: s * 0.1,
      child: CustomPaint(painter: _FrownPainter()),
    );
  }
}

class _AngryMouth extends StatelessWidget {
  final double s;
  const _AngryMouth({required this.s});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: s * 0.2,
      height: s * 0.07,
      decoration: BoxDecoration(
        color: const Color(0xFF5A3A4A),
        borderRadius: BorderRadius.circular(8),
      ),
    );
  }
}

class _OMouth extends StatelessWidget {
  final double s;
  final double width;
  final double height;
  const _OMouth({required this.s, required this.width, required this.height});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: s * width,
      height: s * height,
      decoration: BoxDecoration(
        color: const Color(0xFF5A3A4A),
        borderRadius: BorderRadius.circular(s),
        border: Border.all(color: const Color(0xFF7A4A5A), width: 2),
      ),
    );
  }
}

class _GentleSmile extends StatelessWidget {
  final double s;
  const _GentleSmile({required this.s});
  @override
  Widget build(BuildContext context) {
    return SizedBox(width: s * 0.2, height: s * 0.08, child: CustomPaint(painter: _ArcPainter(color: const Color(0xFF5A3A4A), stroke: s * 0.02, flip: true)));
  }
}

class _SmallSmile extends StatelessWidget {
  final double s;
  const _SmallSmile({required this.s});
  @override
  Widget build(BuildContext context) {
    return SizedBox(width: s * 0.14, height: s * 0.07, child: CustomPaint(painter: _ArcPainter(color: const Color(0xFF5A3A4A), stroke: s * 0.018, flip: true)));
  }
}

class _TongueMouth extends StatelessWidget {
  final double s;
  const _TongueMouth({required this.s});
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: s * 0.28,
      height: s * 0.18,
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          Container(
            width: s * 0.26,
            height: s * 0.12,
            decoration: const BoxDecoration(
              color: Color(0xFF5A3A4A),
              borderRadius: BorderRadius.only(bottomLeft: Radius.circular(40), bottomRight: Radius.circular(40)),
            ),
          ),
          Positioned(
            top: s * 0.07,
            left: s * 0.1,
            child: Container(
              width: s * 0.09,
              height: s * 0.1,
              decoration: BoxDecoration(
                color: const Color(0xFFFF7FAF),
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _WavyMouth extends StatelessWidget {
  final double s;
  const _WavyMouth({required this.s});
  @override
  Widget build(BuildContext context) {
    return SizedBox(width: s * 0.22, height: s * 0.08, child: CustomPaint(painter: _WavyPainter()));
  }
}

class _Tear extends StatelessWidget {
  final double s;
  const _Tear({required this.s});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: s,
      height: s * 1.4,
      decoration: const BoxDecoration(
        color: Color(0xFF7DD3FC),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
          bottomLeft: Radius.circular(20),
          bottomRight: Radius.circular(4),
        ),
      ),
    );
  }
}

// --- Painters ---
class _ArcPainter extends CustomPainter {
  final Color color;
  final double stroke;
  final bool flip; // false = smile (arc up), true = frown-like downward? we'll control by sweep
  _ArcPainter({required this.color, required this.stroke, this.flip = false});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;
    final rect = Rect.fromLTWH(0, 0, size.width, size.height * 2);
    if (flip) {
      // upward curve (gentle smile)
      canvas.drawArc(Rect.fromLTWH(0, -size.height, size.width, size.height * 2), 0.2, 3.14159 - 0.4, false, paint);
    } else {
      // happy eyes arc
      canvas.drawArc(rect, 3.54159, 2.34159, false, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _FrownPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF5A3A4A)
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.height * 0.28
      ..strokeCap = StrokeCap.round;
    final path = Path()
      ..moveTo(0, size.height)
      ..quadraticBezierTo(size.width / 2, 0, size.width, size.height);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _WavyPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF5A3A4A)
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.height * 0.28
      ..strokeCap = StrokeCap.round;
    final path = Path()
      ..moveTo(0, size.height * 0.6)
      ..quadraticBezierTo(size.width * 0.25, 0, size.width * 0.5, size.height * 0.5)
      ..quadraticBezierTo(size.width * 0.75, size.height, size.width, size.height * 0.4);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

