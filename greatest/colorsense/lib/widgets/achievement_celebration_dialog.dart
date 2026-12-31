import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';
import '../models/progress_store.dart';
import '../models/sound_controller.dart';
import '../theme/app_theme.dart';
import 'rainbow_buddy.dart';

Future<void> showAchievementCelebration(
  BuildContext context,
  CelebrationEvent event,
) {
  return showDialog<void>(
    context: context,
    barrierDismissible: true,
    builder: (_) => AchievementCelebrationDialog(event: event),
  );
}

class AchievementCelebrationDialog extends StatefulWidget {
  final CelebrationEvent event;

  const AchievementCelebrationDialog({super.key, required this.event});

  @override
  State<AchievementCelebrationDialog> createState() =>
      _AchievementCelebrationDialogState();
}

class _AchievementCelebrationDialogState
    extends State<AchievementCelebrationDialog>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    SoundController.instance.playCelebrationSfx();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String get _kindLabel => switch (widget.event.kind) {
        AchievementKind.starMilestone => 'STAR MILESTONE!',
        AchievementKind.trophy => 'NEW TROPHY!',
        AchievementKind.badge => 'NEW BADGE!',
        AchievementKind.costume => 'NEW COSTUME!',
      };

  @override
  Widget build(BuildContext context) {
    final event = widget.event;
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: IgnorePointer(
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, _) => CustomPaint(
                  painter: _ConfettiPainter(progress: _controller.value),
                ),
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.fromLTRB(22, 24, 22, 20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: event.color.withValues(alpha: 0.45), width: 3),
              boxShadow: [
                BoxShadow(
                  color: event.color.withValues(alpha: 0.3),
                  blurRadius: 24,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                  decoration: BoxDecoration(
                    color: event.color.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    _kindLabel,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 0.8,
                      color: event.color,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                if (event.costumeId != null)
                  RainbowBuddy(
                    size: 118,
                    smiling: true,
                    wave: true,
                    costumeId: event.costumeId,
                  )
                else
                  Container(
                    width: 88,
                    height: 88,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          event.color.withValues(alpha: 0.85),
                          event.color,
                        ],
                      ),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: event.color.withValues(alpha: 0.35),
                          blurRadius: 14,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Center(
                      child: event.emoji != null
                          ? Text(event.emoji!, style: const TextStyle(fontSize: 42))
                          : Icon(
                              event.icon ?? Icons.emoji_events_rounded,
                              color: Colors.white,
                              size: 46,
                            ),
                    ),
                  ),
                const SizedBox(height: 16),
                Text(
                  event.title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                    color: AppColors.ink,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  event.subtitle,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.ink.withValues(alpha: 0.72),
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    if (event.costumeId != null) ...[
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            ProgressStore.instance.equipCostume(event.costumeId!);
                            Navigator.of(context).pop();
                          },
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppColors.deepPurple,
                            side: const BorderSide(color: AppColors.deepPurple, width: 2),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          child: const Text(
                            'Equip Now',
                            style: TextStyle(fontWeight: FontWeight.w900),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                    ],
                    Expanded(
                      child: FilledButton(
                        onPressed: () => Navigator.of(context).pop(),
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.deepPurple,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: const Text(
                          'Awesome!',
                          style: TextStyle(fontWeight: FontWeight.w900),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ConfettiPainter extends CustomPainter {
  final double progress;
  _ConfettiPainter({required this.progress});

  static const _colors = [
    Color(0xFFFF6B8A),
    Color(0xFFFFD86B),
    Color(0xFF7BE3B0),
    Color(0xFF60A5FA),
    Color(0xFFA78BFA),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    for (int i = 0; i < 18; i++) {
      final angle = (i / 18) * math.pi * 2 + progress * 1.4;
      final radius = (size.width * 0.34) + math.sin(progress * math.pi * 2 + i) * 24;
      final pos = Offset(
        center.dx + math.cos(angle) * radius,
        center.dy + math.sin(angle) * radius,
      );
      final paint = Paint()..color = _colors[i % _colors.length].withValues(alpha: 0.85);
      canvas.drawCircle(pos, 5 + (i % 3) * 1.8, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _ConfettiPainter oldDelegate) =>
      oldDelegate.progress != progress;
}
