import 'package:material_ui/material_ui.dart';
import '../../models/emotion.dart';
import '../../theme/app_theme.dart';
import '../../widgets/emotion_character.dart';
import 'game_widgets.dart';

class MirrorMatchGame extends StatefulWidget {
  const MirrorMatchGame({super.key});
  @override
  State<MirrorMatchGame> createState() => _MirrorMatchGameState();
}

class _MirrorMatchGameState extends State<MirrorMatchGame> {
  final List<int> _order = [0, 2, 4, 5, 6, 9, 10, 11];
  int _index = 0;
  int _score = 0;
  int? _selected;
  bool _answered = false;
  late List<Emotion> _options = _makeOptions();

  Emotion get _target => kEmotions[_order[_index]];

  List<Emotion> _makeOptions() {
    final t = kEmotions[_order[_index]];
    final others = kEmotions.where((e) => e.name != t.name).toList()..shuffle();
    return [t, others[0], others[1], others[2]]..shuffle();
  }

  void _pick(Emotion e) {
    if (_answered) return;
    setState(() { _answered = true; _selected = _options.indexOf(e); if (e.name == _target.name) _score++; });
  }

  void _next() {
    if (_index < _order.length - 1) {
      setState(() { _index++; _answered = false; _selected = null; _options = _makeOptions(); });
    } else {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => GameResultScreen(title: 'Mirror Match Complete!', score: _score, total: _order.length, color: const Color(0xFF26C6DA), onPlayAgain: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const MirrorMatchGame())))));
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = _target;
    return GameScaffold(
      title: 'Mirror Match',
      subtitle: 'Find the face that matches the feeling',
      color: const Color(0xFF26C6DA),
      score: _score,
      total: _order.length,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        child: Column(children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.96), borderRadius: BorderRadius.circular(28), border: Border.all(color: Colors.white, width: 3)),
            child: Column(children: [
              const Text('Match this feeling!', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: AppColors.ink)),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(color: t.color.withValues(alpha: 0.25), borderRadius: BorderRadius.circular(18)),
                child: Text('${t.emoji}  ${t.name}', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: t.darkColor)),
              ),
              const SizedBox(height: 8),
              Text('Tap the face that shows ${t.name.toLowerCase()}.', style: TextStyle(fontWeight: FontWeight.w600, color: AppColors.ink.withValues(alpha: 0.7))),
            ]),
          ),
          const SizedBox(height: 16),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _options.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 0.88),
            itemBuilder: (context, i) {
              final e = _options[i];
              final isCorrect = e.name == t.name;
              final isSelected = _selected == i;
              Color border = Colors.white;
              if (_answered && isCorrect) {
                border = const Color(0xFF5CD38F);
              } else if (_answered && isSelected && !isCorrect) {
                border = const Color(0xFFFF8A80);
              }
              return GestureDetector(
                onTap: () => _pick(e),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.95),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: border, width: _answered && (isCorrect || isSelected) ? 4 : 2),
                    boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.08), blurRadius: 8, offset: const Offset(0,4))],
                  ),
                  child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                    IgnorePointer(child: EmotionCharacter(emotion: e, size: 110)),
                    const SizedBox(height: 6),
                    Text(e.name, style: const TextStyle(fontWeight: FontWeight.w800, color: AppColors.ink)),
                  ]),
                ),
              );
            },
          ),
          if (_answered) ...[const SizedBox(height: 14), _nextBtn(_next, _index == _order.length - 1, const Color(0xFF26C6DA))],
        ]),
      ),
    );
  }
}

Widget _nextBtn(VoidCallback onTap, bool last, Color color) {
  return SizedBox(width: double.infinity, height: 54, child: GestureDetector(onTap: onTap, child: Container(decoration: BoxDecoration(gradient: LinearGradient(colors: [color, Color.lerp(color, Colors.black, 0.15)!]), borderRadius: BorderRadius.circular(18)), child: Center(child: Text(last ? 'See Results' : 'Next', style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w900))))));
}

