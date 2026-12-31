import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';
import '../models/story.dart';
import '../models/sound_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/sound_controls_bar.dart';
import '../widgets/story_scene_background.dart';

class StoryPlayerScreen extends StatefulWidget {
  final EmotionStory story;
  const StoryPlayerScreen({super.key, required this.story});

  @override
  State<StoryPlayerScreen> createState() => _StoryPlayerScreenState();
}

class _StoryPlayerScreenState extends State<StoryPlayerScreen> with TickerProviderStateMixin {
  late final AnimationController _bobController;
  late final AnimationController _pulseController;
  late final AnimationController _textController;

  int _chapterIndex = 0;
  bool _showResponse = false;
  int _choiceIndex = -1;
  bool _narrating = false;

  // mission state
  bool _missionAnswered = false;
  int _missionPick = -1;

  EmotionStory get story => widget.story;
  StoryChapter get chapter => story.chapters[_chapterIndex];

  @override
  void initState() {
    super.initState();
    _bobController = AnimationController(vsync: this, duration: const Duration(milliseconds: 1800))..repeat(reverse: true);
    _pulseController = AnimationController(vsync: this, duration: const Duration(milliseconds: 900))..repeat(reverse: true);
    _textController = AnimationController(vsync: this, duration: const Duration(milliseconds: 500))..forward();
  }

  void _playNarration() async {
    if (_narrating) return;
    setState(() => _narrating = true);
    final text = _currentNarration();
    SoundController.instance.startStoryVoice(text);
    final ms = (text.length * 40).clamp(1600, 6500);
    await Future.delayed(Duration(milliseconds: ms));
    if (!mounted) return;
    SoundController.instance.stopStoryVoice();
    setState(() => _narrating = false);
  }

  String _currentNarration() {
    if (_missionAnswered && chapter.mission != null) return chapter.mission!.successResponse;
    if (_showResponse && _choiceIndex >= 0 && _choiceIndex < chapter.choices.length) {
      return chapter.choices[_choiceIndex].response;
    }
    return chapter.narration;
  }

  String _currentCharLine() {
    if (_missionAnswered && chapter.mission != null) return chapter.mission!.successLine;
    if (_showResponse && _choiceIndex >= 0 && _choiceIndex < chapter.choices.length) {
      return chapter.choices[_choiceIndex].responseLine;
    }
    return chapter.characterLine;
  }

  void _replayNarration() {
    if (_narrating) return;
    _playNarration();
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Narrating the story...', style: TextStyle(fontWeight: FontWeight.w700)),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        backgroundColor: story.darkColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );
  }

  @override
  void dispose() {
    SoundController.instance.stopStoryVoice();
    _bobController.dispose();
    _pulseController.dispose();
    _textController.dispose();
    super.dispose();
  }

  void _pickChoice(int index) {
    setState(() {
      _choiceIndex = index;
      _showResponse = true;
    });
    _textController.forward(from: 0);
    _playNarration();
  }

  void _goToChapter(int index) {
    if (index < 0 || index >= story.chapters.length) {
      Navigator.pop(context);
      return;
    }
    setState(() {
      _chapterIndex = index;
      _showResponse = false;
      _choiceIndex = -1;
      _missionAnswered = false;
      _missionPick = -1;
    });
    _textController.forward(from: 0);
    _playNarration();
  }

  void _nextFromChoice() {
    final next = chapter.choices[_choiceIndex].nextChapter;
    _goToChapter(next);
  }

  void _pickMission(int index) {
    setState(() {
      _missionPick = index;
      _missionAnswered = true;
    });
    _textController.forward(from: 0);
    _playNarration();
  }

  void _continueAfterMission() {
    // mission chapters in our data have a continue choice pointing to next chapter
    final next = chapter.choices.isNotEmpty ? chapter.choices.first.nextChapter : _chapterIndex + 1;
    _goToChapter(next);
  }

  void _restart() {
    _goToChapter(0);
  }

