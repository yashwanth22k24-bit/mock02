import 'package:material_ui/material_ui.dart';
import '../theme/app_theme.dart';
import '../widgets/colorful_background.dart';
import '../widgets/rainbow_buddy.dart';
import '../widgets/fancy_widgets.dart';
import '../widgets/dashboard_card_art.dart';
import 'login_select_screen.dart';
import 'emotion_explorer_screen.dart';
import 'story_list_screen.dart';
import 'games/games_hub_screen.dart';
import 'detective_puzzle_screen.dart';
import 'buddy_classroom_screen.dart';
import 'emotion_quiz_screen.dart';
import '../models/progress_store.dart';
import '../models/sound_controller.dart';
import '../widgets/achievement_celebration_dialog.dart';
import '../widgets/sound_controls_bar.dart';
import 'progress_screen.dart';
import 'rewards_screen.dart';
import 'leaderboard_screen.dart';
import 'breathing_screen.dart';
import 'drawing_studio_screen.dart';
import 'feelings_journal_screen.dart';
import 'magical_map_screen.dart';
import 'parent_section_screen.dart';
import 'teacher_dashboard_screen.dart';
import 'games/emotion_match_game.dart';
import 'games/feeling_puzzle_game.dart';

class DashboardScreen extends StatefulWidget {
  final String playerName;
  final String avatarEmoji;
  final String role; // child, parent, teacher

