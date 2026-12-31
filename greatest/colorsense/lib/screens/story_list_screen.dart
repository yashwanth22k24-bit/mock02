import 'package:material_ui/material_ui.dart';
import '../data/story_data.dart';
import '../models/story.dart';
import '../theme/app_theme.dart';
import '../widgets/colorful_background.dart';
import 'story_player_screen.dart';

class StoryListScreen extends StatelessWidget {
  const StoryListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ColorfulBackground(
        gradientColors: const [
          Color(0xFFFFF0D6),
          Color(0xFFFFE4EF),
          Color(0xFFDFF2FF),
          Color(0xFFDFF7EA),
        ],
        showHills: true,
        child: Column(
          children: [
            SafeArea(
              bottom: false,
              child: Padding(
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
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Story Time', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: AppColors.ink)),
                          SizedBox(height: 2),
                          Text('10 stories • chapters • choices • 2 endings', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.deepPurple)),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.85), shape: BoxShape.circle),
                      child: const Text('📚', style: TextStyle(fontSize: 24)),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                itemCount: kEmotionStories.length,
                separatorBuilder: (context, index) => const SizedBox(height: 14),
                itemBuilder: (context, index) {
                  final story = kEmotionStories[index];
                  return _StoryCard(
                    story: story,
                    index: index,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => StoryPlayerScreen(story: story)),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StoryCard extends StatelessWidget {
  final EmotionStory story;
  final int index;
  final VoidCallback onTap;
  const _StoryCard({required this.story, required this.index, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(26),
          boxShadow: [BoxShadow(color: story.darkColor.withValues(alpha: 0.2), blurRadius: 12, offset: const Offset(0, 6))],
        ),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.96),
            borderRadius: BorderRadius.circular(26),
            border: Border.all(color: Colors.white, width: 3),
          ),
          child: Row(
            children: [
              Container(
                width: 74,
                height: 74,
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [Color.lerp(story.color, Colors.white, 0.25)!, story.darkColor], begin: Alignment.topLeft, end: Alignment.bottomRight),
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: Colors.white, width: 3),
                  boxShadow: [BoxShadow(color: story.darkColor.withValues(alpha: 0.35), blurRadius: 0, offset: const Offset(0, 4))],
                ),
                child: Center(child: Text(story.characterEmoji, style: const TextStyle(fontSize: 36))),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(color: story.color.withValues(alpha: 0.35), borderRadius: BorderRadius.circular(10)),
                          child: Text('${story.emoji} ${story.emotionName}',
                              style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: story.darkColor)),
                        ),
                        const Spacer(),
                        Text('#${index + 1}', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: AppColors.ink.withValues(alpha: 0.35))),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(story.title,
                        style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w900, color: AppColors.ink, height: 1.2)),
                    const SizedBox(height: 4),
                    Text('with ${story.characterName} • tap to read',
                        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.ink.withValues(alpha: 0.6))),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [story.color, story.darkColor]),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.play_arrow_rounded, color: Colors.white, size: 26),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