  @override
  Widget build(BuildContext context) {
    final narration = _currentNarration();
    final charLine = _currentCharLine();

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color.lerp(story.color, Colors.white, 0.45)!,
              Color.lerp(story.color, Colors.white, 0.2)!,
              const Color(0xFFFFF5D9),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(context),
              _buildProgress(),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildChapterTitle(),
                      const SizedBox(height: 10),
                      _buildScene(narration, charLine),
                      const SizedBox(height: 14),
                      _buildNarrationCard(narration),
                      const SizedBox(height: 16),
                      _buildInteractiveArea(),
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

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 8, 16, 4),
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
              child: Icon(Icons.arrow_back_rounded, color: story.darkColor),
            ),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(story.title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: AppColors.ink)),
                Text(
                  'Voice: ${SoundController.instance.selectedStoryVoice}',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: story.darkColor,
                  ),
                ),
                const SizedBox(height: 2),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                  decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.7), borderRadius: BorderRadius.circular(20)),
                  child: Text('${story.emoji} Feeling ${story.emotionName}',
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: story.darkColor)),
                ),
              ],
            ),
          ),
          const SoundMuteButton(),
          const SizedBox(width: 4),
          GestureDetector(
            onTap: _replayNarration,
            child: AnimatedBuilder(
              animation: _pulseController,
              builder: (context, child) {
                final scale = _narrating ? (0.95 + _pulseController.value * 0.1) : 1.0;
                return Transform.scale(scale: scale, child: child);
              },
              child: Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [story.color, story.darkColor]),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                  boxShadow: [BoxShadow(color: story.darkColor.withValues(alpha: 0.35), blurRadius: 0, offset: const Offset(0, 4))],
                ),
                child: Icon(_narrating ? Icons.volume_up_rounded : Icons.play_arrow_rounded, color: Colors.white, size: 26),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProgress() {
    // show progress across 4 "steps" (ch1, ch2, ch3, ending) based on chapter index
    final total = story.chapters.length;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 6),
      child: Row(
        children: List.generate(total, (i) {
          final active = i <= _chapterIndex;
          final current = i == _chapterIndex;
          return Expanded(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              height: current ? 10 : 7,
              decoration: BoxDecoration(
                color: active ? story.darkColor : Colors.white.withValues(alpha: 0.6),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.white, width: 1),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildChapterTitle() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.75),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white, width: 2),
      ),
      child: Row(
        children: [
          Icon(chapter.isEnding ? Icons.emoji_events_rounded : Icons.auto_stories_rounded, color: story.darkColor, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              chapter.title,
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w900, color: story.darkColor),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScene(String narration, String charLine) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.white, width: 4),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.15), blurRadius: 16, offset: const Offset(0, 8))],
      ),
      child: StorySceneBackground(
        sceneType: story.sceneType,
        child: Stack(
          children: [
            Positioned(
              left: 20,
              bottom: 10,
              child: AnimatedBuilder(
                animation: _bobController,
                builder: (context, child) {
                  final bob = math.sin(_bobController.value * math.pi) * 8;
                  final tilt = (_showResponse || _missionAnswered) ? math.sin(_bobController.value * math.pi) * 0.03 : 0.0;
                  return Transform.translate(offset: Offset(0, -bob), child: Transform.rotate(angle: tilt, child: child));
                },
                child: _StoryCharacter(
                  emoji: story.characterEmoji,
                  color: story.color,
                  darkColor: story.darkColor,
                  mood: _showResponse || _missionAnswered ? 'happy' : chapter.mood,
                  speaking: _narrating,
                ),
              ),
            ),
            Positioned(
              right: 16,
              top: 18,
              left: 140,
              child: FadeTransition(
                opacity: _textController,
                child: _SpeechBubble(text: charLine, color: story.darkColor),
              ),
            ),
            if (_showResponse || _missionAnswered) ...[
              const Positioned(top: 16, left: 20, child: _Sparkle(size: 20)),
              const Positioned(top: 50, right: 120, child: _Sparkle(size: 14)),
              const Positioned(bottom: 120, right: 24, child: _Sparkle(size: 18)),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildNarrationCard(String narration) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.96),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white, width: 3),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.08), blurRadius: 10, offset: const Offset(0, 5))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(color: story.color.withValues(alpha: 0.35), borderRadius: BorderRadius.circular(12)),
                child: Icon(_narrating ? Icons.graphic_eq_rounded : Icons.menu_book_rounded, color: story.darkColor, size: 20),
              ),
              const SizedBox(width: 10),
              Text(_narrating ? 'Narrating...' : 'Story', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: story.darkColor)),
              const Spacer(),
              if (_narrating) _WaveBars(color: story.darkColor),
            ],
          ),
          const SizedBox(height: 12),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 350),
            child: Text(
              narration,
              key: ValueKey(narration),
              style: TextStyle(fontSize: 15, height: 1.55, fontWeight: FontWeight.w600, color: AppColors.ink.withValues(alpha: 0.85)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInteractiveArea() {
    if (chapter.isEnding) return _buildEnding();
    if (chapter.mission != null) return _buildMissionArea();
    return _buildChoicesArea();
  }

  Widget _buildChoicesArea() {
    if (_showResponse) {
      return Column(
        children: [
          _ResponseBanner(color: story.darkColor, label: 'Nice choice!'),
          const SizedBox(height: 14),
          _ChoiceButton(
            text: 'Continue the story',
            icon: Icons.arrow_forward_rounded,
            gradient: LinearGradient(colors: [story.color, story.darkColor]),
            onTap: _nextFromChoice,
          ),
        ],
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 10),
          child: Text(
            chapter.prompt.isNotEmpty ? chapter.prompt : 'What should ${story.characterName} do?',
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: AppColors.ink),
          ),
        ),
        ...List.generate(chapter.choices.length, (i) {
          final choice = chapter.choices[i];
          final colors = [
            [story.color, story.darkColor],
            [Color.lerp(story.color, Colors.white, 0.1)!, Color.lerp(story.darkColor, AppColors.deepPurple, 0.3)!],
          ];
          final pair = colors[i % colors.length];
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _ChoiceButton(
              text: choice.text,
              icon: i == 0 ? Icons.touch_app_rounded : Icons.favorite_rounded,
              gradient: LinearGradient(colors: pair),
              onTap: () => _pickChoice(i),
            ),
          );
        }),
        const SizedBox(height: 4),
        Center(
          child: Text('Tap a choice to continue the story!',
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.ink.withValues(alpha: 0.55))),
        ),
      ],
    );
  }

  Widget _buildMissionArea() {
    final mission = chapter.mission!;
    if (_missionAnswered) {
      final wasHelpful = _missionPick == mission.helpfulIndex;
      return Column(
        children: [
          _ResponseBanner(
            color: wasHelpful ? const Color(0xFF43B97A) : story.darkColor,
            label: wasHelpful ? 'Great friendship choice! +10 kindness points' : 'You tried to help! Kindness matters.',
            icon: wasHelpful ? Icons.favorite_rounded : Icons.emoji_people_rounded,
          ),
          const SizedBox(height: 14),
          _ChoiceButton(
            text: 'Continue the story',
            icon: Icons.arrow_forward_rounded,
            gradient: LinearGradient(colors: [story.color, story.darkColor]),
            onTap: _continueAfterMission,
          ),
        ],
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [Color(0xFFE6F9EF), Color(0xFFD8F2FF)]),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: Colors.white, width: 3),
            boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 8, offset: const Offset(0, 4))],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(color: const Color(0xFF5CD38F), borderRadius: BorderRadius.circular(14)),
                    child: const Icon(Icons.volunteer_activism_rounded, color: Colors.white, size: 24),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(mission.title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: Color(0xFF2E8B5E))),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(mission.description,
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.ink.withValues(alpha: 0.8), height: 1.4)),
            ],
          ),
        ),
        const SizedBox(height: 12),
        ...List.generate(mission.options.length, (i) {
          final isKindest = i == mission.helpfulIndex;
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: _ChoiceButton(
              text: mission.options[i],
              icon: isKindest ? Icons.star_rounded : Icons.chat_bubble_rounded,
              gradient: LinearGradient(
                colors: isKindest
                    ? [const Color(0xFF7BE3B0), const Color(0xFF3FCA84)]
                    : [Color.lerp(story.color, Colors.white, 0.1)!, story.darkColor],
              ),
              onTap: () => _pickMission(i),
            ),
          );
        }),
        Center(
          child: Text('Pick how to help your friend!',
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.ink.withValues(alpha: 0.55))),
        ),
      ],
    );
  }

  Widget _buildEnding() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: [Color.lerp(story.color, Colors.white, 0.5)!, Color.lerp(story.color, Colors.white, 0.75)!]),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: Colors.white, width: 3),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Text(story.emoji, style: const TextStyle(fontSize: 44)),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(chapter.endingLabel ?? 'The End',
                            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: story.darkColor)),
                        const SizedBox(height: 4),
                        Text("You explored ${story.emotionName} with ${story.characterName}!",
                            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.ink.withValues(alpha: 0.75))),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.7), borderRadius: BorderRadius.circular(14)),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.auto_awesome, color: Color(0xFFFFA726), size: 20),
                    const SizedBox(width: 6),
                    Text('You finished the story!', style: TextStyle(fontWeight: FontWeight.w800, color: story.darkColor)),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _ChoiceButton(
                text: 'Play Again',
                icon: Icons.replay_rounded,
                gradient: LinearGradient(colors: [story.color, story.darkColor]),
                onTap: _restart,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _ChoiceButton(
                text: 'More Stories',
                icon: Icons.grid_view_rounded,
                gradient: const LinearGradient(colors: [Color(0xFF8EC5FF), Color(0xFF5A9CFF)]),
                onTap: () => Navigator.pop(context),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _ResponseBanner extends StatelessWidget {
  final Color color;
  final String label;
  final IconData icon;
  const _ResponseBanner({required this.color, required this.label, this.icon = Icons.check_circle_rounded});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withValues(alpha: 0.3), width: 2),
      ),
      child: Row(
        children: [
          Icon(icon, color: color),
          const SizedBox(width: 10),
          Expanded(child: Text(label, style: TextStyle(fontWeight: FontWeight.w800, color: color, fontSize: 14))),
        ],
      ),
    );
  }
}

