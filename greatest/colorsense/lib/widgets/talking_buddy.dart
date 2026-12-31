import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';
import '../theme/app_theme.dart';
import 'rainbow_buddy.dart';

/// Animated buddy with speech bubble and "talking" mouth animation.
class TalkingBuddy extends StatefulWidget {
  final String message;
  final double size;
  final bool talking;
  final Color bubbleColor;

  const TalkingBuddy({
    super.key,
    required this.message,
    this.size = 160,
    this.talking = true,
    this.bubbleColor = Colors.white,
  });

  @override
  State<TalkingBuddy> createState() => _TalkingBuddyState();
}

class _TalkingBuddyState extends State<TalkingBuddy> with TickerProviderStateMixin {
  late final AnimationController _bob;
  late final AnimationController _mouth;
  late final AnimationController _blink;

  @override
  void initState() {
    super.initState();
    _bob = AnimationController(vsync: this, duration: const Duration(milliseconds: 1800))..repeat(reverse: true);
    _mouth = AnimationController(vsync: this, duration: const Duration(milliseconds: 220))..repeat(reverse: true);
    _blink = AnimationController(vsync: this, duration: const Duration(milliseconds: 3200))..repeat();
  }

  @override
  void dispose() {
    _bob.dispose();
    _mouth.dispose();
    _blink.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _SpeechBubble(message: widget.message, color: widget.bubbleColor, talking: widget.talking),
        const SizedBox(height: 8),
        AnimatedBuilder(
          animation: _bob,
          builder: (context, child) {
            final y = math.sin(_bob.value * math.pi) * 8;
            return Transform.translate(offset: Offset(0, -y), child: child);
          },
          child: Stack(
            alignment: Alignment.center,
            clipBehavior: Clip.none,
            children: [
              RainbowBuddy(size: widget.size, smiling: true, wave: true),
              // talking mouth overlay
              Positioned(
                top: widget.size * 0.63,
                child: AnimatedBuilder(
                  animation: _mouth,
                  builder: (context, _) {
                    final open = widget.talking ? (2.0 + _mouth.value * 7.0) : 2.0;
                    return Container(
                      width: widget.size * 0.16,
                      height: open + widget.size * 0.04,
                      decoration: BoxDecoration(
                        color: const Color(0xFF7A4A6A),
                        borderRadius: BorderRadius.circular(20),
                      ),
                    );
                  },
                ),
              ),
              // sound waves when talking
              if (widget.talking)
                Positioned(
                  right: -8,
                  top: widget.size * 0.35,
                  child: AnimatedBuilder(
                    animation: _mouth,
                    builder: (context, _) => Opacity(
                      opacity: 0.4 + _mouth.value * 0.6,
                      child: Icon(Icons.graphic_eq_rounded, color: AppColors.deepPurple.withValues(alpha: 0.7), size: 28),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SpeechBubble extends StatelessWidget {
  final String message;
  final Color color;
  final bool talking;
  const _SpeechBubble({required this.message, required this.color, required this.talking});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          constraints: const BoxConstraints(maxWidth: 320),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: const Color(0xFFEDE3FF), width: 2),
            boxShadow: [
              BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 10, offset: const Offset(0, 4)),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (talking)
                const Padding(
                  padding: EdgeInsets.only(right: 8, top: 2),
                  child: Icon(Icons.volume_up_rounded, color: AppColors.deepPurple, size: 20),
                ),
              Flexible(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: Text(
                    message,
                    key: ValueKey(message),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: AppColors.ink,
                      height: 1.35,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        // bubble tail
        Align(
          alignment: Alignment.center,
          child: CustomPaint(size: const Size(24, 12), painter: _TailPainter(color: color)),
        ),
      ],
    );
  }
}

class _TailPainter extends CustomPainter {
  final Color color;
  _TailPainter({required this.color});
  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width / 2, size.height)
      ..lineTo(size.width, 0)
      ..close();
    canvas.drawPath(path, Paint()..color = color);
    canvas.drawPath(
      path,
      Paint()
        ..color = const Color(0xFFEDE3FF)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
  }

  @override
  bool shouldRepaint(covariant _TailPainter oldDelegate) => oldDelegate.color != color;
}
