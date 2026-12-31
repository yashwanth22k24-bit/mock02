import 'package:material_ui/material_ui.dart';
import '../models/emotion.dart';
import '../theme/app_theme.dart';
import '../widgets/colorful_background.dart';
import '../widgets/emotion_character.dart';

class EmotionQuizScreen extends StatefulWidget {
  const EmotionQuizScreen({super.key});

  @override
  State<EmotionQuizScreen> createState() => _EmotionQuizScreenState();
}

class _EmotionQuizScreenState extends State<EmotionQuizScreen> {
  _QuizDifficulty? _difficulty;

  @override
  Widget build(BuildContext context) {
    if (_difficulty == null) {
      return _DifficultyPicker(
        onPick: (d) => setState(() => _difficulty = d),
      );
    }
    return _QuizPlayScreen(
      difficulty: _difficulty!,
      onBackToLevels: () => setState(() => _difficulty = null),
    );
  }
}

enum _QuizDifficulty { easy, medium, hard }

class _DifficultyPicker extends StatelessWidget {
  final ValueChanged<_QuizDifficulty> onPick;
  const _DifficultyPicker({required this.onPick});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ColorfulBackground(
        gradientColors: const [Color(0xFFFFF4CC), Color(0xFFFFE6F2), Color(0xFFDFF1FF)],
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
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text('Emotion Quiz', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: AppColors.ink)),
                        SizedBox(height: 2),
                        Text('Pick a level and test your feelings skills!', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.deepPurple)),
                      ]),
                    ),
                    const Text('ðŸ§©', style: TextStyle(fontSize: 30)),
                  ],
                ),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 10, 20, 24),
                  children: [
                    _levelCard(
                      title: 'Easy',
                      subtitle: 'Spot simple feelings',
                      detail: 'Big clues â€¢ 6 questions',
                      emoji: 'ðŸŒ¼',
                      colors: const [Color(0xFF8BE28B), Color(0xFF4FCB6A)],
                      onTap: () => onPick(_QuizDifficulty.easy),
                    ),
                    const SizedBox(height: 14),
                    _levelCard(
                      title: 'Medium',
                      subtitle: 'Think about real situations',
                      detail: 'Use clues â€¢ 8 questions',
                      emoji: 'â­',
                      colors: const [Color(0xFFFFCC66), Color(0xFFFFA940)],
                      onTap: () => onPick(_QuizDifficulty.medium),
                    ),
                    const SizedBox(height: 14),
                    _levelCard(
                      title: 'Hard',
                      subtitle: 'Tricky feelings detective',
                      detail: 'Extra thinking â€¢ 10 questions',
                      emoji: 'ðŸš€',
                      colors: const [Color(0xFFFF8FA3), Color(0xFFFF5D7A)],
                      onTap: () => onPick(_QuizDifficulty.hard),
                    ),
                    const SizedBox(height: 18),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.92),
                        borderRadius: BorderRadius.circular(22),
                        border: Border.all(color: Colors.white, width: 3),
                      ),
                      child: Row(
                        children: [
                          const Text('ðŸ’¡', style: TextStyle(fontSize: 28)),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'Each quiz has a score, hints you can use, and instant feedback after every answer.',
                              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.ink.withValues(alpha: 0.75), height: 1.4),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _levelCard({required String title, required String subtitle, required String detail, required String emoji, required List<Color> colors, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: colors, begin: Alignment.topLeft, end: Alignment.bottomRight),
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: Colors.white, width: 3),
          boxShadow: [BoxShadow(color: colors.last.withValues(alpha: 0.35), blurRadius: 0, offset: const Offset(0, 6))],
        ),
        child: Row(
          children: [
            Container(
              width: 68,
              height: 68,
              decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.28), borderRadius: BorderRadius.circular(22)),
              child: Center(child: Text(emoji, style: const TextStyle(fontSize: 36))),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: Colors.white)),
                const SizedBox(height: 4),
                Text(subtitle, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: Colors.white)),
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.25), borderRadius: BorderRadius.circular(12)),
                  child: Text(detail, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: Colors.white)),
                ),
              ]),
            ),
            const Icon(Icons.play_circle_fill_rounded, color: Colors.white, size: 42),
          ],
        ),
      ),
    );
  }
}

