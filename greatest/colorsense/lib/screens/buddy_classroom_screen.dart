import 'package:material_ui/material_ui.dart';
import '../models/emotion.dart';
import '../models/sound_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/colorful_background.dart';
import '../widgets/emotion_character.dart';
import '../widgets/talking_buddy.dart';

class LessonQuestion {
  final String question;
  final List<String> options;
  final int correctIndex;
  final String praise;
  final String nudge;

  const LessonQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.praise,
    required this.nudge,
  });
}

class BuddyClassroomScreen extends StatefulWidget {
  const BuddyClassroomScreen({super.key});

  @override
  State<BuddyClassroomScreen> createState() => _BuddyClassroomScreenState();
}

class _BuddyClassroomScreenState extends State<BuddyClassroomScreen> {
  int _step = 0; // 0 intro, 1 teach, 2 question, 3 celebrate
  int _lessonIndex = 0;
  int _score = 0;
  int? _selected;
  bool _answered = false;

  // Pick 5 emotions for a mini-lesson session
  final List<Emotion> _lessons = [
    kEmotions[0], // Happy
    kEmotions[1], // Sad
    kEmotions[2], // Angry
    kEmotions[4], // Surprised
    kEmotions[6], // Calm
  ];

  late final List<LessonQuestion> _questions = [
    LessonQuestion(
      question: 'Which face shows someone is HAPPY?',
      options: ['A big smile', 'Tears and a frown', 'Tight angry lips'],
      correctIndex: 0,
      praise: 'Yes! A big smile means happy!',
      nudge: 'Look for the big smile. That means happy!',
    ),
    LessonQuestion(
      question: 'When you feel SAD, what can help?',
      options: ['Talk to someone you trust', 'Hide your feelings forever', 'Yell at a friend'],
      correctIndex: 0,
      praise: 'Exactly! Talking to someone helps when you feel sad.',
      nudge: 'Talking to someone you trust is a kind choice.',
    ),
    LessonQuestion(
      question: 'What can you do when you feel ANGRY?',
      options: ['Take 5 slow breaths', 'Throw things', 'Be mean'],
      correctIndex: 0,
      praise: 'Great choice! Slow breaths help calm angry feelings.',
      nudge: 'Slow breaths can help your body calm down.',
    ),
    LessonQuestion(
      question: 'Which clue shows SURPRISE?',
      options: ['Wide eyes and an O-shaped mouth', 'Sleepy closed eyes', 'A proud tall pose'],
      correctIndex: 0,
      praise: 'You got it! Wide eyes and an "O" mouth show surprise!',
      nudge: 'Surprise often looks like wide eyes and an open mouth.',
    ),
    LessonQuestion(
      question: 'What helps you feel CALM?',
      options: ['Slow breathing and a quiet moment', 'Jumping and shouting', 'Rushing around fast'],
      correctIndex: 0,
      praise: 'Yes! Slow breathing helps you feel calm and peaceful.',
      nudge: 'A quiet moment and slow breathing can help you feel calm.',
    ),
  ];

  Emotion get _emotion => _lessons[_lessonIndex];
  LessonQuestion get _q => _questions[_lessonIndex];

  @override
  void dispose() {
    SoundController.instance.stopStoryVoice();
    super.dispose();
  }

  void _next() {
    SoundController.instance.playTapSfx();
    setState(() {
      if (_step == 0) {
        _step = 1;
      } else if (_step == 1) {
        _step = 2;
      } else if (_step == 2) {
        if (!_answered) return;
        _step = 3;
      } else if (_step == 3) {
        if (_lessonIndex < _lessons.length - 1) {
          _lessonIndex++;
          _step = 1;
          _selected = null;
          _answered = false;
        } else {
          // finished
          _step = 4;
          SoundController.instance.playCelebrationSfx();
        }
      }
    });
    SoundController.instance.speakBuddy(_buddyMessage);
  }

  void _answer(int i) {
    if (_answered) return;
    final correct = i == _q.correctIndex;
    if (correct) {
      SoundController.instance.playSuccessSfx();
    } else {
      SoundController.instance.playTapSfx();
    }
    setState(() {
      _selected = i;
      _answered = true;
      if (correct) _score++;
    });
    SoundController.instance.speakBuddy(_buddyMessage);
  }