  const DashboardScreen({
    super.key,
    required this.playerName,
    required this.avatarEmoji,
    required this.role,
  });

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> with TickerProviderStateMixin {
  late final AnimationController _floatController;
  late final AnimationController _entranceController;

  final ProgressStore _store = ProgressStore.instance;
  bool _showingCelebration = false;


  @override
  void initState() {
    super.initState();
    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..repeat(reverse: true);
    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..forward();
    _store.addListener(_onStore);
  }

  void _onStore() {
    if (!mounted) return;
    setState(() {});
    _drainCelebrations();
  }

  Future<void> _drainCelebrations() async {
    if (_showingCelebration || !mounted) return;
    final next = _store.popCelebration();
    if (next == null) return;
    _showingCelebration = true;
    await showAchievementCelebration(context, next);
    _showingCelebration = false;
    if (mounted) _drainCelebrations();
  }

  @override
  void dispose() {
    _store.removeListener(_onStore);
    _floatController.dispose();
    _entranceController.dispose();
    super.dispose();
  }

  void _openActivity(String name, Color color, IconData icon) {
    SoundController.instance.playTapSfx();
    if (name == 'Emotion Explorer') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const EmotionExplorerScreen()),
      );
      return;
    }
    if (name == 'Story Time') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const StoryListScreen()),
      );
      return;
    }
    if (name == 'Emotion Detective') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const DetectivePuzzleScreen()),
      );
      return;
    }
    if (name == 'Buddy' || name == 'Buddy Class') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const BuddyClassroomScreen()),
      );
      return;
    }
    if (name == 'Play' || name == 'Play Games') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const GamesHubScreen()),
      );
      return;
    }
    if (name == 'Color Match') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const EmotionMatchGame()),
      );
      return;
    }
    if (name == 'Rainbow Mix') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const FeelingPuzzleGame()),
      );
      return;
    }
    if (name == 'Music & Fun') {
      showSoundControlsSheet(context);
      return;
    }
    if (name == 'Color Quiz') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const EmotionQuizScreen()),
      );
      return;
    }
    if (name == 'My Rewards') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const RewardsScreen()),
      );
      return;
    }
    if (name == 'Class Board') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const LeaderboardScreen()),
      );
      return;
    }
    if (name == 'Paint & Draw') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const DrawingStudioScreen()),
      );
      return;
    }
    if (name == 'Calm Breathing') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const BreathingScreen()),
      );
      return;
    }
    if (name == 'Feeling Journal' || name == 'Feelings Journal') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const FeelingsJournalScreen()),
      );
      return;
    }
    if (name == 'Let\'s Explore' || name == 'Magical Map') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const MagicalMapScreen()),
      );
      return;
    }
    if (name == 'Parent Zone') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const ParentSectionScreen()),
      );
      return;
    }
    if (name == 'Teacher Hub') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const TeacherDashboardScreen()),
      );
      return;
    }
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ActivityPlaceholderScreen(
          title: name,
          color: color,
          icon: icon,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final name = widget.playerName.isEmpty ? 'Friend' : widget.playerName;
    final roleLabel = switch (widget.role) {
      'parent' => 'Parent View',
      'teacher' => 'Teacher View',
      _ => 'Explorer Mode',
    };

    const exploreHero = _Activity(
      'Let\'s Explore',
      Icons.explore_rounded,
      [Color(0xFF60A5FA), Color(0xFF43C98A)],
      '🚀',
      'assets/cards/01_lets_explore.png',
      subtitle: 'Start your magical color & feelings adventure',
    );

    final activities = <_Activity>[
      const _Activity('Emotion Explorer', Icons.emoji_emotions_rounded, [Color(0xFFFFD86B), Color(0xFFFFA94D)], '😊', 'assets/cards/02_emotion_explorer.png'),
      const _Activity('Buddy', Icons.school_rounded, [Color(0xFF7BDFF2), Color(0xFF4FC3F7)], '🌈', 'assets/cards/03_buddy.png'),
      const _Activity('Emotion Detective', Icons.search_rounded, [Color(0xFF9B8AFB), Color(0xFF7C6AE6)], '🔍', 'assets/cards/04_emotion_detective.png'),
      const _Activity('Play', Icons.videogame_asset_rounded, [Color(0xFFFFA66B), Color(0xFFFF7A45)], '🎮', 'assets/cards/05_play.png'),
      const _Activity('Color Match', Icons.grid_view_rounded, [Color(0xFFFF9A9E), Color(0xFFFF6B8A)], '🎯', 'assets/cards/06_color_match.png'),
      const _Activity('Paint & Draw', Icons.brush_rounded, [Color(0xFFFFC86B), Color(0xFFFF9A3D)], '🎨', 'assets/cards/07_paint_draw.png'),
      const _Activity('Color Quiz', Icons.quiz_rounded, [Color(0xFF8EC5FF), Color(0xFF5A9CFF)], '❓', 'assets/cards/08_color_quiz.png'),
      const _Activity('Rainbow Mix', Icons.color_lens_rounded, [Color(0xFFA78BFA), Color(0xFF7C6AE6)], '🧪', 'assets/cards/09_rainbow_mix.png'),
      const _Activity('Story Time', Icons.auto_stories_rounded, [Color(0xFF7BE3B0), Color(0xFF43C98A)], '📖', 'assets/cards/10_story_time.png'),
      const _Activity('Music & Fun', Icons.music_note_rounded, [Color(0xFFF9A8D4), Color(0xFFF472B6)], '🎵', 'assets/cards/11_music_fun.png'),
      const _Activity('My Rewards', Icons.emoji_events_rounded, [Color(0xFFFFD86B), Color(0xFFFFB84D)], '🏆', 'assets/cards/12_my_rewards.png'),
      const _Activity('Class Board', Icons.leaderboard_rounded, [Color(0xFF7BDFF2), Color(0xFF5A9CFF)], '📊', 'assets/cards/13_class_board.png'),
      const _Activity('Calm Breathing', Icons.air_rounded, [Color(0xFF7BE3B0), Color(0xFF43C98A)], '🎈', 'assets/cards/14_calm_breathing.png'),
      const _Activity('Feeling Journal', Icons.favorite_rounded, [Color(0xFFF9A8D4), Color(0xFFEC4899)], '📔', 'assets/cards/15_feeling_journal.png'),
      const _Activity('Magical Map', Icons.map_rounded, [Color(0xFF9B8AFB), Color(0xFF7C6AE6)], '🗺️', 'assets/cards/16_magical_map.png'),
      const _Activity('Parent Zone', Icons.verified_user_rounded, [Color(0xFF60A5FA), Color(0xFF3B82F6)], '🛡️', 'assets/cards/17_parent_zone.png'),
      const _Activity('Teacher Hub', Icons.cast_for_education_rounded, [Color(0xFF4ADE80), Color(0xFF16A34A)], '🏫', 'assets/cards/18_teacher_hub.png'),
    ];

    return Scaffold(
      body: ColorfulBackground(
        gradientColors: const [
          Color(0xFFBEEBFF),
          Color(0xFFDDF4FF),
          Color(0xFFFFF3CF),
          Color(0xFFFFE1C2),
        ],
        showHills: true,
        animate: true,
        child: Column(
          children: [
            _buildHeader(name, roleLabel),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 6, 20, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildBuddyCard(name),
                    const SizedBox(height: 18),
                    _buildStatsRow(),
                    const SizedBox(height: 20),
                    _buildSectionTitle('Today\'s Missions', '⭐', AppColors.deepPurple),
                    const SizedBox(height: 10),
                    _buildMissions(),
                    const SizedBox(height: 22),
                    _buildSectionTitle('Let\'s Explore!', '🚀', AppColors.deepPurple),
                    const SizedBox(height: 12),
                    _ExploreHeroCard(
                      activity: exploreHero,
                      onTap: () => _openActivity(
                        exploreHero.title,
                        exploreHero.colors.last,
                        exploreHero.icon,
                      ),
                    ),
                    const SizedBox(height: 14),
                    _buildActivitiesGrid(activities),
                    const SizedBox(height: 18),
                    _buildTipCard(),
                    const SizedBox(height: 10),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(String name, String roleLabel) {
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 10, 16, 6),
        child: Row(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: Colors.white, width: 3),
                boxShadow: [
                  BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 8, offset: const Offset(0, 4)),
                ],
              ),
              child: Center(child: Text(widget.avatarEmoji, style: const TextStyle(fontSize: 28))),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Hi, $name! 👋',
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: AppColors.ink),
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.7),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      roleLabel,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColors.deepPurple,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SoundMuteButton(),
            IconButton(
              onPressed: () {
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (_) => const LoginSelectScreen()),
                  (route) => false,
                );
              },
              icon: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.9),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                  boxShadow: [
                    BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 6, offset: const Offset(0, 3)),
                  ],
                ),
                child: const Icon(Icons.logout_rounded, color: AppColors.deepPurple, size: 22),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBuddyCard(String name) {
    return FancyCard(
      padding: const EdgeInsets.all(16),
      color: Colors.white.withValues(alpha: 0.95),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF0F6),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Text(
                    'Your Buddy',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      color: AppColors.coral,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Rainbow Buddy',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: AppColors.ink),
                ),
                const SizedBox(height: 6),
                Text(
                  "You're doing amazing, $name! Let's learn something colorful today! 🌈",
                  style: TextStyle(
                    fontSize: 13,
                    height: 1.4,
                    fontWeight: FontWeight.w600,
                    color: AppColors.ink.withValues(alpha: 0.72),
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(colors: [Color(0xFFFFF3C4), Color(0xFFFFE8A3)]),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: const Color(0xFFFFE082)),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.bolt_rounded, color: Color(0xFFFF9800), size: 20),
                      SizedBox(width: 4),
                      Text(
                        'Level 3 Explorer',
                        style: TextStyle(fontWeight: FontWeight.w800, color: Color(0xFFB26A00), fontSize: 13),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          AnimatedBuilder(
            animation: _floatController,
            builder: (context, child) {
              final y = -6 + (_floatController.value * 12);
              return Transform.translate(offset: Offset(0, y), child: child);
            },
            child: RainbowBuddy(
              size: 130,
              smiling: true,
              wave: true,
              animate: true,
              costumeId: _store.equippedCostumeId,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsRow() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _StatCard(
                label: 'Stars',
                value: '${_store.stars}',
                icon: Icons.star_rounded,
                colors: const [Color(0xFFFFD86B), Color(0xFFFFB84D)],
                iconBg: const Color(0xFFFFF3C4),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _StatCard(
                label: 'Weekly Points',
                value: '${_store.weeklyPoints}',
                icon: Icons.local_fire_department_rounded,
                colors: const [Color(0xFFFF9A8B), Color(0xFFFF6A88)],
                iconBg: const Color(0xFFFFE4E1),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        GestureDetector(
          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ProgressScreen())),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.95),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white, width: 3),
              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.08), blurRadius: 8, offset: const Offset(0, 4))],
            ),
            child: Row(
              children: [
                Container(
                  width: 42, height: 42,
                  decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFF7BE3B0), Color(0xFF43C98A)]), borderRadius: BorderRadius.circular(14)),
                  child: const Icon(Icons.local_fire_department_rounded, color: Colors.white),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('${_store.streakDays}-day learning streak!', style: const TextStyle(fontWeight: FontWeight.w900, color: AppColors.ink, fontSize: 15)),
                    const SizedBox(height: 2),
                    Text('Weekly goal: ${_store.weeklyPoints}/${_store.weeklyGoal} points', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.ink.withValues(alpha: 0.6))),
                  ]),
                ),
                const Icon(Icons.chevron_right_rounded, color: AppColors.deepPurple),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title, String emoji, Color color) {
    return Row(
      children: [
        Text(emoji, style: const TextStyle(fontSize: 22)),
        const SizedBox(width: 8),
        Text(
          title,
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: color),
        ),
      ],
    );
  }

  Widget _buildMissions() {
    final missions = _store.dailyMissions;
    final done = _store.completedMissions;
    return FancyCard(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      color: Colors.white.withValues(alpha: 0.96),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(child: Text('$done/${missions.length} done today', style: const TextStyle(fontWeight: FontWeight.w800, color: AppColors.deepPurple))),
              Text('+${missions.fold<int>(0, (s, m) => s + (m.done ? 0 : m.points))} pts left', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.ink.withValues(alpha: 0.55))),
            ],
          ),
          const SizedBox(height: 10),
          for (int i = 0; i < missions.length; i++) ...[
            _MissionTile(
              mission: missions[i],
              onToggle: () => _store.completeMission(missions[i].id),
            ),
            if (i != missions.length - 1)
              Divider(height: 16, color: AppColors.ink.withValues(alpha: 0.08)),
          ],
          const SizedBox(height: 10),
          GestureDetector(
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ProgressScreen())),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(color: const Color(0xFFF4F0FF), borderRadius: BorderRadius.circular(14)),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.insights_rounded, size: 18, color: AppColors.deepPurple),
                  SizedBox(width: 8),
                  Text('See weekly progress', style: TextStyle(fontWeight: FontWeight.w800, color: AppColors.deepPurple)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActivitiesGrid(List<_Activity> activities) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 700 ? 3 : 2;
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: activities.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
            childAspectRatio: 0.92,
          ),
          itemBuilder: (context, index) {
            final a = activities[index];
            final start = (index * 0.035).clamp(0.0, 0.55);
            final end = (start + 0.4).clamp(0.0, 1.0);
            final anim = CurvedAnimation(
              parent: _entranceController,
              curve: Interval(start, end, curve: Curves.easeOutBack),
            );
            return AnimatedBuilder(
              animation: anim,
              builder: (context, child) {
                final v = anim.value.clamp(0.0, 1.0);
                return Opacity(
                  opacity: v,
                  child: Transform.scale(scale: 0.85 + (0.15 * v), child: child),
                );
              },
              child: _ActivityCard(
                activity: a,
                seed: index + 2,
                onTap: () => _openActivity(a.title, a.colors.last, a.icon),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildTipCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFDFF7EA), Color(0xFFCFF1DD)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white, width: 3),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.08), blurRadius: 10, offset: const Offset(0, 5)),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Center(child: Text('💡', style: TextStyle(fontSize: 28))),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Buddy Tip',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: Color(0xFF2E8B5E)),
                ),
                const SizedBox(height: 4),
                Text(
                  'Mix red and yellow to make orange! Try it in Rainbow Mix.',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.ink.withValues(alpha: 0.75),
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MissionTile extends StatelessWidget {
  final Mission mission;
  final VoidCallback onToggle;
  const _MissionTile({required this.mission, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onToggle,
      borderRadius: BorderRadius.circular(14),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: mission.color.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(mission.icon, color: mission.color, size: 24),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    mission.title,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: AppColors.ink,
                      decoration: mission.done ? TextDecoration.lineThrough : null,
                      decorationColor: AppColors.ink.withValues(alpha: 0.3),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '+${mission.points} pts',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      color: mission.done
                          ? const Color(0xFF3EA86B)
                          : AppColors.deepPurple.withValues(alpha: 0.75),
                    ),
                  ),
                ],
              ),
            ),
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: mission.done ? const Color(0xFF5CD38F) : Colors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: mission.done ? const Color(0xFF5CD38F) : const Color(0xFFD9D2EC),
                  width: 2,
                ),
              ),
              child: mission.done
                  ? const Icon(Icons.check_rounded, color: Colors.white, size: 20)
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final List<Color> colors;
  final Color iconBg;

  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.colors,
    required this.iconBg,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white, width: 3),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 10, offset: const Offset(0, 5)),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: colors, begin: Alignment.topLeft, end: Alignment.bottomRight),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(color: colors.last.withValues(alpha: 0.4), blurRadius: 0, offset: const Offset(0, 4)),
              ],
            ),
            child: Icon(icon, color: Colors.white, size: 28),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: AppColors.ink),
                ),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: AppColors.ink.withValues(alpha: 0.6),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Activity {
  final String title;
  final IconData icon;
  final List<Color> colors;
  final String emoji;
  final String assetPath;
  final String? subtitle;
  const _Activity(
    this.title,
    this.icon,
    this.colors,
    this.emoji,
    this.assetPath, {
    this.subtitle,
  });
}

