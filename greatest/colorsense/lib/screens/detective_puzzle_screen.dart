import 'package:material_ui/material_ui.dart';
import '../data/detective_data.dart';
import '../models/emotion.dart';
import '../models/detective_puzzle.dart';
import '../theme/app_theme.dart';
import '../widgets/colorful_background.dart';
import '../widgets/emotion_character.dart';

class DetectivePuzzleScreen extends StatefulWidget {
  const DetectivePuzzleScreen({super.key});

  @override
  State<DetectivePuzzleScreen> createState() => _DetectivePuzzleScreenState();
}

class _DetectivePuzzleScreenState extends State<DetectivePuzzleScreen> {
  int _index = 0;
  int _score = 0;
  int? _selected;
  bool _answered = false;

  DetectivePuzzle get _puzzle => kDetectivePuzzles[_index];

  Emotion get _puzzleEmotion {
    return kEmotions.firstWhere(
      (e) => e.name == _puzzle.emotion,
      orElse: () => kEmotions.first,
    );
  }

  void _pick(int i) {
    if (_answered) return;
    final correct = _puzzle.options[i] == _puzzle.emotion;
    setState(() {
      _selected = i;
      _answered = true;
      if (correct) _score++;
    });
  }

  void _next() {
    if (_index < kDetectivePuzzles.length - 1) {
      setState(() {
        _index++;
        _selected = null;
        _answered = false;
      });
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => _DetectiveResultScreen(score: _score, total: kDetectivePuzzles.length),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = _puzzle;
    final emotion = _puzzleEmotion;
    final progress = (_index + 1) / kDetectivePuzzles.length;

    return Scaffold(
      body: ColorfulBackground(
        gradientColors: const [
          Color(0xFFE8F1FF),
          Color(0xFFF3E8FF),
          Color(0xFFFFF2D9),
        ],
        showHills: true,
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(context, progress),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildCaseCard(p, emotion),
                      const SizedBox(height: 14),
                      _buildCluesCard(p),
                      const SizedBox(height: 16),
                      _buildQuestion(p),
                      const SizedBox(height: 10),
                      ...List.generate(p.options.length, (i) => _buildOption(i, p)),
                      const SizedBox(height: 10),
                      if (_answered) _buildFeedback(p),
                      if (_answered) ...[
                        const SizedBox(height: 14),
                        _buildNextButton(),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, double progress) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 8, 16, 6),
      child: Column(
        children: [
          Row(
            children: [
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.9),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                    boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 6, offset: const Offset(0, 3))],
                  ),
                  child: const Icon(Icons.arrow_back_rounded, color: AppColors.deepPurple),
                ),
              ),
              const SizedBox(width: 6),
              const Expanded(
                child: Text(
                  'Emotion Detective',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: AppColors.ink),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.85),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.white, width: 2),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.star_rounded, color: Color(0xFFFFB300), size: 20),
                    const SizedBox(width: 4),
                    Text('$_score', style: const TextStyle(fontWeight: FontWeight.w900, color: AppColors.ink)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                Text(
                  'Case ${_index + 1} of ${kDetectivePuzzles.length}',
                  style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: AppColors.deepPurple),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 10,
                      backgroundColor: Colors.white.withValues(alpha: 0.7),
                      valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF7C6AE6)),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCaseCard(DetectivePuzzle p, Emotion emotion) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.96),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: Colors.white, width: 3),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 14, offset: const Offset(0, 6))],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFFEDE7FF),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.search_rounded, size: 16, color: AppColors.deepPurple),
                    SizedBox(width: 4),
                    Text('Case File', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: AppColors.deepPurple)),
                  ],
                ),
              ),
              const Spacer(),
              Text('🕵️', style: const TextStyle(fontSize: 24)),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            p.title,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: AppColors.ink),
          ),
          const SizedBox(height: 4),
          Text(
            '${p.characterName} is ${p.scene}.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.ink.withValues(alpha: 0.7)),
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [emotion.color.withValues(alpha: 0.35), emotion.color.withValues(alpha: 0.15)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: Colors.white, width: 2),
            ),
            child: Row(
              children: [
                EmotionCharacter(emotion: emotion, size: 130),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Look at the face!',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: AppColors.ink),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Use the facial expression and clues to solve the case.',
                        style: TextStyle(fontSize: 13, height: 1.4, fontWeight: FontWeight.w600, color: AppColors.ink.withValues(alpha: 0.75)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCluesCard(DetectivePuzzle p) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white, width: 3),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.08), blurRadius: 10, offset: const Offset(0, 5))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.lightbulb_rounded, color: Color(0xFFFFA726), size: 22),
              SizedBox(width: 8),
              Text('Clues', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: AppColors.ink)),
            ],
          ),
          const SizedBox(height: 12),
          for (int i = 0; i < p.clues.length; i++) ...[
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 26,
                  height: 26,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF3C4),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: const Color(0xFFFFE082)),
                  ),
                  child: Center(
                    child: Text('${i + 1}', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w900, color: Color(0xFFB26A00))),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Text(
                      p.clues[i],
                      style: TextStyle(fontSize: 14, height: 1.35, fontWeight: FontWeight.w600, color: AppColors.ink.withValues(alpha: 0.82)),
                    ),
                  ),
                ),
              ],
            ),
            if (i != p.clues.length - 1) const SizedBox(height: 10),
          ],
        ],
      ),
    );
  }

  Widget _buildQuestion(DetectivePuzzle p) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Text(
        'How is ${p.characterName} feeling?',
        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: AppColors.ink),
      ),
    );
  }

  Widget _buildOption(int i, DetectivePuzzle p) {
    final option = p.options[i];
    final isCorrect = option == p.emotion;
    final isSelected = _selected == i;

    Color bg = Colors.white;
    Color border = const Color(0xFFE6DFF5);
    Color text = AppColors.ink;
    IconData? icon;

    if (_answered) {
      if (isCorrect) {
        bg = const Color(0xFFE8F8EF);
        border = const Color(0xFF5CD38F);
        text = const Color(0xFF2E8B5E);
        icon = Icons.check_circle_rounded;
      } else if (isSelected) {
        bg = const Color(0xFFFFEBEE);
        border = const Color(0xFFFF8A80);
        text = const Color(0xFFD84343);
        icon = Icons.cancel_rounded;
      } else {
        bg = Colors.white.withValues(alpha: 0.7);
        text = AppColors.ink.withValues(alpha: 0.45);
      }
    }

    final emotionColor = _colorForEmotion(option);

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: GestureDetector(
        onTap: () => _pick(i),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: border, width: 2.5),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: _answered ? 0.03 : 0.07),
                blurRadius: 0,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: emotionColor.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Center(child: Text(_emojiForEmotion(option), style: const TextStyle(fontSize: 24))),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  option,
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: text),
                ),
              ),
              if (icon != null) Icon(icon, color: border, size: 26),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeedback(DetectivePuzzle p) {
    final correct = _selected != null && p.options[_selected!] == p.emotion;
    final color = correct ? const Color(0xFF43B97A) : const Color(0xFFE07A5F);
    final bg = correct ? const Color(0xFFEAF9F1) : const Color(0xFFFFF1EE);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: color.withValues(alpha: 0.35), width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(correct ? Icons.celebration_rounded : Icons.psychology_rounded, color: color),
              const SizedBox(width: 8),
              Text(
                correct ? 'Great detective work!' : 'Good try, detective!',
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.w900, color: color),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            p.explanation,
            style: TextStyle(fontSize: 14, height: 1.4, fontWeight: FontWeight.w600, color: AppColors.ink.withValues(alpha: 0.8)),
          ),
        ],
      ),
    );
  }

  Widget _buildNextButton() {
    final isLast = _index == kDetectivePuzzles.length - 1;
    return GestureDetector(
      onTap: _next,
      child: Container(
        height: 58,
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [Color(0xFF9B8AFB), Color(0xFF7C6AE6)]),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white.withValues(alpha: 0.7), width: 2),
          boxShadow: [BoxShadow(color: const Color(0xFF7C6AE6).withValues(alpha: 0.35), blurRadius: 0, offset: const Offset(0, 5))],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              isLast ? 'See My Results' : 'Next Case',
              style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w900),
            ),
            const SizedBox(width: 8),
            Icon(isLast ? Icons.emoji_events_rounded : Icons.arrow_forward_rounded, color: Colors.white),
          ],
        ),
      ),
    );
  }

  Color _colorForEmotion(String name) {
    final e = kEmotions.where((x) => x.name == name);
    return e.isNotEmpty ? e.first.color : AppColors.purple;
  }

  String _emojiForEmotion(String name) {
    final e = kEmotions.where((x) => x.name == name);
    return e.isNotEmpty ? e.first.emoji : '🙂';
  }
}

