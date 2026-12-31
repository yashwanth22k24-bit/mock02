import 'package:material_ui/material_ui.dart';
import '../../models/emotion.dart';
import '../../theme/app_theme.dart';
import '../../widgets/emotion_character.dart';
import 'game_widgets.dart';

class EmotionMatchGame extends StatefulWidget {
  const EmotionMatchGame({super.key});
  @override
  State<EmotionMatchGame> createState() => _EmotionMatchGameState();
}

class _EmotionMatchGameState extends State<EmotionMatchGame> {
  final List<int> _order = [0, 1, 2, 4, 5, 6, 8, 10];
  int _index = 0;
  int _score = 0;
  int? _selected;
  bool _answered = false;

  Emotion get _emotion => kEmotions[_order[_index]];

  List<String> get _options {
    final correct = _emotion.name;
    final wrong = kEmotions.map((e) => e.name).where((n) => n != correct).toList()..shuffle();
    final opts = [correct, wrong[0], wrong[1], wrong[2]]..shuffle();
    return opts;
  }

  late List<String> _currentOptions = _options;

  void _pick(String name) {
    if (_answered) return;
    final correct = name == _emotion.name;
    setState(() { _answered = true; _selected = _currentOptions.indexOf(name); if (correct) _score++; });
  }

  void _next() {
    if (_index < _order.length - 1) {
      setState(() { _index++; _answered = false; _selected = null; _currentOptions = _options; });
    } else {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => GameResultScreen(title: 'Emotion Match Complete!', score: _score, total: _order.length, color: const Color(0xFFFF6B8A), onPlayAgain: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const EmotionMatchGame())))));
    }
  }

  @override
  Widget build(BuildContext context) {
    final e = _emotion;
    return GameScaffold(
      title: 'Emotion Match',
      subtitle: 'Match the face to the feeling',
      color: const Color(0xFFFF6B8A),
      score: _score,
      total: _order.length,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        child: Column(children: [
          Text('Round ${_index + 1} of ${_order.length}', style: const TextStyle(fontWeight: FontWeight.w800, color: AppColors.deepPurple)),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.95), borderRadius: BorderRadius.circular(28), border: Border.all(color: Colors.white, width: 3), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.08), blurRadius: 10, offset: const Offset(0,5))]),
            child: Column(children: [
              const Text('Which feeling is this?', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: AppColors.ink)),
              const SizedBox(height: 12),
              EmotionCharacter(emotion: e, size: 150),
            ]),
          ),
          const SizedBox(height: 16),
          ...List.generate(_currentOptions.length, (i) {
            final name = _currentOptions[i];
            final em = kEmotions.firstWhere((x) => x.name == name);
            final isCorrect = name == e.name;
            final isSelected = _selected == i;
            return GameOptionButton(label: name, emoji: em.emoji, color: const Color(0xFFFF6B8A), correct: _answered && isCorrect, wrong: _answered && isSelected && !isCorrect, neutral: _answered && !isCorrect && !isSelected, onTap: () => _pick(name));
          }),
          if (_answered) ...[
            const SizedBox(height: 6),
            _nextBtn(_next, _index == _order.length - 1, const Color(0xFFFF6B8A)),
          ],
        ]),
      ),
    );
  }
}

Widget _nextBtn(VoidCallback onTap, bool last, Color color) {
  return SizedBox(width: double.infinity, height: 54, child: GestureDetector(onTap: onTap, child: Container(decoration: BoxDecoration(gradient: LinearGradient(colors: [color, Color.lerp(color, Colors.black, 0.15)!]), borderRadius: BorderRadius.circular(18)), child: Center(child: Text(last ? 'See Results' : 'Next', style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w900))))));
}
