import 'package:material_ui/material_ui.dart';
import '../../models/sound_controller.dart';
import '../../theme/app_theme.dart';
import '../../widgets/sound_controls_bar.dart';

class GameScaffold extends StatelessWidget {
  final String title;
  final String subtitle;
  final Color color;
  final int score;
  final int? total;
  final Widget child;

  const GameScaffold({
    super.key,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.score,
    this.total,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color.lerp(color, Colors.white, 0.72)!, Color.lerp(color, Colors.white, 0.45)!, const Color(0xFFFFF7E6)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 8, 16, 6),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: Container(
                        width: 42, height: 42,
                        decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 2), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 6, offset: const Offset(0,3))]),
                        child: Icon(Icons.arrow_back_rounded, color: color),
                      ),
                    ),
                    Expanded(
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(title, style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: AppColors.ink)),
                        Text(subtitle, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: color)),
                      ]),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
                      child: Row(children: [
                        const Icon(Icons.star_rounded, color: Color(0xFFFFB300), size: 20),
                        const SizedBox(width: 4),
                        Text(total == null ? '$score' : '$score / $total', style: const TextStyle(fontWeight: FontWeight.w900, color: AppColors.ink)),
                      ]),
                    ),
                    const SizedBox(width: 6),
                    const SoundMuteButton(),
                  ],
                ),
              ),
              Expanded(child: child),
            ],
          ),
        ),
      ),
    );
  }
}

class GameOptionButton extends StatelessWidget {
  final String label;
  final String? emoji;
  final VoidCallback? onTap;
  final Color color;
  final bool correct;
  final bool wrong;
  final bool neutral;

  const GameOptionButton({
    super.key,
    required this.label,
    this.emoji,
    this.onTap,
    required this.color,
    this.correct = false,
    this.wrong = false,
    this.neutral = false,
  });

  @override
  Widget build(BuildContext context) {
    Color bg = Colors.white;
    Color border = color.withValues(alpha: 0.25);
    Color text = AppColors.ink;
    IconData? icon;
    if (correct) { bg = const Color(0xFFE8F8EF); border = const Color(0xFF5CD38F); text = const Color(0xFF2E8B5E); icon = Icons.check_circle_rounded; }
    else if (wrong) { bg = const Color(0xFFFFEBEE); border = const Color(0xFFFF8A80); text = const Color(0xFFD84343); icon = Icons.cancel_rounded; }
    else if (neutral) { bg = Colors.white.withValues(alpha: 0.6); text = AppColors.ink.withValues(alpha: 0.45); }

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: GestureDetector(
        onTap: onTap == null
            ? null
            : () {
                SoundController.instance.playTapSfx();
                onTap!();
              },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: border, width: 2.5),
            boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 0, offset: const Offset(0, 4))],
          ),
          child: Row(children: [
            if (emoji != null) ...[
              Container(width: 40, height: 40, decoration: BoxDecoration(color: color.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(12)), child: Center(child: Text(emoji!, style: const TextStyle(fontSize: 22)))),
              const SizedBox(width: 12),
            ],
            Expanded(child: Text(label, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: text))),
            if (icon != null) Icon(icon, color: border),
          ]),
        ),
      ),
    );
  }
}

class GameResultScreen extends StatelessWidget {
  final String title;
  final int score;
  final int total;
  final Color color;
  final VoidCallback onPlayAgain;

  const GameResultScreen({super.key, required this.title, required this.score, required this.total, required this.color, required this.onPlayAgain});

  @override
  Widget build(BuildContext context) {
    final ratio = total == 0 ? 0.0 : score / total;
    final stars = ratio >= 1.0 ? 3 : ratio >= 0.7 ? 2 : 1;
    final msg = ratio >= 1.0 ? 'Perfect! You are amazing!' : ratio >= 0.7 ? 'Great job! Keep shining!' : 'Nice try! Practice makes you better!';
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(gradient: LinearGradient(colors: [Color.lerp(color, Colors.white, 0.7)!, const Color(0xFFFFF6D8)], begin: Alignment.topCenter, end: Alignment.bottomCenter)),
        child: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.96), borderRadius: BorderRadius.circular(32), border: Border.all(color: Colors.white, width: 3), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.12), blurRadius: 16, offset: const Offset(0, 8))]),
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  Text(stars == 3 ? '🏆' : '🌟', style: const TextStyle(fontSize: 60)),
                  const SizedBox(height: 10),
                  Text(title, textAlign: TextAlign.center, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: AppColors.ink)),
                  const SizedBox(height: 10),
                  Row(mainAxisAlignment: MainAxisAlignment.center, children: List.generate(3, (i) => Icon(Icons.star_rounded, size: 44, color: i < stars ? const Color(0xFFFFC107) : const Color(0xFFDDD6EE)))),
                  const SizedBox(height: 10),
                  Text('$score / $total', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: color)),
                  const SizedBox(height: 8),
                  Text(msg, textAlign: TextAlign.center, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.ink.withValues(alpha: 0.75), height: 1.4)),
                  const SizedBox(height: 20),
                  SizedBox(width: double.infinity, height: 54, child: GestureDetector(onTap: onPlayAgain, child: Container(decoration: BoxDecoration(gradient: LinearGradient(colors: [color, Color.lerp(color, Colors.black, 0.15)!]), borderRadius: BorderRadius.circular(18)), child: const Center(child: Text('Play Again', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w900)))))),
                  TextButton(onPressed: () => Navigator.pop(context), child: const Text('Back', style: TextStyle(fontWeight: FontWeight.w800, color: AppColors.deepPurple))),
                ]),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