  void _restart() {
    setState(() {
      _step = 0;
      _lessonIndex = 0;
      _score = 0;
      _selected = null;
      _answered = false;
    });
  }

  String get _buddyMessage {
    if (_step == 0) {
      return "Hi! I'm Rainbow Buddy! Let's learn about feelings together. Are you ready?";
    } else if (_step == 1) {
      return "This is ${_emotion.name}! ${_emotion.buddyMessage}";
    } else if (_step == 2) {
      if (!_answered) return "Let's try a question! ${_q.question}";
      final correct = _selected == _q.correctIndex;
      return correct ? _q.praise : _q.nudge;
    } else if (_step == 3) {
      return "Great job learning about ${_emotion.name}! You're doing amazing!";
    } else {
      return "You finished the lesson! You got $_score out of ${_lessons.length}. I'm so proud of you!";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ColorfulBackground(
        gradientColors: const [Color(0xFFE6F6FF), Color(0xFFFFF0F6), Color(0xFFFFF6D8)],
        showHills: true,
        child: SafeArea(
          child: Column(
            children: [
              _buildTopBar(context),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                  child: Column(
                    children: [
                      const SizedBox(height: 6),
                      TalkingBuddy(
                        message: _buddyMessage,
                        size: 170,
                        talking: _step != 4,
                      ),
                      const SizedBox(height: 20),
                      if (_step == 0) _buildIntroCard(),
                      if (_step == 1) _buildTeachCard(),
                      if (_step == 2) _buildQuestionCard(),
                      if (_step == 3) _buildMiniCelebrate(),
                      if (_step == 4) _buildFinalCelebrate(),
                      const SizedBox(height: 18),
                      if (_step != 2 || _answered) _buildActionButton(),
                      if (_step == 2 && !_answered)
                        Text('Tap an answer to help Buddy!', style: TextStyle(fontWeight: FontWeight.w700, color: AppColors.ink.withValues(alpha: 0.6))),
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

  Widget _buildTopBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 8, 16, 0),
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
              ),
              child: const Icon(Icons.arrow_back_rounded, color: AppColors.deepPurple),
            ),
          ),
          const SizedBox(width: 6),
          const Expanded(
            child: Text('Buddy\'s Class', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: AppColors.ink)),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.85), borderRadius: BorderRadius.circular(20)),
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
    );
  }