class _StoryCharacter extends StatelessWidget {
  final String emoji;
  final Color color;
  final Color darkColor;
  final String mood;
  final bool speaking;
  const _StoryCharacter({required this.emoji, required this.color, required this.darkColor, required this.mood, required this.speaking});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 130,
      height: 150,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            bottom: 0,
            child: Container(
              width: 90,
              height: 20,
              decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.15), borderRadius: BorderRadius.circular(20)),
            ),
          ),
          Positioned(
            bottom: 8,
            child: Container(
              width: 110,
              height: 120,
              decoration: BoxDecoration(
                gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight,
                    colors: [Color.lerp(color, Colors.white, 0.5)!, color, darkColor.withValues(alpha: 0.8)]),
                borderRadius: BorderRadius.circular(55),
                border: Border.all(color: Colors.white, width: 4),
                boxShadow: [BoxShadow(color: darkColor.withValues(alpha: 0.4), blurRadius: 0, offset: const Offset(0, 6))],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(emoji, style: const TextStyle(fontSize: 46)),
                  const SizedBox(height: 4),
                  _MoodFace(mood: mood),
                ],
              ),
            ),
          ),
          if (speaking)
            Positioned(
              top: 0,
              right: 10,
              child: Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, border: Border.all(color: color, width: 2)),
                child: Icon(Icons.volume_up_rounded, color: darkColor, size: 16),
              ),
            ),
        ],
      ),
    );
  }
}

