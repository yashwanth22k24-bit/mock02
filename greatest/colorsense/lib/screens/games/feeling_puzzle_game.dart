import 'package:material_ui/material_ui.dart';
import '../../models/emotion.dart';
import '../../theme/app_theme.dart';
import 'game_widgets.dart';

class _PuzzleItem {
  final String prompt;
  final String answer;
  final List<String> options;
  const _PuzzleItem(this.prompt, this.answer, this.options);
}

class FeelingPuzzleGame extends StatefulWidget {
  const FeelingPuzzleGame({super.key});
  @override
  State<FeelingPuzzleGame> createState() => _FeelingPuzzleGameState();
}

class _FeelingPuzzleGameState extends State<FeelingPuzzleGame> {
  final List<_PuzzleItem> _items = const [
    _PuzzleItem('When you get a gift you did not expect, you feel...', 'Surprised', ['Surprised', 'Sad', 'Calm']),
    _PuzzleItem('When someone helps you when you are hurt, you feel...', 'Loved', ['Angry', 'Loved', 'Silly']),
    _PuzzleItem('When you lose your favorite toy, you feel...', 'Sad', ['Happy', 'Sad', 'Proud']),
    _PuzzleItem('When you finish something hard by yourself, you feel...', 'Proud', ['Proud', 'Scared', 'Confused']),
    _PuzzleItem('When a loud thunder surprises you at night, you feel...', 'Scared', ['Excited', 'Scared', 'Silly']),
    _PuzzleItem('When you are about to go to a fun party, you feel...', 'Excited', ['Calm', 'Excited', 'Sad']),
  ];

  int _index = 0;
  int _score = 0;
  int? _selected;
  bool _answered = false;

  _PuzzleItem get _item => _items[_index];
  Emotion get _answerEmotion => kEmotions.firstWhere((e) => e.name == _item.answer);

  void _pick(String name) {
    if (_answered) return;
    final correct = name == _item.answer;
    setState(() { _selected = _item.options.indexOf(name); _answered = true; if (correct) _score++; });
  }

  void _next() {
    if (_index < _items.length - 1) {
      setState(() { _index++; _selected = null; _answered = false; });
    } else {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => GameResultScreen(title: 'Puzzle Solved!', score: _score, total: _items.length, color: const Color(0xFF66BB6A), onPlayAgain: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const FeelingPuzzleGame())))));
    }
  }

  @override
  Widget build(BuildContext context) {
    final e = _answerEmotion;
    return GameScaffold(
      title: 'Feeling Puzzle',
      subtitle: 'Pick the missing feeling piece',
      color: const Color(0xFF66BB6A),
      score: _score,
      total: _items.length,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        child: Column(children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.96), borderRadius: BorderRadius.circular(28), border: Border.all(color: Colors.white, width: 3)),
            child: Column(children: [
              const Text('Complete the feeling puzzle!', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: AppColors.ink)),
              const SizedBox(height: 14),
              Row(children: [
                Container(width: 90, height: 90, decoration: BoxDecoration(color: const Color(0xFFE8F5E9), borderRadius: BorderRadius.circular(22), border: Border.all(color: const Color(0xFFA5D6A7), width: 2)), child: const Center(child: Text('🧩', style: TextStyle(fontSize: 42)))),
                const SizedBox(width: 12),
                Expanded(child: Text(_item.prompt, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.ink, height: 1.4))),
              ]),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(color: const Color(0xFFF6FFF7), borderRadius: BorderRadius.circular(18), border: Border.all(color: const Color(0xFFC8E6C9), width: 2)),
                child: Row(children: [
                  const Text('Missing piece:', style: TextStyle(fontWeight: FontWeight.w800, color: AppColors.ink)),
                  const SizedBox(width: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(color: _answered ? e.color.withValues(alpha: 0.3) : Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFF66BB6A), width: 2)),
                    child: Text(_answered ? '${e.emoji} ${e.name}' : '? ? ?', style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16, color: AppColors.ink)),
                  ),
                ]),
              ),
            ]),
          ),
          const SizedBox(height: 16),
          ...List.generate(_item.options.length, (i) {
            final name = _item.options[i];
            final em = kEmotions.firstWhere((x) => x.name == name, orElse: () => kEmotions.first);
            final isCorrect = name == _item.answer;
            final isSelected = _selected == i;
            return GameOptionButton(label: name, emoji: em.emoji, color: const Color(0xFF66BB6A), correct: _answered && isCorrect, wrong: _answered && isSelected && !isCorrect, neutral: _answered && !isCorrect && !isSelected, onTap: () => _pick(name));
          }),
          if (_answered) _nextBtn(_next, _index == _items.length - 1, const Color(0xFF66BB6A)),
        ]),
      ),
    );
  }
}

Widget _nextBtn(VoidCallback onTap, bool last, Color color) {
  return SizedBox(width: double.infinity, height: 54, child: GestureDetector(onTap: onTap, child: Container(decoration: BoxDecoration(gradient: LinearGradient(colors: [color, Color.lerp(color, Colors.black, 0.15)!]), borderRadius: BorderRadius.circular(18)), child: Center(child: Text(last ? 'See Results' : 'Next Puzzle', style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w900))))));
}