class _QuizQuestion {
  final String prompt;
  final String? situation;
  final Emotion? faceEmotion;
  final List<String> options; // emotion names or action labels
  final String answer;
  final String hint;
  final String explanation;
  const _QuizQuestion({
    required this.prompt,
    this.situation,
    this.faceEmotion,
    required this.options,
    required this.answer,
    required this.hint,
    required this.explanation,
  });
}

class _QuizPlayScreen extends StatefulWidget {
  final _QuizDifficulty difficulty;
  final VoidCallback onBackToLevels;
  const _QuizPlayScreen({required this.difficulty, required this.onBackToLevels});

  @override
  State<_QuizPlayScreen> createState() => _QuizPlayScreenState();
}

class _QuizPlayScreenState extends State<_QuizPlayScreen> {
  late final List<_QuizQuestion> _questions;
  int _index = 0;
  int _score = 0;
  int _correct = 0;
  int _hintsUsed = 0;
  bool _hintShown = false;
  int? _selected;
  bool _answered = false;

  @override
  void initState() {
    super.initState();
    _questions = _questionsFor(widget.difficulty);
  }

  Emotion _e(String name) => kEmotions.firstWhere((e) => e.name == name);

  List<_QuizQuestion> _questionsFor(_QuizDifficulty d) {
    switch (d) {
      case _QuizDifficulty.easy:
        return [
          _QuizQuestion(prompt: 'Which feeling is this?', faceEmotion: _e('Happy'), options: ['Happy', 'Sad', 'Angry', 'Scared'], answer: 'Happy', hint: 'Look at the big smile.', explanation: 'A big smile usually means happy!'),
          _QuizQuestion(prompt: 'Which feeling is this?', faceEmotion: _e('Sad'), options: ['Excited', 'Sad', 'Silly', 'Proud'], answer: 'Sad', hint: 'The mouth is turned down.', explanation: 'Tears and a frown can mean someone feels sad.'),
          _QuizQuestion(prompt: 'Which feeling is this?', faceEmotion: _e('Angry'), options: ['Calm', 'Loved', 'Angry', 'Surprised'], answer: 'Angry', hint: 'The eyebrows look tight and scrunched.', explanation: 'Tight eyebrows and a frown can show anger.'),
          _QuizQuestion(prompt: 'Which feeling is this?', faceEmotion: _e('Surprised'), options: ['Surprised', 'Calm', 'Proud', 'Sad'], answer: 'Surprised', hint: 'The mouth makes an "O" shape.', explanation: 'Wide eyes and an O-shaped mouth can mean surprised!'),
          _QuizQuestion(prompt: 'Maya got a balloon. How does she feel?', situation: 'Maya got a colorful balloon at the park. ðŸŽˆ', options: ['Happy', 'Scared', 'Angry', 'Confused'], answer: 'Happy', hint: 'A fun gift usually makes us smile.', explanation: 'Getting something fun can make us feel happy.'),
          _QuizQuestion(prompt: 'Tom lost his toy. How does he feel?', situation: 'Tom cannot find his favorite toy car. ðŸš—', options: ['Proud', 'Excited', 'Sad', 'Silly'], answer: 'Sad', hint: 'Losing something special can hurt our heart.', explanation: 'It is normal to feel sad when we lose something we love.'),
        ];
      case _QuizDifficulty.medium:
        return [
          _QuizQuestion(prompt: 'How does Leo feel?', situation: 'Leo hears a loud thunder boom during the night. â›ˆï¸', options: ['Scared', 'Excited', 'Proud', 'Silly'], answer: 'Scared', hint: 'Loud surprises can make us want to hide.', explanation: 'Loud thunder can feel scary. Taking slow breaths can help.'),
          _QuizQuestion(prompt: 'How does Aisha feel?', situation: 'Aisha built a tall tower all by herself. ðŸ—¼', options: ['Sad', 'Proud', 'Angry', 'Confused'], answer: 'Proud', hint: 'She did something hard by herself.', explanation: 'Finishing something hard can make you feel proud.'),
          _QuizQuestion(prompt: 'How does Ben feel?', situation: 'Ben is about to go to a birthday party. ðŸŽ‰', options: ['Calm', 'Excited', 'Sad', 'Scared'], answer: 'Excited', hint: 'He is looking forward to something fun.', explanation: 'When something fun is coming, we may feel excited!'),
          _QuizQuestion(prompt: 'Which feeling matches this face?', faceEmotion: _e('Confused'), options: ['Confused', 'Happy', 'Loved', 'Proud'], answer: 'Confused', hint: 'The face looks like it is not sure.', explanation: 'A puzzled face can mean confused. It is okay to ask for help.'),
          _QuizQuestion(prompt: 'How does Nina feel?', situation: 'Nina\'s friend gave her a warm hug when she was upset. ðŸ¤—', options: ['Loved', 'Angry', 'Silly', 'Surprised'], answer: 'Loved', hint: 'A caring hug can make your heart feel warm.', explanation: 'Kind care from others can make us feel loved.'),
          _QuizQuestion(prompt: 'How does Sam feel?', situation: 'Sam is breathing slowly and listening to soft music. ðŸŽ¶', options: ['Excited', 'Calm', 'Angry', 'Scared'], answer: 'Calm', hint: 'Slow breathing helps the body feel peaceful.', explanation: 'Quiet moments and slow breaths can help us feel calm.'),
          _QuizQuestion(prompt: 'What feeling fits best?', situation: 'Someone cut in line after you waited a long time. ðŸ˜¤', options: ['Angry', 'Silly', 'Calm', 'Loved'], answer: 'Angry', hint: 'It feels unfair when someone doesn\'t wait their turn.', explanation: 'Unfair moments can make us feel angry. We can use calm words.'),
          _QuizQuestion(prompt: 'Which feeling is this?', faceEmotion: _e('Silly'), options: ['Sad', 'Silly', 'Scared', 'Confused'], answer: 'Silly', hint: 'This face looks playful and goofy.', explanation: 'A playful goofy face often means silly!'),
        ];
      case _QuizDifficulty.hard:
        return [
          _QuizQuestion(prompt: 'What feeling fits best?', situation: 'Mia smiled, but her eyes looked watery because she missed her grandma. ðŸ˜¢', options: ['Sad', 'Excited', 'Silly', 'Proud'], answer: 'Sad', hint: 'Missing someone can make your heart ache.', explanation: 'Even when trying to smile, missing someone can make you feel sad.'),
          _QuizQuestion(prompt: 'Pick the kindest choice.', situation: 'Your friend looks angry. What is the kindest first step?', options: ['Give space and ask kindly', 'Laugh at them', 'Take their toy', 'Ignore forever'], answer: 'Give space and ask kindly', hint: 'Kindness and space can help big feelings.', explanation: 'Giving space and asking kindly shows care and respect.'),
          _QuizQuestion(prompt: 'How does Omar feel?', situation: 'Omar was nervous before the show, but after singing he stood tall and smiled. ðŸŽ¤', options: ['Proud', 'Confused', 'Scared', 'Sad'], answer: 'Proud', hint: 'He did something brave and it went well.', explanation: 'Doing something brave can leave you feeling proud.'),
          _QuizQuestion(prompt: 'Which feeling matches this face?', faceEmotion: _e('Scared'), options: ['Scared', 'Calm', 'Happy', 'Proud'], answer: 'Scared', hint: 'The eyes look wide like something feels unsafe.', explanation: 'Wide worried eyes can be a sign of feeling scared.'),
          _QuizQuestion(prompt: 'What feeling fits best?', situation: 'You got a surprise gift, but you do not know what is inside yet. ðŸŽ', options: ['Surprised', 'Angry', 'Sad', 'Calm'], answer: 'Surprised', hint: 'You were not expecting it.', explanation: 'Unexpected things can make us feel surprised.'),
          _QuizQuestion(prompt: 'Choose the best feeling.', situation: 'Lily wants to play, but her friend is still using the game. She clenches her fists and takes a deep breath.', options: ['Angry', 'Loved', 'Silly', 'Excited'], answer: 'Angry', hint: 'Clenched fists can be a clue.', explanation: 'Lily feels angry, and taking a deep breath is a good way to calm down.'),
          _QuizQuestion(prompt: 'What feeling fits best?', situation: 'You made a silly mistake, everyone laughed kindly, and you laughed too. ðŸ˜„', options: ['Silly', 'Scared', 'Sad', 'Confused'], answer: 'Silly', hint: 'It was playful and funny, not hurtful.', explanation: 'Playful funny moments can feel silly and light.'),
          _QuizQuestion(prompt: 'Pick the best choice.', situation: 'You feel confused by homework. What can help?', options: ['Ask for help', 'Hide the homework', 'Get mad at yourself', 'Give up right away'], answer: 'Ask for help', hint: 'When we donâ€™t understand, another person can help.', explanation: 'Asking for help is a brave and smart choice when you feel confused.'),
          _QuizQuestion(prompt: 'How does Zoe feel?', situation: 'Zoe\'s puppy ran to her and licked her face after school. ðŸ¶', options: ['Loved', 'Angry', 'Scared', 'Confused'], answer: 'Loved', hint: 'A warm welcome from someone who cares feels special.', explanation: 'A loving welcome can make us feel loved and happy.'),
          _QuizQuestion(prompt: 'Which feeling matches this face?', faceEmotion: _e('Calm'), options: ['Calm', 'Excited', 'Angry', 'Surprised'], answer: 'Calm', hint: 'The face looks peaceful and relaxed.', explanation: 'A soft relaxed face often means calm.'),
        ];
    }
  }