class _MoodFace extends StatelessWidget {
  final String mood;
  const _MoodFace({required this.mood});
  @override
  Widget build(BuildContext context) {
    final icon = switch (mood) {
      'happy' || 'excited' || 'loved' || 'proud' => Icons.sentiment_very_satisfied_rounded,
      'sad' => Icons.sentiment_dissatisfied_rounded,
      'angry' => Icons.sentiment_very_dissatisfied_rounded,
      'scared' || 'surprised' => Icons.sentiment_neutral_rounded,
      'calm' => Icons.sentiment_satisfied_rounded,
      'silly' => Icons.sentiment_very_satisfied_rounded,
      _ => Icons.sentiment_satisfied_rounded,
    };
    return Icon(icon, color: Colors.white, size: 26);
  }
}

class _SpeechBubble extends StatelessWidget {
  final String text;
  final Color color;
  const _SpeechBubble({required this.text, required this.color});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.96),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: color.withValues(alpha: 0.25), width: 2),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 8, offset: const Offset(0, 4))],
      ),
      child: Text(
        '"$text"',
        style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: AppColors.ink.withValues(alpha: 0.85), height: 1.35),
      ),
    );
  }
}

class _ChoiceButton extends StatefulWidget {
  final String text;
  final IconData icon;
  final Gradient gradient;
  final VoidCallback onTap;
  const _ChoiceButton({required this.text, required this.icon, required this.gradient, required this.onTap});

