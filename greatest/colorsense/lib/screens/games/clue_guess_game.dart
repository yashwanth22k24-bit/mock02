import 'package:material_ui/material_ui.dart';
import '../../models/emotion.dart';
import '../../theme/app_theme.dart';
import '../../widgets/emotion_character.dart';
import 'game_widgets.dart';

class _ClueItem {
  final String characterName;
  final List<String> clues;
  final String answer;
  const _ClueItem(this.characterName, this.clues, this.answer);
}

class ClueGuessGame extends StatefulWidget {
  const ClueGuessGame({super.key});
  @override
  State<ClueGuessGame> createState() => _ClueGuessGameState();
}

class _ClueGuessGameState extends State<ClueGuessGame> {
  final List<_ClueItem> _items = const [
    _ClueItem('Mia', ['Mia is smiling a lot.', 'She is jumping up and down.', 'She just got good news.'], 'Happy'),
    _ClueItem('Leo', ['Leo has tears in his eyes.', 'He is looking down.', 'He misses his pet.'], 'Sad'),
    _ClueItem('Noah', ['Noah has tight eyebrows.', 'His fists are closed.', 'Someone took his turn.'], 'Angry'),
    _ClueItem('Ava', ['Ava\'s eyes are wide open.', 'Her mouth made an "O".', 'She did not expect that!'], 'Surprised'),
    _ClueItem('Sam', ['Sam is hiding behind a pillow.', 'His hands are shaky.', 'He heard a strange noise.'], 'Scared'),
    _ClueItem('Lily', ['Lily is breathing slowly.', 'Her body feels relaxed.', 'She is listening to soft music.'], 'Calm'),
    _ClueItem('Ben', ['Ben is standing tall.', 'He has a big proud smile.', 'He finished something hard.'], 'Proud'),
    _ClueItem('Zoe', ['Zoe is making a funny face.', 'She is giggling.', 'She wants to make everyone laugh.'], 'Silly'),
  ];

  int _index = 0;
  int _score = 0;
  int _revealedClues = 1;
  int? _selected;
  bool _answered = false;

  _ClueItem get _item => _items[_index];
  Emotion get _answerEmotion => kEmotions.firstWhere((e) => e.name == _item.answer);

  List<String> get _options {
    final wrong = kEmotions.map((e) => e.name).where((n) => n != _item.answer).toList()..shuffle();
    return ([_item.answer, wrong[0], wrong[1], wrong[2]]..shuffle());
  }

  late List<String> _currentOptions = _options;

  void _revealClue() {
    if (_revealedClues < _item.clues.length && !_answered) {
      setState(() => _revealedClues++);
    }
  }

  void _pick(String name) {
    if (_answered) return;
    setState(() {
      _answered = true;
      _selected = _currentOptions.indexOf(name);
      _revealedClues = _item.clues.length;
      if (name == _item.answer) _score++;
    });
  }

  void _next() {
    if (_index < _items.length - 1) {
      setState(() {
        _index++;
        _revealedClues = 1;
        _selected = null;
        _answered = false;
        _currentOptions = _options;
      });
    } else {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => GameResultScreen(title: 'Clue Detective!', score: _score, total: _items.length, color: const Color(0xFF7E57C2), onPlayAgain: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const ClueGuessGame())))));
    }
  }

  @override
  Widget build(BuildContext context) {
    final e = _answerEmotion;
    return GameScaffold(
      title: 'Clue Guess',
      subtitle: 'Use clues to guess the emotion',
      color: const Color(0xFF7E57C2),
      score: _score,
      total: _items.length,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        child: Column(children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.96), borderRadius: BorderRadius.circular(28), border: Border.all(color: Colors.white, width: 3)),
            child: Column(children: [
              Row(children: [
                Container(width: 54, height: 54, decoration: BoxDecoration(color: const Color(0xFFEDE7F6), borderRadius: BorderRadius.circular(16)), child: const Center(child: Text('🕵️', style: TextStyle(fontSize: 30)))),
                const SizedBox(width: 12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Case ${_index + 1}: ${_item.characterName}', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: AppColors.ink)),
                  Text('Read the clues and guess the feeling', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.ink.withValues(alpha: 0.65))),
                ])),
              ]),
              const SizedBox(height: 14),
              ...List.generate(_item.clues.length, (i) {
                final visible = i < _revealedClues;
                return AnimatedOpacity(
                  duration: const Duration(milliseconds: 250),
                  opacity: visible ? 1 : 0.35,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(color: visible ? const Color(0xFFF3EEFF) : const Color(0xFFF5F5F5), borderRadius: BorderRadius.circular(14), border: Border.all(color: visible ? const Color(0xFFD1C4E9) : const Color(0xFFE0E0E0))),
                    child: Row(children: [
                      Icon(visible ? Icons.lightbulb_rounded : Icons.lock_outline_rounded, color: visible ? const Color(0xFFFFB300) : Colors.grey, size: 20),
                      const SizedBox(width: 10),
                      Expanded(child: Text(visible ? _item.clues[i] : 'Hidden clue...', style: TextStyle(fontWeight: FontWeight.w700, color: visible ? AppColors.ink : Colors.grey))),
                    ]),
                  ),
                );
              }),
              if (_revealedClues < _item.clues.length && !_answered)
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton.icon(onPressed: _revealClue, icon: const Icon(Icons.visibility_rounded, size: 18), label: const Text('Show another clue', style: TextStyle(fontWeight: FontWeight.w800))),
                ),
            ]),
          ),
          const SizedBox(height: 16),
          if (_answered) ...[
            Container(
              padding: const EdgeInsets.all(12),
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(color: e.color.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(20)),
              child: Row(children: [
                EmotionCharacter(emotion: e, size: 90),
                const SizedBox(width: 10),
                Expanded(child: Text('${_item.characterName} feels ${e.name}! ${e.emoji}', style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w900, color: AppColors.ink))),
              ]),
            ),
          ],
          ...List.generate(_currentOptions.length, (i) {
            final name = _currentOptions[i];
            final em = kEmotions.firstWhere((x) => x.name == name);
            final isCorrect = name == _item.answer;
            final isSelected = _selected == i;
            return GameOptionButton(label: name, emoji: em.emoji, color: const Color(0xFF7E57C2), correct: _answered && isCorrect, wrong: _answered && isSelected && !isCorrect, neutral: _answered && !isCorrect && !isSelected, onTap: () => _pick(name));
          }),
          if (_answered) _nextBtn(_next, _index == _items.length - 1, const Color(0xFF7E57C2)),
        ]),
      ),
    );
  }
}

Widget _nextBtn(VoidCallback onTap, bool last, Color color) {
  return SizedBox(width: double.infinity, height: 54, child: GestureDetector(onTap: onTap, child: Container(decoration: BoxDecoration(gradient: LinearGradient(colors: [color, Color.lerp(color, Colors.black, 0.15)!]), borderRadius: BorderRadius.circular(18)), child: Center(child: Text(last ? 'See Results' : 'Next Case', style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w900))))));
}