  _QuizQuestion get _q => _questions[_index];

  Color get _levelColor {
    switch (widget.difficulty) {
      case _QuizDifficulty.easy:
        return const Color(0xFF4FCB6A);
      case _QuizDifficulty.medium:
        return const Color(0xFFFFA940);
      case _QuizDifficulty.hard:
        return const Color(0xFFFF5D7A);
    }
  }

  String get _levelName {
    switch (widget.difficulty) {
      case _QuizDifficulty.easy:
        return 'Easy';
      case _QuizDifficulty.medium:
        return 'Medium';
      case _QuizDifficulty.hard:
        return 'Hard';
    }
  }

  void _useHint() {
    if (_answered || _hintShown) return;
    setState(() {
      _hintShown = true;
      _hintsUsed++;
    });
  }

  void _pick(String option) {
    if (_answered) return;
    final correct = option == _q.answer;
    setState(() {
      _answered = true;
      _selected = _q.options.indexOf(option);
      if (correct) {
        _correct++;
        _score += _hintShown ? 5 : 10; // hint used => smaller bonus
      }
    });
  }

  void _next() {
    if (_index < _questions.length - 1) {
      setState(() {
        _index++;
        _selected = null;
        _answered = false;
        _hintShown = false;
      });
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => _QuizResultScreen(
            difficultyName: _levelName,
            color: _levelColor,
            score: _score,
            maxScore: _questions.length * 10,
            correctCount: _correct,
            total: _questions.length,
            hintsUsed: _hintsUsed,
            onPlayAgain: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => _QuizPlayScreen(difficulty: widget.difficulty, onBackToLevels: widget.onBackToLevels)),
            ),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final q = _q;
    final progress = (_index + 1) / _questions.length;
    final face = q.faceEmotion;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color.lerp(_levelColor, Colors.white, 0.75)!, Color.lerp(_levelColor, Colors.white, 0.55)!, const Color(0xFFFFF8EE)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 8, 16, 4),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: Container(
                        width: 42, height: 42,
                        decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 2), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 6, offset: const Offset(0, 3))]),
                        child: Icon(Icons.close_rounded, color: _levelColor),
                      ),
                    ),
                    Expanded(
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text('$_levelName Quiz', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: AppColors.ink)),
                        Text('Question ${_index + 1} of ${_questions.length}', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: _levelColor)),
                      ]),
                    ),
                    _scorePill(Icons.star_rounded, const Color(0xFFFFB300), '$_score'),
                    const SizedBox(width: 8),
                    _scorePill(Icons.lightbulb_rounded, const Color(0xFFFF8A00), '$_hintsUsed'),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(value: progress, minHeight: 10, backgroundColor: Colors.white, valueColor: AlwaysStoppedAnimation(_levelColor)),
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.96),
                          borderRadius: BorderRadius.circular(28),
                          border: Border.all(color: Colors.white, width: 3),
                          boxShadow: [BoxShadow(color: _levelColor.withValues(alpha: 0.18), blurRadius: 12, offset: const Offset(0, 6))],
                        ),
                        child: Column(children: [
                          Text(q.prompt, textAlign: TextAlign.center, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: AppColors.ink, height: 1.25)),
                          if (q.situation != null) ...[
                            const SizedBox(height: 12),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(color: const Color(0xFFF7F4FF), borderRadius: BorderRadius.circular(18), border: Border.all(color: const Color(0xFFE6DEFF))),
                              child: Text(q.situation!, textAlign: TextAlign.center, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.ink.withValues(alpha: 0.82), height: 1.45)),
                            ),
                          ],
                          if (face != null) ...[
                            const SizedBox(height: 14),
                            EmotionCharacter(emotion: face, size: 150),
                          ],
                        ]),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: _useHint,
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                                decoration: BoxDecoration(
                                  color: _hintShown ? const Color(0xFFFFF3D6) : Colors.white,
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(color: _hintShown ? const Color(0xFFFFCC66) : const Color(0xFFE8E0F5), width: 2),
                                ),
                                child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                                  Icon(Icons.lightbulb_rounded, color: _hintShown ? const Color(0xFFFFA000) : AppColors.deepPurple, size: 20),
                                  const SizedBox(width: 8),
                                  Text(_hintShown ? 'Hint used' : 'Use a hint', style: TextStyle(fontWeight: FontWeight.w800, color: _hintShown ? const Color(0xFFB26A00) : AppColors.deepPurple)),
                                ]),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                            decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.9), borderRadius: BorderRadius.circular(16)),
                            child: Text(_hintShown ? '-5 bonus' : '+10 points', style: TextStyle(fontWeight: FontWeight.w800, color: AppColors.ink.withValues(alpha: 0.6), fontSize: 12)),
                          ),
                        ],
                      ),
                      if (_hintShown) ...[
                        const SizedBox(height: 10),
                        Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(color: const Color(0xFFFFF8E1), borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFFFE082), width: 2)),
                          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            const Text('ðŸ’¡ ', style: TextStyle(fontSize: 18)),
                            Expanded(child: Text(q.hint, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Color(0xFF7A5A00), height: 1.4))),
                          ]),
                        ),
                      ],
                      const SizedBox(height: 16),
                      ...List.generate(q.options.length, (i) {
                        final option = q.options[i];
                        final isCorrect = option == q.answer;
                        final isSelected = _selected == i;
                        final emotion = kEmotions.where((e) => e.name == option).toList();
                        final emoji = emotion.isNotEmpty ? emotion.first.emoji : 'ðŸ’¬';
                        return _optionButton(
                          label: option,
                          emoji: emoji,
                          color: _levelColor,
                          correct: _answered && isCorrect,
                          wrong: _answered && isSelected && !isCorrect,
                          neutral: _answered && !isCorrect && !isSelected,
                          onTap: () => _pick(option),
                        );
                      }),
                      if (_answered) ...[
                        const SizedBox(height: 6),
                        _feedbackCard(q),
                        const SizedBox(height: 14),
                        SizedBox(
                          width: double.infinity,
                          height: 54,
                          child: GestureDetector(
                            onTap: _next,
                            child: Container(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(colors: [_levelColor, Color.lerp(_levelColor, Colors.black, 0.15)!]),
                                borderRadius: BorderRadius.circular(18),
                                boxShadow: [BoxShadow(color: _levelColor.withValues(alpha: 0.4), blurRadius: 0, offset: const Offset(0, 5))],
                              ),
                              child: Center(child: Text(_index == _questions.length - 1 ? 'See My Score' : 'Next Question', style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w900))),
                            ),
                          ),
                        ),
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

  Widget _feedbackCard(_QuizQuestion q) {
    final wasCorrect = _selected != null && q.options[_selected!] == q.answer;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: wasCorrect ? const Color(0xFFEAF9F0) : const Color(0xFFFFF1F2),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: wasCorrect ? const Color(0xFF9ADDBB) : const Color(0xFFFFC7CD), width: 2),
      ),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(wasCorrect ? 'ðŸŽ‰' : 'ðŸŒ±', style: const TextStyle(fontSize: 26)),
        const SizedBox(width: 10),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(
              wasCorrect ? 'Great job! That\'s right!' : 'Good try! The answer is ${q.answer}.',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: AppColors.ink),
            ),
            const SizedBox(height: 4),
            Text(q.explanation, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.ink.withValues(alpha: 0.75), height: 1.4)),
          ]),
        ),
      ]),
    );
  }

  Widget _scorePill(IconData icon, Color color, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
      child: Row(children: [Icon(icon, color: color, size: 18), const SizedBox(width: 4), Text(text, style: const TextStyle(fontWeight: FontWeight.w900, color: AppColors.ink))]),
    );
  }

  Widget _optionButton({required String label, required String emoji, required Color color, required bool correct, required bool wrong, required bool neutral, required VoidCallback onTap}) {
    Color bg = Colors.white;
    Color border = color.withValues(alpha: 0.25);
    Color text = AppColors.ink;
    IconData? icon;
    if (correct) {
      bg = const Color(0xFFE8F8EF);
      border = const Color(0xFF5CD38F);
      text = const Color(0xFF2E8B5E);
      icon = Icons.check_circle_rounded;
    } else if (wrong) {
      bg = const Color(0xFFFFEBEE);
      border = const Color(0xFFFF8A80);
      text = const Color(0xFFD84343);
      icon = Icons.cancel_rounded;
    } else if (neutral) {
      bg = Colors.white.withValues(alpha: 0.6);
      text = AppColors.ink.withValues(alpha: 0.45);
    }
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(18), border: Border.all(color: border, width: 2.5), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 0, offset: const Offset(0, 4))]),
          child: Row(children: [
            Container(width: 40, height: 40, decoration: BoxDecoration(color: color.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(12)), child: Center(child: Text(emoji, style: const TextStyle(fontSize: 22)))),
            const SizedBox(width: 12),
            Expanded(child: Text(label, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: text))),
            if (icon != null) Icon(icon, color: border),
          ]),
        ),
      ),
    );
  }
}