  @override
  State<_ChoiceButton> createState() => _ChoiceButtonState();
}

class _ChoiceButtonState extends State<_ChoiceButton> {
  bool _pressed = false;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapCancel: () => setState(() => _pressed = false),
      onTapUp: (_) { setState(() => _pressed = false); widget.onTap(); },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        margin: EdgeInsets.only(top: _pressed ? 4 : 0),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        decoration: BoxDecoration(
          gradient: widget.gradient,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white.withValues(alpha: 0.7), width: 2),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.15), blurRadius: 0, offset: Offset(0, _pressed ? 2 : 5))],
        ),
        child: Row(
          children: [
            Icon(widget.icon, color: Colors.white, size: 22),
            const SizedBox(width: 12),
            Expanded(child: Text(widget.text, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w800))),
            const Icon(Icons.arrow_forward_rounded, color: Colors.white, size: 20),
          ],
        ),
      ),
    );
  }
}

class _WaveBars extends StatefulWidget {
  final Color color;
  const _WaveBars({required this.color});
  @override
  State<_WaveBars> createState() => _WaveBarsState();
}

class _WaveBarsState extends State<_WaveBars> with SingleTickerProviderStateMixin {
  late final AnimationController _c;
  @override
  void initState() { super.initState(); _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 700))..repeat(); }
  @override
  void dispose() { _c.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      builder: (context, _) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(4, (i) {
            final v = (math.sin((_c.value * 2 * math.pi) + i * 0.8) + 1) / 2;
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 2),
              width: 5,
              height: 10 + v * 14,
              decoration: BoxDecoration(color: widget.color, borderRadius: BorderRadius.circular(4)),
            );
          }),
        );
      },
    );
  }
}

class _Sparkle extends StatefulWidget {
  final double size;
  const _Sparkle({required this.size});
  @override
  State<_Sparkle> createState() => _SparkleState();
}

class _SparkleState extends State<_Sparkle> with SingleTickerProviderStateMixin {
  late final AnimationController _c;
  @override
  void initState() { super.initState(); _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200))..repeat(reverse: true); }
  @override
  void dispose() { _c.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      builder: (context, _) => Transform.scale(
        scale: 0.7 + _c.value * 0.5,
        child: Opacity(opacity: 0.5 + _c.value * 0.5, child: Icon(Icons.star_rounded, color: const Color(0xFFFFF59D), size: widget.size)),
      ),
    );
  }
}