class _ExploreHeroCard extends StatefulWidget {
  final _Activity activity;
  final VoidCallback onTap;
  const _ExploreHeroCard({required this.activity, required this.onTap});

  @override
  State<_ExploreHeroCard> createState() => _ExploreHeroCardState();
}

class _ExploreHeroCardState extends State<_ExploreHeroCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final a = widget.activity;
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapCancel: () => setState(() => _pressed = false),
      onTapUp: (_) {
        setState(() => _pressed = false);
        widget.onTap();
      },
      child: AnimatedScale(
        duration: const Duration(milliseconds: 120),
        scale: _pressed ? 0.98 : 1.0,
        child: Container(
          height: 152,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: Colors.white.withValues(alpha: 0.85), width: 3),
            boxShadow: [
              BoxShadow(
                color: a.colors.last.withValues(alpha: 0.35),
                blurRadius: 16,
                offset: Offset(0, _pressed ? 4 : 8),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(25),
            child: Stack(
              fit: StackFit.expand,
              children: [
                DashboardCardIllustration(
                  assetPath: a.assetPath,
                  gradientColors: a.colors,
                  icon: a.icon,
                  seed: 1,
                ),
                // Dark gradient scrim behind title for readability
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.black.withValues(alpha: 0.05),
                        Colors.black.withValues(alpha: 0.68),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.9),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(a.icon, color: AppColors.deepPurple, size: 16),
                                const SizedBox(width: 5),
                                const Text(
                                  'Featured Adventure',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w900,
                                    color: AppColors.deepPurple,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Spacer(),
                          Text(a.emoji, style: const TextStyle(fontSize: 26)),
                        ],
                      ),
                      const Spacer(),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  a.title,
                                  style: const TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.w900,
                                    color: Colors.white,
                                    shadows: [
                                      Shadow(color: Colors.black54, offset: Offset(0, 2), blurRadius: 6),
                                    ],
                                  ),
                                ),
                                if (a.subtitle != null)
                                  Text(
                                    a.subtitle!,
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.white.withValues(alpha: 0.92),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.25),
                              borderRadius: BorderRadius.circular(18),
                              border: Border.all(color: Colors.white.withValues(alpha: 0.6)),
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'Explore',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w900,
                                    fontSize: 12,
                                  ),
                                ),
                                SizedBox(width: 4),
                                Icon(Icons.arrow_forward_rounded, color: Colors.white, size: 15),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ActivityCard extends StatefulWidget {
  final _Activity activity;
  final int seed;
  final VoidCallback onTap;
  const _ActivityCard({
    required this.activity,
    required this.seed,
    required this.onTap,
  });

  @override
  State<_ActivityCard> createState() => _ActivityCardState();
}

