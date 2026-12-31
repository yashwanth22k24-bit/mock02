import 'package:material_ui/material_ui.dart';
import '../../models/emotion.dart';
import '../../theme/app_theme.dart';
import 'game_widgets.dart';

class _SitItem {
  final String situation;
  final String emoji;
  final String answer;
  const _SitItem(this.situation, this.emoji, this.answer);
}

class SituationMatchGame extends StatefulWidget {
  const SituationMatchGame({super.key});
  @override
  State<SituationMatchGame> createState() => _SituationMatchGameState();
}

class _SituationMatchGameState extends State<SituationMatchGame> {
  final List<_SitItem> _items = const [
    _SitItem('Your friend gives you a big hug.', '🤗', 'Loved'),
    _SitItem('You hear a loud boom in the dark.', '🌩️', 'Scared'),
    _SitItem('You drop your ice cream on the ground.', '🍦', 'Sad'),
    _SitItem('Someone breaks your tower on purpose.', '🧱', 'Angry'),
    _SitItem('You open a surprise gift box.', '🎁', 'Surprised'),
    _SitItem('You are going to the zoo tomorrow!', '🦁', 'Excited'),
    _SitItem('You are lying on a soft blanket listening to music.', '🎶', 'Calm'),
    _SitItem('You made a funny face and everyone laughed.', '🤪', 'Silly'),
  ];

  int _index = 0;
  int _score = 0;
  int? _selected;
  bool _answered = false;

  _SitItem get _item => _items[_index];
  List<String> get _options {
    final wrong = kEmotions.map((e) => e.name).where((n) => n != _item.answer).toList()..shuffle();
    return ([_item.answer, wrong[0], wrong[1], wrong[2]]..shuffle());
  }
  late List<String> _currentOptions = _options;

  void _pick(String name) {
    if (_answered) return;
    setState(() { _answered = true; _selected = _currentOptions.indexOf(name); if (name == _item.answer) _score++; });
  }

  void _next() {
    if (_index < _items.length - 1) {
      setState(() { _index++; _answered = false; _selected = null; _currentOptions = _options; });
    } else {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => GameResultScreen(title: 'Situation Match Complete!', score: _score, total: _items.length, color: const Color(0xFFAB47BC), onPlayAgain: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const SituationMatchGame())))));
    }
  }

  @override
  Widget build(BuildContext context) {
    return GameScaffold(
      title: 'Situation Match',
      subtitle: 'Match the situation to the feeling',
      color: const Color(0xFFAB47BC),
      score: _score,
      total: _items.length,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        child: Column(children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.96), borderRadius: BorderRadius.circular(28), border: Border.all(color: Colors.white, width: 3)),
            child: Column(children: [
              Text(_item.emoji, style: const TextStyle(fontSize: 56)),
              const SizedBox(height: 12),
              const Text('How would you feel?', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: AppColors.deepPurple)),
              const SizedBox(height: 8),
              Text(_item.situation, textAlign: TextAlign.center, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: AppColors.ink, height: 1.35)),
            ]),
          ),
          const SizedBox(height: 16),
          ...List.generate(_currentOptions.length, (i) {
            final name = _currentOptions[i];
            final em = kEmotions.firstWhere((e) => e.name == name);
            final isCorrect = name == _item.answer;
            final isSelected = _selected == i;
            return GameOptionButton(label: name, emoji: em.emoji, color: const Color(0xFFAB47BC), correct: _answered && isCorrect, wrong: _answered && isSelected && !isCorrect, neutral: _answered && !isCorrect && !isSelected, onTap: () => _pick(name));
          }),
          if (_answered) _nextBtn(_next, _index == _items.length - 1, const Color(0xFFAB47BC)),
        ]),
      ),
    );
  }
}

Widget _nextBtn(VoidCallback onTap, bool last, Color color) {
  return SizedBox(width: double.infinity, height: 54, child: GestureDetector(onTap: onTap, child: Container(decoration: BoxDecoration(gradient: LinearGradient(colors: [color, Color.lerp(color, Colors.black, 0.15)!]), borderRadius: BorderRadius.circular(18)), child: Center(child: Text(last ? 'See Results' : 'Next', style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w900))))));
}
