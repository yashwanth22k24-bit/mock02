import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';

/// Draws a "realistic" stylized scene background (no image assets) per scene type.
class StorySceneBackground extends StatelessWidget {
  final String sceneType;
  final Widget child;
  const StorySceneBackground({super.key, required this.sceneType, required this.child});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(28),
      child: SizedBox(
        height: 320,
        width: double.infinity,
        child: Stack(
          fit: StackFit.expand,
          children: [
            CustomPaint(painter: _ScenePainter(sceneType)),
            child,
          ],
        ),
      ),
    );
  }
}

class _ScenePainter extends CustomPainter {
  final String type;
  _ScenePainter(this.type);

  @override
  void paint(Canvas canvas, Size size) {
    switch (type) {
      case 'park':
        _paintPark(canvas, size);
        break;
      case 'sunset':
        _paintSunset(canvas, size);
        break;
      case 'playroom':
        _paintPlayroom(canvas, size);
        break;
      case 'bedroom':
        _paintBedroom(canvas, size);
        break;
      case 'backyard':
        _paintBackyard(canvas, size);
        break;
      case 'carnival':
        _paintCarnival(canvas, size);
        break;
      case 'lake':
        _paintLake(canvas, size);
        break;
      case 'artroom':
        _paintArtRoom(canvas, size);
        break;
      case 'home':
        _paintHome(canvas, size);
        break;
      default:
        _paintPark(canvas, size);
    }
  }

