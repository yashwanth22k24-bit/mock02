import 'package:material_ui/material_ui.dart';
import '../../models/emotion.dart';
import '../../theme/app_theme.dart';
import 'game_widgets.dart';

class _PatternItem {
  final List<String> sequence; // emotion names, '??' for missing
  final String answer;
  final List<String> options;
  const _PatternItem(this.sequence, this.answer, this.options);
}

class EmotionPatternPuzzleGame extends StatefulWidget {
  const EmotionPatternPuzzleGame({super.key});
  @override
  State<EmotionPatternPuzzleGame> createState() => _EmotionPatternPuzzleGameState();
}

class _EmotionPatternPuzzleGameState extends State<EmotionPatternPuzzleGame> {
  final List<_PatternItem> _items = const [
    _PatternItem(['Happy', 'Sad', 'Happy', 'Sad', '??'], 'Happy', ['Happy', 'Angry', 'Scared']),
    _PatternItem(['Angry', 'Calm', 'Angry', 'Calm', '??'], 'Angry', ['Surprised', 'Angry', 'Silly']),
    _PatternItem(['Excited', 'Excited', 'Calm', 'Excited', 'Excited', '??'], 'Calm', ['Calm', 'Proud', 'Sad']),
    _PatternItem(['Scared', 'Brave', 'Scared', 'Brave', '??'], 'Scared', ['Loved', 'Scared', 'Confused']),
    _PatternItem(['Happy', 'Happy', 'Sad', 'Happy', 'Happy', '??'], 'Sad', ['Sad', 'Excited', 'Silly']),
    _PatternItem(['Silly', 'Surprised', 'Silly', 'Surprised', '??'], 'Silly', ['Angry', 'Calm', 'Silly']),
  ];

  int _index = 0;
  int _score = 0;
  int? _selected;
  bool _answered = false;

  _PatternItem get _item => _items[_index];

  Emotion _byName(String name) => kEmotions.firstWhere((e) => e.name == name, orElse: () => kEmotions.first);

  void _pick(String name) {
    if (_answered) return;
    setState(() {
      _answered = true;
      _selected = _item.options.indexOf(name);
      if (name == _item.answer) _score++;
    });
  }

  void _next() {
    if (_index < _items.length - 1) {
      setState(() { _index++; _answered = false; _selected = null; });
    } else {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => GameResultScreen(title: 'Pattern Pro!', score: _score, total: _items.length, color: const Color(0xFFFF7043), onPlayAgain: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const EmotionPatternPuzzleGame())))));
    }
  }

  @override
  Widget build(BuildContext context) {
    final ans = _byName(_item.answer);
    return GameScaffold(
      title: 'Pattern Puzzle',
      subtitle: 'Complete the emotion pattern',
      color: const Color(0xFFFF7043),
      score: _score,
      total: _items.length,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        child: Column(children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.96), borderRadius: BorderRadius.circular(28), border: Border.all(color: Colors.white, width: 3)),
            child: Column(children: [
              const Text('What comes next?', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: AppColors.ink)),
              const SizedBox(height: 6),
              Text('Look at the pattern and pick the missing feeling.', textAlign: TextAlign.center, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.ink.withValues(alpha: 0.65))),
              const SizedBox(height: 16),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 8,
                runSpacing: 8,
                children: _item.sequence.map((name) {
                  final missing = name == '??';
                  final e = missing ? null : _byName(name);
                  final showAnswer = missing && _answered;
                  return Container(
                    width: 58,
                    height: 72,
                    decoration: BoxDecoration(
                      color: missing ? (showAnswer ? ans.color.withValues(alpha: 0.35) : const Color(0xFFFFF3E0)) : e!.color.withValues(alpha: 0.25),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: missing ? const Color(0xFFFF7043) : e!.color, width: missing ? 2.5 : 2),
                    ),
                    child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                      Text(missing ? (showAnswer ? ans.emoji : '❓') : e!.emoji, style: const TextStyle(fontSize: 24)),
                      const SizedBox(height: 2),
                      Text(missing ? (showAnswer ? ans.name : '?') : e!.name, textAlign: TextAlign.center, style: TextStyle(fontSize: 8.5, fontWeight: FontWeight.w800, color: AppColors.ink.withValues(alpha: 0.8))),
                    ]),
                  );
                }).toList(),
              ),
            ]),
          ),
          const SizedBox(height: 18),
          ...List.generate(_item.options.length, (i) {
            final name = _item.options[i];
            final e = _byName(name);
            final isCorrect = name == _item.answer;
            final isSelected = _selected == i;
            return GameOptionButton(label: name, emoji: e.emoji, color: const Color(0xFFFF7043), correct: _answered && isCorrect, wrong: _answered && isSelected && !isCorrect, neutral: _answered && !isCorrect && !isSelected, onTap: () => _pick(name));
          }),
          if (_answered) ...[
            Container(
              padding: const EdgeInsets.all(12),
              margin: const EdgeInsets.only(bottom: 10),
              decoration: BoxDecoration(color: const Color(0xFFFFF3E0), borderRadius: BorderRadius.circular(14)),
              child: Text(isCorrectText(_selected, _item) ? 'You got the pattern! ${ans.emoji}' : 'The pattern needed ${ans.name} ${ans.emoji}.', textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.ink)),
            ),
            _nextBtn(_next, _index == _items.length - 1, const Color(0xFFFF7043)),
          ],
        ]),
      ),
    );
  }

  bool isCorrectText(int? selected, _PatternItem item) => selected != null && item.options[selected] == item.answer;
}

Widget _nextBtn(VoidCallback onTap, bool last, Color color) {
  return SizedBox(width: double.infinity, height: 54, child: GestureDetector(onTap: onTap, child: Container(decoration: BoxDecoration(gradient: LinearGradient(colors: [color, Color.lerp(color, Colors.black, 0.15)!]), borderRadius: BorderRadius.circular(18)), child: Center(child: Text(last ? 'See Results' : 'Next Pattern', style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w900))))));
}