class _DetectiveResultScreen extends StatelessWidget {
  final int score;
  final int total;
  const _DetectiveResultScreen({required this.score, required this.total});

  @override
  Widget build(BuildContext context) {
    final ratio = score / total;
    final message = ratio == 1.0
        ? 'Amazing! You solved every case!'
        : ratio >= 0.7
            ? 'Great job, super detective!'
            : 'Nice try! Keep practicing, detective!';
    final stars = ratio == 1.0 ? 3 : ratio >= 0.7 ? 2 : 1;

    return Scaffold(
      body: ColorfulBackground(
        gradientColors: const [Color(0xFFE8F1FF), Color(0xFFF3E8FF), Color(0xFFFFF2D9)],
        child: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.96),
                  borderRadius: BorderRadius.circular(32),
                  border: Border.all(color: Colors.white, width: 3),
                  boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.12), blurRadius: 16, offset: const Offset(0, 8))],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('🕵️', style: TextStyle(fontSize: 64)),
                    const SizedBox(height: 10),
                    const Text(
                      'Detective Mission Complete!',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: AppColors.ink),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(3, (i) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: Icon(
                            Icons.star_rounded,
                            size: 44,
                            color: i < stars ? const Color(0xFFFFC107) : const Color(0xFFDDD6EE),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      '$score / $total cases solved',
                      style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: AppColors.deepPurple),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      message,
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 15, height: 1.4, fontWeight: FontWeight.w600, color: AppColors.ink.withValues(alpha: 0.75)),
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      child: GestureDetector(
                        onTap: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (_) => const DetectivePuzzleScreen()),
                          );
                        },
                        child: Container(
                          height: 56,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(colors: [Color(0xFF9B8AFB), Color(0xFF7C6AE6)]),
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: const Center(
                            child: Text('Play Again', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w900)),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Back to Dashboard', style: TextStyle(fontWeight: FontWeight.w800, color: AppColors.deepPurple)),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
