import 'package:material_ui/material_ui.dart';
import '../../theme/app_theme.dart';
import '../../widgets/colorful_background.dart';
import 'emotion_match_game.dart';
import 'memory_cards_game.dart';
import 'expression_guessing_game.dart';
import 'feeling_puzzle_game.dart';
import 'situation_match_game.dart';
import 'mirror_match_game.dart';
import 'emotion_pattern_puzzle_game.dart';
import 'clue_guess_game.dart';

class GamesHubScreen extends StatelessWidget {
  const GamesHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final games = <_GameInfo>[
      _GameInfo('Emotion Match', 'Match the face to the feeling', Icons.join_inner_rounded, const Color(0xFFFF8FA3), const Color(0xFFFF6B8A), '🎯', const EmotionMatchGame()),
      _GameInfo('Memory Cards', 'Flip and find the pairs', Icons.grid_view_rounded, const Color(0xFF8EC5FF), const Color(0xFF5A9CFF), '🃏', const MemoryCardsGame()),
      _GameInfo('Expression Guessing', 'Guess the feeling from the face', Icons.face_retouching_natural, const Color(0xFFFFCC80), const Color(0xFFFFA94D), '🤔', const ExpressionGuessingGame()),
      _GameInfo('Feeling Puzzle', 'Pick the missing feeling piece', Icons.extension_rounded, const Color(0xFFA5D6A7), const Color(0xFF66BB6A), '🧩', const FeelingPuzzleGame()),
      _GameInfo('Situation Match', 'Match the situation to the feeling', Icons.link_rounded, const Color(0xFFCE93D8), const Color(0xFFAB47BC), '🔗', const SituationMatchGame()),
      _GameInfo('Mirror Match', 'Find the same feeling face', Icons.compare_rounded, const Color(0xFF80DEEA), const Color(0xFF26C6DA), '🪞', const MirrorMatchGame()),
      _GameInfo('Pattern Puzzle', 'Complete the emotion pattern', Icons.auto_awesome_mosaic_rounded, const Color(0xFFFFAB91), const Color(0xFFFF7043), '✨', const EmotionPatternPuzzleGame()),
      _GameInfo('Clue Guess', 'Use clues to guess the emotion', Icons.search_rounded, const Color(0xFFB39DDB), const Color(0xFF7E57C2), '🔍', const ClueGuessGame()),
    ];

    return Scaffold(
      body: ColorfulBackground(
        gradientColors: const [Color(0xFFEAF6FF), Color(0xFFF4E9FF), Color(0xFFFFF2D9)],
        showHills: true,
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
                        width: 42, height: 42,
                        decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.9), shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 2), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 6, offset: const Offset(0,3))]),
                        child: const Icon(Icons.arrow_back_rounded, color: AppColors.deepPurple),
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Expanded(
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text('Play Games', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: AppColors.ink)),
                        SizedBox(height: 2),
                        Text('8 fun emotion games!', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.deepPurple)),
                      ]),
                    ),
                    const Text('🎮', style: TextStyle(fontSize: 30)),
                  ],
                ),
              ),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                  itemCount: games.length,
                  separatorBuilder: (context, index) => const SizedBox(height: 12),
                  itemBuilder: (context, i) {
                    final g = games[i];
                    return GestureDetector(
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => g.screen)),
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.96),
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(color: Colors.white, width: 3),
                          boxShadow: [BoxShadow(color: g.dark.withValues(alpha: 0.18), blurRadius: 10, offset: const Offset(0, 5))],
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 62, height: 62,
                              decoration: BoxDecoration(gradient: LinearGradient(colors: [g.color, g.dark], begin: Alignment.topLeft, end: Alignment.bottomRight), borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.white, width: 2)),
                              child: Center(child: Text(g.emoji, style: const TextStyle(fontSize: 30))),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                Text(g.title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: AppColors.ink)),
                                const SizedBox(height: 4),
                                Text(g.subtitle, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.ink.withValues(alpha: 0.65))),
                              ]),
                            ),
                            Container(width: 40, height: 40, decoration: BoxDecoration(color: g.color.withValues(alpha: 0.25), shape: BoxShape.circle), child: Icon(Icons.play_arrow_rounded, color: g.dark)),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GameInfo {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final Color dark;
  final String emoji;
  final Widget screen;
  const _GameInfo(this.title, this.subtitle, this.icon, this.color, this.dark, this.emoji, this.screen);
}