  Widget _card({required Widget child, Color? color}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: color ?? Colors.white.withValues(alpha: 0.96),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: Colors.white, width: 3),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 14, offset: const Offset(0, 6))],
      ),
      child: child,
    );
  }

  Widget _buildIntroCard() {
    return _card(
      child: Column(
        children: [
          const Text('Learn 5 Feelings', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: AppColors.ink)),
          const SizedBox(height: 8),
          Text(
            'Buddy will teach you about feelings, ask you questions, and cheer for you!',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 15, height: 1.45, fontWeight: FontWeight.w600, color: AppColors.ink.withValues(alpha: 0.75)),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            alignment: WrapAlignment.center,
            children: _lessons.map((e) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(color: e.color.withValues(alpha: 0.35), borderRadius: BorderRadius.circular(16)),
              child: Text('${e.emoji} ${e.name}', style: const TextStyle(fontWeight: FontWeight.w800, color: AppColors.ink)),
            )).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildTeachCard() {
    final e = _emotion;
    return _card(
      color: Color.lerp(e.color, Colors.white, 0.7),
      child: Column(
        children: [
          Text('Feeling: ${e.name} ${e.emoji}', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: e.darkColor)),
          const SizedBox(height: 6),
          Text(e.tagline, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.ink.withValues(alpha: 0.75))),
          const SizedBox(height: 14),
          EmotionCharacter(emotion: e, size: 150),
          const SizedBox(height: 14),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.85), borderRadius: BorderRadius.circular(18)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('When you might feel this:', style: TextStyle(fontWeight: FontWeight.w900, color: AppColors.ink)),
                const SizedBox(height: 8),
                for (final ex in e.examples.take(2))
                  Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text('• ', style: TextStyle(color: e.darkColor, fontWeight: FontWeight.w900, fontSize: 16)),
                      Expanded(child: Text(ex, style: TextStyle(fontWeight: FontWeight.w600, color: AppColors.ink.withValues(alpha: 0.8), height: 1.35))),
                    ]),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuestionCard() {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Buddy\'s Question', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: AppColors.deepPurple.withValues(alpha: 0.8))),
          const SizedBox(height: 6),
          Text(_q.question, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: AppColors.ink, height: 1.3)),
          const SizedBox(height: 14),
          for (int i = 0; i < _q.options.length; i++) _answerOption(i),
        ],
      ),
    );
  }

  Widget _answerOption(int i) {
    final isCorrect = i == _q.correctIndex;
    final isSelected = _selected == i;
    Color bg = const Color(0xFFF8F6FF);
    Color border = const Color(0xFFE6DFF5);
    if (_answered && isCorrect) { bg = const Color(0xFFE8F8EF); border = const Color(0xFF5CD38F); }
    else if (_answered && isSelected) { bg = const Color(0xFFFFEBEE); border = const Color(0xFFFF8A80); }

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: GestureDetector(
        onTap: () => _answer(i),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(16), border: Border.all(color: border, width: 2)),
          child: Row(
            children: [
              Expanded(child: Text(_q.options[i], style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.ink))),
              if (_answered && isCorrect) const Icon(Icons.check_circle_rounded, color: Color(0xFF5CD38F)),
              if (_answered && isSelected && !isCorrect) const Icon(Icons.cancel_rounded, color: Color(0xFFFF8A80)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMiniCelebrate() {
    final correct = _selected == _q.correctIndex;
    return _card(
      color: correct ? const Color(0xFFEAF9F1) : const Color(0xFFFFF6E6),
      child: Column(
        children: [
          Text(correct ? '🎉 Awesome!' : '⭐ Nice Try!', style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: AppColors.ink)),
          const SizedBox(height: 8),
          Text(
            correct ? 'You earned a star for understanding ${_emotion.name}!' : 'You are learning! Let\'s keep going together.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.ink.withValues(alpha: 0.75), height: 1.4),
          ),
        ],
      ),
    );
  }

  Widget _buildFinalCelebrate() {
    final ratio = _score / _lessons.length;
    final stars = ratio == 1 ? 3 : ratio >= 0.6 ? 2 : 1;
    return _card(
      color: const Color(0xFFFFF9E6),
      child: Column(
        children: [
          const Text('🎊', style: TextStyle(fontSize: 54)),
          const SizedBox(height: 8),
          const Text('Lesson Complete!', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: AppColors.ink)),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(3, (i) => Icon(Icons.star_rounded, size: 44, color: i < stars ? const Color(0xFFFFC107) : const Color(0xFFDDD6EE))),
          ),
          const SizedBox(height: 10),
          Text('You got $_score out of ${_lessons.length} correct!', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.deepPurple)),
          const SizedBox(height: 8),
          Text(
            ratio == 1 ? 'Perfect! You are a feelings superstar!' : 'You are learning so much. Keep it up!',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.ink.withValues(alpha: 0.75)),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton() {
    final label = switch (_step) {
      0 => "Let's Start!",
      1 => 'Ask Me a Question',
      2 => 'Yay!',
      3 => (_lessonIndex < _lessons.length - 1) ? 'Next Feeling' : 'Finish Lesson',
      _ => 'Play Again',
    };
    final icon = _step == 4 ? Icons.replay_rounded : Icons.arrow_forward_rounded;
    return SizedBox(
      width: double.infinity,
      height: 58,
      child: GestureDetector(
        onTap: _step == 4 ? _restart : _next,
        child: Container(
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [Color(0xFFFF9FBA), Color(0xFFFF6B8A)]),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white.withValues(alpha: 0.7), width: 2),
            boxShadow: [BoxShadow(color: const Color(0xFFFF6B8A).withValues(alpha: 0.35), blurRadius: 0, offset: const Offset(0, 5))],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(label, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w900)),
              const SizedBox(width: 8),
              Icon(icon, color: Colors.white),
            ],
          ),
        ),
      ),
    );
  }
}