class _ActivityCardState extends State<_ActivityCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final a = widget.activity;
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapCancel: () => setState(() => _pressed = false),
      onTapUp: (_) {
        setState(() => _pressed = false);
        widget.onTap();
      },
      child: AnimatedScale(
        duration: const Duration(milliseconds: 110),
        scale: _pressed ? 0.96 : 1.0,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: Colors.white.withValues(alpha: 0.85), width: 2.5),
            boxShadow: [
              BoxShadow(
                color: a.colors.last.withValues(alpha: 0.35),
                blurRadius: 12,
                offset: Offset(0, _pressed ? 3 : 7),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(25),
            child: Stack(
              fit: StackFit.expand,
              children: [
                DashboardCardIllustration(
                  assetPath: a.assetPath,
                  gradientColors: a.colors,
                  icon: a.icon,
                  seed: widget.seed,
                ),
                // Dark gradient scrim behind title for readability
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      stops: const [0.25, 1.0],
                      colors: [
                        Colors.black.withValues(alpha: 0.04),
                        Colors.black.withValues(alpha: 0.72),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(13),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            width: 42,
                            height: 42,
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.28),
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(color: Colors.white.withValues(alpha: 0.55)),
                            ),
                            child: Icon(a.icon, color: Colors.white, size: 24),
                          ),
                          Container(
                            padding: const EdgeInsets.all(5),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.25),
                              shape: BoxShape.circle,
                            ),
                            child: Text(a.emoji, style: const TextStyle(fontSize: 20)),
                          ),
                        ],
                      ),
                      const Spacer(),
                      Text(
                        a.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                          height: 1.15,
                          shadows: [
                            Shadow(color: Colors.black54, offset: Offset(0, 2), blurRadius: 6),
                          ],
                        ),
                      ),
                      const SizedBox(height: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.26),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: Colors.white.withValues(alpha: 0.45)),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Play',
                              style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 11),
                            ),
                            SizedBox(width: 4),
                            Icon(Icons.arrow_forward_rounded, color: Colors.white, size: 13),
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
      ),
    );
  }
}

class ActivityPlaceholderScreen extends StatelessWidget {
  final String title;
  final Color color;
  final IconData icon;
  const ActivityPlaceholderScreen({super.key, required this.title, required this.color, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ColorfulBackground(
        gradientColors: [
          color.withValues(alpha: 0.25),
          const Color(0xFFFFF6D8),
          const Color(0xFFDFF4FF),
        ],
        child: Column(
          children: [
            SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 8, 20, 0),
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
                        child: Icon(Icons.arrow_back_rounded, color: color),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(title, style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: color)),
                  ],
                ),
              ),
            ),
            Expanded(
              child: Center(
                child: FancyCard(
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 36),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          color: color.withValues(alpha: 0.15),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(icon, size: 56, color: color),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        title,
                        style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: AppColors.ink),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'This fun activity is coming soon!\nGet ready for colorful adventures. 🌈',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: AppColors.ink.withValues(alpha: 0.7),
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
