class _QuizResultScreen extends StatelessWidget {
  final String difficultyName;
  final Color color;
  final int score;
  final int maxScore;
  final int correctCount;
  final int total;
  final int hintsUsed;
  final VoidCallback onPlayAgain;
  const _QuizResultScreen({required this.difficultyName, required this.color, required this.score, required this.maxScore, required this.correctCount, required this.total, required this.hintsUsed, required this.onPlayAgain});

  @override
  Widget build(BuildContext context) {
    final ratio = total == 0 ? 0.0 : correctCount / total;
    final stars = ratio >= 0.9 ? 3 : ratio >= 0.6 ? 2 : 1;
    final msg = ratio >= 0.9
        ? 'Amazing! You really understand feelings!'
        : ratio >= 0.6
            ? 'Great work! You are learning so much!'
            : 'Nice try! Practice makes you a feelings star!';
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(gradient: LinearGradient(colors: [Color.lerp(color, Colors.white, 0.7)!, const Color(0xFFFFF6D8)], begin: Alignment.topCenter, end: Alignment.bottomCenter)),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.96), borderRadius: BorderRadius.circular(32), border: Border.all(color: Colors.white, width: 3), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.12), blurRadius: 16, offset: const Offset(0, 8))]),
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  Text(stars == 3 ? 'ðŸ†' : 'ðŸŒŸ', style: const TextStyle(fontSize: 60)),
                  const SizedBox(height: 10),
                  Text('$difficultyName Quiz Done!', textAlign: TextAlign.center, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: AppColors.ink)),
                  const SizedBox(height: 10),
                  Row(mainAxisAlignment: MainAxisAlignment.center, children: List.generate(3, (i) => Icon(Icons.star_rounded, size: 44, color: i < stars ? const Color(0xFFFFC107) : const Color(0xFFDDD6EE)))),
                  const SizedBox(height: 14),
                  _statRow('Score', '$score / $maxScore', color),
                  const SizedBox(height: 8),
                  _statRow('Correct', '$correctCount / $total', const Color(0xFF4FCB6A)),
                  const SizedBox(height: 8),
                  _statRow('Hints used', '$hintsUsed', const Color(0xFFFFA000)),
                  const SizedBox(height: 14),
                  Text(msg, textAlign: TextAlign.center, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.ink.withValues(alpha: 0.75), height: 1.45)),
                  const SizedBox(height: 20),
                  SizedBox(width: double.infinity, height: 54, child: GestureDetector(onTap: onPlayAgain, child: Container(decoration: BoxDecoration(gradient: LinearGradient(colors: [color, Color.lerp(color, Colors.black, 0.15)!]), borderRadius: BorderRadius.circular(18)), child: const Center(child: Text('Play Again', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w900)))))),
                  const SizedBox(height: 8),
                  TextButton(onPressed: () { Navigator.pop(context); }, child: const Text('Back to Dashboard', style: TextStyle(fontWeight: FontWeight.w800, color: AppColors.deepPurple))),
                ]),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _statRow(String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(color: color.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(14)),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.ink)),
        Text(value, style: TextStyle(fontWeight: FontWeight.w900, color: color, fontSize: 16)),
      ]),
    );
  }
}

