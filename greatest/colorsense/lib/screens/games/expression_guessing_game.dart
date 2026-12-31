import 'package:material_ui/material_ui.dart';
import '../../models/emotion.dart';
import '../../theme/app_theme.dart';
import '../../widgets/emotion_character.dart';
import 'game_widgets.dart';

class ExpressionGuessingGame extends StatefulWidget {
  const ExpressionGuessingGame({super.key});
  @override
  State<ExpressionGuessingGame> createState() => _ExpressionGuessingGameState();
}

class _ExpressionGuessingGameState extends State<ExpressionGuessingGame> {
  final List<int> _order = [0, 1, 2, 3, 5, 7, 8, 11];
  int _index = 0;
  int _score = 0;
  int? _selected;
  bool _answered = false;
  late List<Emotion> _options = _makeOptions();

  Emotion get _target => kEmotions[_order[_index]];

  List<Emotion> _makeOptions() {
    final target = kEmotions[_order[_index]];
    final others = kEmotions.where((e) => e.name != target.name).toList()..shuffle();
    final list = [target, others[0], others[1], others[2]]..shuffle();
    return list;
  }

  void _pick(Emotion e) {
    if (_answered) return;
    final correct = e.name == _target.name;
    setState(() { _answered = true; _selected = _options.indexOf(e); if (correct) _score++; });
  }

  void _next() {
    if (_index < _order.length - 1) {
      setState(() { _index++; _answered = false; _selected = null; _options = _makeOptions(); });
    } else {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => GameResultScreen(title: 'Expression Expert!', score: _score, total: _order.length, color: const Color(0xFFFFA94D), onPlayAgain: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const ExpressionGuessingGame())))));
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = _target;
    return GameScaffold(
      title: 'Expression Guessing',
      subtitle: 'Guess the feeling from the face',
      color: const Color(0xFFFFA94D),
      score: _score,
      total: _order.length,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        child: Column(children: [
          Text('Face ${_index + 1} of ${_order.length}', style: const TextStyle(fontWeight: FontWeight.w800, color: AppColors.deepPurple)),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.95), borderRadius: BorderRadius.circular(28), border: Border.all(color: Colors.white, width: 3)),
            child: Column(children: [
              const Text('Can you guess this feeling?', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: AppColors.ink)),
              const SizedBox(height: 6),
              Text('Look closely at the eyes, mouth, and face!', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.ink.withValues(alpha: 0.65))),
              const SizedBox(height: 12),
              EmotionCharacter(emotion: t, size: 160),
            ]),
          ),
          const SizedBox(height: 16),
          ...List.generate(_options.length, (i) {
            final e = _options[i];
            final isCorrect = e.name == t.name;
            final isSelected = _selected == i;
            return GameOptionButton(label: e.name, emoji: e.emoji, color: const Color(0xFFFFA94D), correct: _answered && isCorrect, wrong: _answered && isSelected && !isCorrect, neutral: _answered && !isCorrect && !isSelected, onTap: () => _pick(e));
          }),
          if (_answered) ...[
            Container(
              padding: const EdgeInsets.all(14),
              margin: const EdgeInsets.only(bottom: 10),
              decoration: BoxDecoration(color: t.color.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(16)),
              child: Text(t.buddyMessage, textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.w700, color: AppColors.ink.withValues(alpha: 0.8), height: 1.35)),
            ),
            _nextBtn(_next, _index == _order.length - 1, const Color(0xFFFFA94D)),
          ],
        ]),
      ),
    );
  }
}

Widget _nextBtn(VoidCallback onTap, bool last, Color color) {
  return SizedBox(width: double.infinity, height: 54, child: GestureDetector(onTap: onTap, child: Container(decoration: BoxDecoration(gradient: LinearGradient(colors: [color, Color.lerp(color, Colors.black, 0.15)!]), borderRadius: BorderRadius.circular(18)), child: Center(child: Text(last ? 'See Results' : 'Next', style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w900))))));
}
