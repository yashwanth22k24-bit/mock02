import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';
import '../../models/emotion.dart';
import '../../theme/app_theme.dart';
import 'game_widgets.dart';

class MemoryCardsGame extends StatefulWidget {
  const MemoryCardsGame({super.key});
  @override
  State<MemoryCardsGame> createState() => _MemoryCardsGameState();
}

class _MemoryCardsGameState extends State<MemoryCardsGame> {
  late List<_CardItem> _cards;
  int? _first;
  int? _second;
  bool _busy = false;
  int _moves = 0;
  int _matches = 0;

  final List<int> _emotionIndexes = [0, 1, 2, 4, 5, 6]; // 6 pairs

  @override
  void initState() {
    super.initState();
    _setup();
  }

  void _setup() {
    final pairs = <_CardItem>[];
    for (final idx in _emotionIndexes) {
      final e = kEmotions[idx];
      pairs.add(_CardItem(name: e.name, emoji: e.emoji, color: e.color));
      pairs.add(_CardItem(name: e.name, emoji: e.emoji, color: e.color));
    }
    pairs.shuffle(math.Random());
    _cards = pairs;
    _first = null;
    _second = null;
    _busy = false;
    _moves = 0;
    _matches = 0;
  }

  void _tap(int i) async {
    if (_busy) return;
    if (_cards[i].matched || _cards[i].revealed) return;
    setState(() { _cards[i].revealed = true; });
    if (_first == null) {
      _first = i;
      return;
    }
    _second = i;
    _moves++;
    if (_cards[_first!].name == _cards[_second!].name) {
      setState(() { _cards[_first!].matched = true; _cards[_second!].matched = true; _matches++; });
      _first = null; _second = null;
      if (_matches == _emotionIndexes.length) {
        await Future.delayed(const Duration(milliseconds: 500));
        if (!mounted) return;
        final score = (_emotionIndexes.length * 3 - (_moves - _emotionIndexes.length)).clamp(1, _emotionIndexes.length * 3);
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => GameResultScreen(title: 'Memory Master!', score: score, total: _emotionIndexes.length * 3, color: const Color(0xFF5A9CFF), onPlayAgain: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const MemoryCardsGame())))));
      }
    } else {
      _busy = true;
      await Future.delayed(const Duration(milliseconds: 800));
      if (!mounted) return;
      setState(() { _cards[_first!].revealed = false; _cards[_second!].revealed = false; _first = null; _second = null; _busy = false; });
    }
  }

  @override
  Widget build(BuildContext context) {
    return GameScaffold(
      title: 'Memory Cards',
      subtitle: 'Find the matching feeling pairs',
      color: const Color(0xFF5A9CFF),
      score: _matches,
      total: _emotionIndexes.length,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Text('Moves: $_moves', style: const TextStyle(fontWeight: FontWeight.w800, color: AppColors.deepPurple)),
              Text('Find all pairs!', style: TextStyle(fontWeight: FontWeight.w700, color: AppColors.ink.withValues(alpha: 0.6))),
            ]),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, crossAxisSpacing: 10, mainAxisSpacing: 10, childAspectRatio: 0.85),
              itemCount: _cards.length,
              itemBuilder: (context, i) {
                final c = _cards[i];
                final show = c.revealed || c.matched;
                return GestureDetector(
                  onTap: () => _tap(i),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    decoration: BoxDecoration(
                      gradient: show ? LinearGradient(colors: [c.color.withValues(alpha: 0.9), c.color], begin: Alignment.topLeft, end: Alignment.bottomRight) : const LinearGradient(colors: [Color(0xFF8EC5FF), Color(0xFF5A9CFF)]),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.white, width: 3),
                      boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 0, offset: const Offset(0,4))],
                    ),
                    child: Center(
                      child: show
                          ? Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                              Text(c.emoji, style: const TextStyle(fontSize: 34)),
                              const SizedBox(height: 4),
                              Text(c.name, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w900, color: Colors.white)),
                            ])
                          : const Icon(Icons.question_mark_rounded, color: Colors.white, size: 34),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _CardItem {
  final String name;
  final String emoji;
  final Color color;
  bool revealed = false;
  bool matched = false;
  _CardItem({required this.name, required this.emoji, required this.color});
}