  void _sky(Canvas canvas, Size size, List<Color> colors) {
    final paint = Paint()
      ..shader = LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: colors)
          .createShader(Offset.zero & size);
    canvas.drawRect(Offset.zero & size, paint);
  }

  void _sun(Canvas canvas, Offset center, double r, Color color) {
    canvas.drawCircle(center, r * 1.6, Paint()..color = color.withValues(alpha: 0.2));
    canvas.drawCircle(center, r * 1.2, Paint()..color = color.withValues(alpha: 0.25));
    canvas.drawCircle(center, r, Paint()..color = color);
  }

  void _cloud(Canvas canvas, Offset o, double scale) {
    final p = Paint()..color = Colors.white.withValues(alpha: 0.88);
    canvas.drawCircle(o + Offset(0, 10 * scale), 18 * scale, p);
    canvas.drawCircle(o + Offset(22 * scale, 2 * scale), 22 * scale, p);
    canvas.drawCircle(o + Offset(48 * scale, 6 * scale), 18 * scale, p);
    canvas.drawCircle(o + Offset(26 * scale, 16 * scale), 20 * scale, p);
  }

  void _hills(Canvas canvas, Size size, Color back, Color front, double h1, double h2) {
    final p1 = Path()
      ..moveTo(0, size.height * h1)
      ..quadraticBezierTo(size.width * 0.3, size.height * (h1 - 0.18), size.width * 0.6, size.height * (h1 - 0.05))
      ..quadraticBezierTo(size.width * 0.85, size.height * (h1 + 0.05), size.width, size.height * (h1 - 0.08))
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(p1, Paint()..color = back);
    final p2 = Path()
      ..moveTo(0, size.height * h2)
      ..quadraticBezierTo(size.width * 0.25, size.height * (h2 - 0.1), size.width * 0.5, size.height * (h2 - 0.02))
      ..quadraticBezierTo(size.width * 0.8, size.height * (h2 + 0.06), size.width, size.height * (h2 - 0.05))
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(p2, Paint()..color = front);
  }

  void _tree(Canvas canvas, Offset base, double h, Color leaf, Color trunk) {
    canvas.drawRect(Rect.fromCenter(center: base + Offset(0, -h * 0.15), width: h * 0.18, height: h * 0.35),
        Paint()..color = trunk);
    for (final off in [Offset(0, -h * 0.55), Offset(-h * 0.2, -h * 0.35), Offset(h * 0.2, -h * 0.35)]) {
      canvas.drawCircle(base + off, h * 0.28, Paint()..color = leaf);
    }
    canvas.drawCircle(base + Offset(0, -h * 0.42), h * 0.26, Paint()..color = Color.lerp(leaf, Colors.white, 0.12)!);
  }

  void _flowers(Canvas canvas, Size size, double y) {
    final rnd = math.Random(7);
    final colors = [const Color(0xFFFF7BAC), const Color(0xFFFFD966), const Color(0xFFFF9F80), Colors.white];
    for (int i = 0; i < 14; i++) {
      final x = rnd.nextDouble() * size.width;
      final dy = y + rnd.nextDouble() * (size.height - y - 10);
      final c = colors[i % colors.length];
      for (int p = 0; p < 5; p++) {
        final a = p * math.pi * 2 / 5;
        canvas.drawCircle(Offset(x + math.cos(a) * 4, dy + math.sin(a) * 4), 3, Paint()..color = c);
      }
      canvas.drawCircle(Offset(x, dy), 2, Paint()..color = const Color(0xFFFFE082));
    }
  }

  void _ground(Canvas canvas, Size size, Color color, double from) {
    canvas.drawRect(Rect.fromLTWH(0, size.height * from, size.width, size.height * (1 - from)), Paint()..color = color);
  }

  void _paintPark(Canvas canvas, Size size) {
    _sky(canvas, size, const [Color(0xFF8EDBFF), Color(0xFFBEEBFF), Color(0xFFFFF2C9)]);
    _sun(canvas, Offset(size.width * 0.82, size.height * 0.22), 28, const Color(0xFFFFD966));
    _cloud(canvas, Offset(size.width * 0.05, size.height * 0.12), 1.0);
    _cloud(canvas, Offset(size.width * 0.55, size.height * 0.08), 0.8);
    _hills(canvas, size, const Color(0xFF8DDC8A), const Color(0xFF66C96F), 0.58, 0.72);
    _tree(canvas, Offset(size.width * 0.15, size.height * 0.75), 110, const Color(0xFF4CAF6A), const Color(0xFF8B5A3C));
    _tree(canvas, Offset(size.width * 0.85, size.height * 0.72), 90, const Color(0xFF66BB6A), const Color(0xFF8B5A3C));
    _flowers(canvas, size, size.height * 0.78);
    // picnic blanket
    final bx = size.width * 0.45;
    final by = size.height * 0.8;
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(bx, by), width: 110, height: 46), const Radius.circular(6)),
        Paint()..color = const Color(0xFFFF7B7B));
    for (int i = 0; i < 5; i++) {
      canvas.drawRect(Rect.fromLTWH(bx - 55 + i * 22, by - 23, 11, 46), Paint()..color = Colors.white.withValues(alpha: 0.5));
    }
  }

  void _paintSunset(Canvas canvas, Size size) {
    _sky(canvas, size, const [Color(0xFF6B8DD6), Color(0xFFFFB39B), Color(0xFFFFD59E), Color(0xFFFFF1C1)]);
    _sun(canvas, Offset(size.width * 0.5, size.height * 0.42), 30, const Color(0xFFFFB86B));
    _cloud(canvas, Offset(size.width * 0.1, size.height * 0.18), 0.9);
    _cloud(canvas, Offset(size.width * 0.6, size.height * 0.14), 0.7);
    _hills(canvas, size, const Color(0xFF8BA07A), const Color(0xFF6E8B63), 0.6, 0.74);
    // path
    final path = Path()
      ..moveTo(size.width * 0.45, size.height)
      ..quadraticBezierTo(size.width * 0.5, size.height * 0.85, size.width * 0.52, size.height * 0.72)
      ..lineTo(size.width * 0.58, size.height * 0.72)
      ..quadraticBezierTo(size.width * 0.56, size.height * 0.85, size.width * 0.62, size.height)
      ..close();
    canvas.drawPath(path, Paint()..color = const Color(0xFFE8D5A8));
    _tree(canvas, Offset(size.width * 0.18, size.height * 0.78), 90, const Color(0xFF6A8F5E), const Color(0xFF7A5A42));
  }

  void _paintPlayroom(Canvas canvas, Size size) {
    _sky(canvas, size, const [Color(0xFFFFF7E6), Color(0xFFFFF0CC)]);
    // floor
    _ground(canvas, size, const Color(0xFFF2D7A6), 0.68);
    canvas.drawRect(Rect.fromLTWH(0, size.height * 0.68, size.width, 6), Paint()..color = const Color(0xFFE8C98A));
    // window
    final wRect = RRect.fromRectAndRadius(Rect.fromLTWH(size.width * 0.65, size.height * 0.12, 90, 90), const Radius.circular(8));
    canvas.drawRRect(wRect, Paint()..color = const Color(0xFFBEEBFF));
    canvas.drawRRect(wRect, Paint()..style = PaintingStyle.stroke..color = Colors.white..strokeWidth = 6);
    canvas.drawLine(Offset(size.width * 0.65 + 45, size.height * 0.12), Offset(size.width * 0.65 + 45, size.height * 0.12 + 90), Paint()..color = Colors.white..strokeWidth = 4);
    canvas.drawLine(Offset(size.width * 0.65, size.height * 0.12 + 45), Offset(size.width * 0.65 + 90, size.height * 0.12 + 45), Paint()..color = Colors.white..strokeWidth = 4);
    // rug
    canvas.drawOval(Rect.fromCenter(center: Offset(size.width * 0.5, size.height * 0.84), width: 220, height: 60), Paint()..color = const Color(0xFFFFCFE2));
    canvas.drawOval(Rect.fromCenter(center: Offset(size.width * 0.5, size.height * 0.84), width: 160, height: 40), Paint()..color = const Color(0xFFFFF0F6));
    // blocks
    _block(canvas, Offset(size.width * 0.18, size.height * 0.62), const Color(0xFFFF7B7B));
    _block(canvas, Offset(size.width * 0.26, size.height * 0.62), const Color(0xFF7DD3FC));
    _block(canvas, Offset(size.width * 0.22, size.height * 0.52), const Color(0xFFFFD966));
    // shelf
    canvas.drawRect(Rect.fromLTWH(size.width * 0.08, size.height * 0.35, 100, 8), Paint()..color = const Color(0xFFD7A86E));
    canvas.drawCircle(Offset(size.width * 0.12, size.height * 0.3), 10, Paint()..color = const Color(0xFFA78BFA));
    canvas.drawCircle(Offset(size.width * 0.2, size.height * 0.31), 8, Paint()..color = const Color(0xFF7EE08A));
  }

  void _block(Canvas canvas, Offset o, Color c) {
    final r = RRect.fromRectAndRadius(Rect.fromLTWH(o.dx, o.dy, 30, 30), const Radius.circular(4));
    canvas.drawRRect(r, Paint()..color = c);
    canvas.drawRRect(r, Paint()..style = PaintingStyle.stroke..color = Colors.white.withValues(alpha: 0.6)..strokeWidth = 2);
  }

  void _paintBedroom(Canvas canvas, Size size) {
    _sky(canvas, size, const [Color(0xFF2C2F5C), Color(0xFF4A4E8A), Color(0xFF6B6FAF)]);
    // stars
    final rnd = math.Random(3);
    for (int i = 0; i < 30; i++) {
      canvas.drawCircle(Offset(rnd.nextDouble() * size.width, rnd.nextDouble() * size.height * 0.55), rnd.nextDouble() * 2 + 1,
          Paint()..color = Colors.white.withValues(alpha: 0.8));
    }
    // moon
    canvas.drawCircle(Offset(size.width * 0.8, size.height * 0.2), 26, Paint()..color = const Color(0xFFFFF6BF));
    canvas.drawCircle(Offset(size.width * 0.83, size.height * 0.18), 22, Paint()..color = const Color(0xFF3A3E7A));
    // window frame
    final wr = RRect.fromRectAndRadius(Rect.fromLTWH(size.width * 0.68, size.height * 0.1, 100, 100), const Radius.circular(8));
    canvas.drawRRect(wr, Paint()..style = PaintingStyle.stroke..color = const Color(0xFFB0B6E6)..strokeWidth = 5);
    // floor
    _ground(canvas, size, const Color(0xFF5A5E9A), 0.72);
    // bed
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(size.width * 0.1, size.height * 0.68, 200, 50), const Radius.circular(10)), Paint()..color = const Color(0xFF7E83C9));
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(size.width * 0.1, size.height * 0.6, 200, 30), const Radius.circular(10)), Paint()..color = const Color(0xFFA5A9E6));
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(size.width * 0.12, size.height * 0.56, 45, 28), const Radius.circular(8)), Paint()..color = const Color(0xFFFFF3C4));
    // nightstand
    canvas.drawRect(Rect.fromLTWH(size.width * 0.68, size.height * 0.66, 50, 40), Paint()..color = const Color(0xFF8B7BAA));
  }

  void _paintBackyard(Canvas canvas, Size size) {
    _sky(canvas, size, const [Color(0xFF9ADFFF), Color(0xFFCFF1FF), Color(0xFFFFF5D6)]);
    _sun(canvas, Offset(size.width * 0.18, size.height * 0.2), 24, const Color(0xFFFFD966));
    _cloud(canvas, Offset(size.width * 0.55, size.height * 0.1), 0.9);
    _hills(canvas, size, const Color(0xFF9BE09A), const Color(0xFF73C97A), 0.6, 0.74);
    // fence
    final fenceY = size.height * 0.62;
    for (int i = 0; i < 12; i++) {
      final x = i * (size.width / 11);
      canvas.drawRect(Rect.fromLTWH(x - 8, fenceY, 16, 50), Paint()..color = const Color(0xFFF6E7C8));
      final post = Path()..moveTo(x - 8, fenceY)..lineTo(x, fenceY - 12)..lineTo(x + 8, fenceY)..close();
      canvas.drawPath(post, Paint()..color = const Color(0xFFF6E7C8));
    }
    canvas.drawRect(Rect.fromLTWH(0, fenceY + 12, size.width, 6), Paint()..color = const Color(0xFFEEDCA8));
    canvas.drawRect(Rect.fromLTWH(0, fenceY + 30, size.width, 6), Paint()..color = const Color(0xFFEEDCA8));
    _tree(canvas, Offset(size.width * 0.82, size.height * 0.76), 100, const Color(0xFF5FBF72), const Color(0xFF8B5A3C));
    _flowers(canvas, size, size.height * 0.8);
    // gift box
    canvas.drawRect(Rect.fromLTWH(size.width * 0.42, size.height * 0.7, 60, 45), Paint()..color = const Color(0xFFFF8FB1));
    canvas.drawRect(Rect.fromLTWH(size.width * 0.42 + 25, size.height * 0.7, 10, 45), Paint()..color = const Color(0xFFFFD966));
    canvas.drawRect(Rect.fromLTWH(size.width * 0.42, size.height * 0.7 + 18, 60, 10), Paint()..color = const Color(0xFFFFD966));
  }

  void _paintCarnival(Canvas canvas, Size size) {
    _sky(canvas, size, const [Color(0xFF87CEFA), Color(0xFFBFE9FF), Color(0xFFFFF2C2)]);
    _sun(canvas, Offset(size.width * 0.15, size.height * 0.18), 24, const Color(0xFFFFD966));
    _cloud(canvas, Offset(size.width * 0.6, size.height * 0.12), 0.8);
    _ground(canvas, size, const Color(0xFFBFE7A8), 0.7);
    // tent
    final tentBase = size.height * 0.72;
    canvas.drawRect(Rect.fromLTWH(size.width * 0.35, tentBase - 60, 10, 60), Paint()..color = const Color(0xFFEEDCC0));
    canvas.drawRect(Rect.fromLTWH(size.width * 0.65, tentBase - 60, 10, 60), Paint()..color = const Color(0xFFEEDCC0));
    final tent = Path()..moveTo(size.width * 0.28, tentBase - 60)..lineTo(size.width * 0.5, tentBase - 130)..lineTo(size.width * 0.72, tentBase - 60)..close();
    canvas.drawPath(tent, Paint()..color = const Color(0xFFFF7B8A));
    for (int i = 0; i < 4; i++) {
      final t = Path()
        ..moveTo(size.width * (0.28 + i * 0.11), tentBase - 60)
        ..lineTo(size.width * (0.335 + i * 0.11), tentBase - 60)
        ..lineTo(size.width * 0.5, tentBase - 130)
        ..close();
      if (i.isEven) canvas.drawPath(t, Paint()..color = Colors.white.withValues(alpha: 0.7));
    }
    canvas.drawRect(Rect.fromLTWH(size.width * 0.33, tentBase - 60, size.width * 0.34, 60), Paint()..color = const Color(0xFFFFF3D6));
    // flags
    for (int i = 0; i < 8; i++) {
      final x = size.width * 0.1 + i * 30.0;
      canvas.drawLine(Offset(size.width * 0.1, size.height * 0.2), Offset(size.width * 0.9, size.height * 0.28), Paint()..color = const Color(0xFFCCBBAA)..strokeWidth = 2);
      final flag = Path()..moveTo(x, size.height * 0.2 + i * 2.4)..lineTo(x + 18, size.height * 0.22 + i * 2.4)..lineTo(x, size.height * 0.26 + i * 2.4)..close();
      final colors = [const Color(0xFFFF7B7B), const Color(0xFFFFD966), const Color(0xFF7DD3FC), const Color(0xFF7EE08A)];
      canvas.drawPath(flag, Paint()..color = colors[i % colors.length]);
    }
    // balloons
    _balloon(canvas, Offset(size.width * 0.78, size.height * 0.45), const Color(0xFFFF6FA5));
    _balloon(canvas, Offset(size.width * 0.84, size.height * 0.5), const Color(0xFF7DD3FC));
  }

  void _balloon(Canvas canvas, Offset o, Color c) {
    canvas.drawLine(o, o + const Offset(0, 40), Paint()..color = Colors.white70..strokeWidth = 1.5);
    canvas.drawOval(Rect.fromCenter(center: o, width: 26, height: 32), Paint()..color = c);
    canvas.drawCircle(o + const Offset(-5, -6), 4, Paint()..color = Colors.white.withValues(alpha: 0.6));
  }

  void _paintLake(Canvas canvas, Size size) {
    _sky(canvas, size, const [Color(0xFFFBC2A9), Color(0xFFF9D7C2), Color(0xFFBFE3F2), Color(0xFFA9D7EA)]);
    _sun(canvas, Offset(size.width * 0.72, size.height * 0.32), 26, const Color(0xFFFFC98B));
    _cloud(canvas, Offset(size.width * 0.1, size.height * 0.1), 0.8);
    // distant hills
    _hills(canvas, size, const Color(0xFF9CC7B0), const Color(0xFF7FB29A), 0.5, 0.58);
    // lake
    canvas.drawRect(Rect.fromLTWH(0, size.height * 0.6, size.width, size.height * 0.4), Paint()..color = const Color(0xFF8ED3E8));
    for (double y = size.height * 0.68; y < size.height; y += 14) {
      canvas.drawLine(Offset(size.width * 0.2, y), Offset(size.width * 0.8, y),
          Paint()..color = Colors.white.withValues(alpha: 0.25)..strokeWidth = 2);
    }
    // reeds
    for (final x in [size.width * 0.1, size.width * 0.14, size.width * 0.86, size.width * 0.9]) {
      canvas.drawLine(Offset(x, size.height * 0.8), Offset(x - 4, size.height * 0.58), Paint()..color = const Color(0xFF6A9A6A)..strokeWidth = 3);
    }
  }

  void _paintArtRoom(Canvas canvas, Size size) {
    _sky(canvas, size, const [Color(0xFFFFFBF2), Color(0xFFFFF3D9)]);
    _ground(canvas, size, const Color(0xFFF0DCC0), 0.72);
    canvas.drawRect(Rect.fromLTWH(0, size.height * 0.72, size.width, 6), Paint()..color = const Color(0xFFE2C9A8));
    // window
    final wRect = RRect.fromRectAndRadius(Rect.fromLTWH(size.width * 0.08, size.height * 0.12, 90, 90), const Radius.circular(8));
    canvas.drawRRect(wRect, Paint()..color = const Color(0xFFBEEBFF));
    canvas.drawRRect(wRect, Paint()..style = PaintingStyle.stroke..color = Colors.white..strokeWidth = 6);
    // easel
    canvas.drawLine(Offset(size.width * 0.68, size.height * 0.75), Offset(size.width * 0.74, size.height * 0.35), Paint()..color = const Color(0xFFC89B6D)..strokeWidth = 6);
    canvas.drawLine(Offset(size.width * 0.86, size.height * 0.75), Offset(size.width * 0.8, size.height * 0.35), Paint()..color = const Color(0xFFC89B6D)..strokeWidth = 6);
    canvas.drawRect(Rect.fromLTWH(size.width * 0.66, size.height * 0.32, 80, 70), Paint()..color = Colors.white);
    canvas.drawRect(Rect.fromLTWH(size.width * 0.66, size.height * 0.32, 80, 70), Paint()..style = PaintingStyle.stroke..color = const Color(0xFFD8C8A8)..strokeWidth = 3);
    // rainbow on canvas
    final colors = [Colors.red, Colors.orange, Colors.yellow, Colors.green, Colors.blue, Colors.purple];
    for (int i = 0; i < colors.length; i++) {
      canvas.drawArc(Rect.fromLTWH(size.width * 0.68, size.height * 0.36 + i * 4, 56, 56), math.pi, math.pi, false,
          Paint()..color = colors[i]..style = PaintingStyle.stroke..strokeWidth = 3);
    }
    // paint blobs
    for (final e in [(0.18, 0.76, Color(0xFFFF7B7B)), (0.26, 0.78, Color(0xFF7DD3FC)), (0.34, 0.76, Color(0xFFFFD966)), (0.42, 0.78, Color(0xFF7EE08A))]) {
      canvas.drawCircle(Offset(size.width * e.$1, size.height * e.$2), 12, Paint()..color = e.$3);
    }
  }

  void _paintHome(Canvas canvas, Size size) {
    _sky(canvas, size, const [Color(0xFFFFE8C8), Color(0xFFFFF3DD)]);
    _ground(canvas, size, const Color(0xFFEED9BE), 0.72);
    canvas.drawRect(Rect.fromLTWH(0, size.height * 0.72, size.width, 6), Paint()..color = const Color(0xFFDCC4A6));
    // window with warm light
    final wRect = RRect.fromRectAndRadius(Rect.fromLTWH(size.width * 0.7, size.height * 0.12, 85, 85), const Radius.circular(8));
    canvas.drawRRect(wRect, Paint()..color = const Color(0xFFFFE9A8));
    canvas.drawRRect(wRect, Paint()..style = PaintingStyle.stroke..color = Colors.white..strokeWidth = 6);
    // rug
    canvas.drawOval(Rect.fromCenter(center: Offset(size.width * 0.5, size.height * 0.84), width: 240, height: 60), Paint()..color = const Color(0xFFFFD2C2));
    // couch
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(size.width * 0.12, size.height * 0.6, 160, 45), const Radius.circular(12)), Paint()..color = const Color(0xFFB6A6E6));
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(size.width * 0.12, size.height * 0.52, 160, 24), const Radius.circular(12)), Paint()..color = const Color(0xFFCBC0F0));
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(size.width * 0.16, size.height * 0.56, 36, 28), const Radius.circular(8)), Paint()..color = const Color(0xFFFFF3C4));
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(size.width * 0.58, size.height * 0.56, 36, 28), const Radius.circular(8)), Paint()..color = const Color(0xFFFFD6E5));
    // lamp glow
    canvas.drawCircle(Offset(size.width * 0.82, size.height * 0.56), 30, Paint()..color = const Color(0xFFFFE9A8).withValues(alpha: 0.5));
    canvas.drawRect(Rect.fromLTWH(size.width * 0.8, size.height * 0.56, 10, 50), Paint()..color = const Color(0xFFD2A87A));
  }

  @override
  bool shouldRepaint(covariant _ScenePainter oldDelegate) => oldDelegate.type != type;
}
