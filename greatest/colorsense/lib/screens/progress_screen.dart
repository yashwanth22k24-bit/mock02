import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';
import '../models/progress_store.dart';
import '../theme/app_theme.dart';
import '../widgets/achievement_celebration_dialog.dart';
import '../widgets/colorful_background.dart';
import '../widgets/fancy_widgets.dart';
import 'rewards_screen.dart';
import 'leaderboard_screen.dart';

class ProgressScreen extends StatefulWidget {
  const ProgressScreen({super.key});

  @override
  State<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends State<ProgressScreen> {
  final ProgressStore _store = ProgressStore.instance;
  late int _selectedDayIndex;
  bool _showingCelebration = false;

  @override
  void initState() {
    super.initState();
    _selectedDayIndex = _store.todayIndex;
    _store.addListener(_onStoreChanged);
  }

  void _onStoreChanged() {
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
    _store.removeListener(_onStoreChanged);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ColorfulBackground(
        gradientColors: const [
          Color(0xFFBEEBFF),
          Color(0xFFE7F5FF),
          Color(0xFFFFF4D6),
          Color(0xFFFFE4C9),
        ],
        showHills: true,
        child: Column(
          children: [
            _buildTopBar(context),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildPointsAndStreakSummary(),
                    const SizedBox(height: 18),
                    _buildWeeklyGoalCard(),
                    const SizedBox(height: 18),
                    _buildSevenDayTracker(),
                    const SizedBox(height: 18),
                    _buildDailyMissionsCard(),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const RewardsScreen()),
                        ),
                        icon: const Icon(Icons.emoji_events_rounded),
                        label: const Text(
                          'Open Trophies, Badges & Costumes',
                          style: TextStyle(fontWeight: FontWeight.w900),
                        ),
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.deepPurple,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const LeaderboardScreen()),
                        ),
                        icon: const Icon(Icons.leaderboard_rounded),
                        label: const Text(
                          'Classroom Weekly Board (Private)',
                          style: TextStyle(fontWeight: FontWeight.w900),
                        ),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.deepPurple,
                          side: const BorderSide(color: AppColors.deepPurple, width: 2),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
        child: Row(
          children: [
            IconButton(
              onPressed: () => Navigator.pop(context),
              icon: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.92),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.08),
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: const Icon(Icons.arrow_back_rounded, color: AppColors.deepPurple),
              ),
            ),
            const SizedBox(width: 8),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'My Progress',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      color: AppColors.ink,
                    ),
                  ),
                  Text(
                    'Streaks, weekly goals & daily missions',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: AppColors.deepPurple,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.94),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: Colors.white, width: 2),
              ),
              child: Row(
                children: [
                  const Icon(Icons.star_rounded, color: Color(0xFFFFB300), size: 20),
                  const SizedBox(width: 4),
                  Text(
                    '${_store.stars}',
                    style: const TextStyle(
                      fontWeight: FontWeight.w900,
                      color: AppColors.ink,
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPointsAndStreakSummary() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _SummaryMetricCard(
                title: 'Weekly Points',
                value: '${_store.weeklyPoints}',
                subtitle: '+${_store.todayPoints} today',
                icon: Icons.bolt_rounded,
                gradient: const [Color(0xFF8EC5FF), Color(0xFF5A9CFF)],
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _SummaryMetricCard(
                title: 'Learning Streak',
                value: '${_store.streakDays} days',
                subtitle: _store.dailyGoalMet
                    ? 'Today\'s goal met!'
                    : '${math.max(0, _store.dailyGoal - _store.todayPoints)} pts to extend',
                icon: Icons.local_fire_department_rounded,
                gradient: const [Color(0xFFFF9A8B), Color(0xFFFF6A88)],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        FancyCard(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          color: Colors.white.withValues(alpha: 0.95),
          child: Row(
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: _store.dailyGoalMet
                        ? const [Color(0xFF7BE3B0), Color(0xFF43C98A)]
                        : const [Color(0xFFFFD86B), Color(0xFFFFB84D)],
                  ),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(
                  _store.dailyGoalMet ? Icons.verified_rounded : Icons.flag_rounded,
                  color: Colors.white,
                  size: 26,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _store.dailyGoalMet
                          ? 'Daily Goal Complete!'
                          : 'Today\'s Learning Goal',
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w900,
                        color: AppColors.ink,
                      ),
                    ),
                    const SizedBox(height: 4),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: _store.dailyProgress,
                        minHeight: 9,
                        backgroundColor: const Color(0xFFEDE8FA),
                        valueColor: AlwaysStoppedAnimation<Color>(
                          _store.dailyGoalMet
                              ? const Color(0xFF43C98A)
                              : AppColors.deepPurple,
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${_store.todayPoints}/${_store.dailyGoal} pts today',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColors.ink.withValues(alpha: 0.65),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              FilledButton.tonal(
                onPressed: () => _store.addPoints(10),
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFFF3EEFF),
                  foregroundColor: AppColors.deepPurple,
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                child: const Text(
                  '+10 pts',
                  style: TextStyle(fontWeight: FontWeight.w900),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildWeeklyGoalCard() {
    final pct = (_store.weeklyProgress * 100).round();
    final remaining = math.max(0, _store.weeklyGoal - _store.weeklyPoints);
    const goalOptions = [60, 100, 140, 200];

    return FancyCard(
      padding: const EdgeInsets.all(16),
      color: Colors.white.withValues(alpha: 0.96),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: const Color(0xFFF3EEFF),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: const Icon(Icons.emoji_events_rounded, color: AppColors.deepPurple),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Weekly Goal',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                        color: AppColors.ink,
                      ),
                    ),
                    Text(
                      _store.weeklyGoalMet
                          ? 'Awesome! You reached your weekly target!'
                          : '$remaining more points to reach your goal',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColors.ink.withValues(alpha: 0.65),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: _store.weeklyGoalMet
                      ? const Color(0xFFDFF7EA)
                      : const Color(0xFFF3EEFF),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '$pct%',
                  style: TextStyle(
                    fontWeight: FontWeight.w900,
                    color: _store.weeklyGoalMet
                        ? const Color(0xFF2E8B5E)
                        : AppColors.deepPurple,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: _store.weeklyProgress,
              minHeight: 14,
              backgroundColor: const Color(0xFFEDE8FA),
              valueColor: AlwaysStoppedAnimation<Color>(
                _store.weeklyGoalMet
                    ? const Color(0xFF43C98A)
                    : const Color(0xFF7C6AE6),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${_store.weeklyPoints} / ${_store.weeklyGoal} pts',
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                  color: AppColors.ink,
                ),
              ),
              Text(
                '${_store.daysGoalMet}/7 daily goals met',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: AppColors.ink.withValues(alpha: 0.6),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Text(
                'Target:',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  color: AppColors.ink.withValues(alpha: 0.65),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    for (final goal in goalOptions)
                      ChoiceChip(
                        label: Text('$goal pts'),
                        selected: _store.weeklyGoal == goal,
                        onSelected: (_) => _store.setWeeklyGoal(goal),
                        selectedColor: AppColors.deepPurple,
                        labelStyle: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                          color: _store.weeklyGoal == goal ? Colors.white : AppColors.ink,
                        ),
                        backgroundColor: const Color(0xFFF6F4FC),
                        side: BorderSide.none,
                        visualDensity: VisualDensity.compact,
                      ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSevenDayTracker() {
    final week = _store.week;
    final maxPoints = math.max(
      _store.dailyGoal,
      week.fold<int>(0, (prev, d) => math.max(prev, d.points)),
    );
    final selectedDay = week[_selectedDayIndex];

    return FancyCard(
      padding: const EdgeInsets.all(16),
      color: Colors.white.withValues(alpha: 0.96),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: const Color(0xFFE5F4FF),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: const Icon(Icons.calendar_month_rounded, color: Color(0xFF4A90E2)),
              ),
              const SizedBox(width: 10),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '7-Day Progress Tracker',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                        color: AppColors.ink,
                      ),
                    ),
                    Text(
                      'Tap a day to see points & goal status',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF4A90E2),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 150,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                for (int i = 0; i < week.length; i++)
                  Expanded(
                    child: _DayBar(
                      day: week[i],
                      isToday: i == _store.todayIndex,
                      isSelected: i == _selectedDayIndex,
                      maxPoints: maxPoints,
                      onTap: () => setState(() => _selectedDayIndex = i),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: const Color(0xFFF6F4FC),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                Icon(
                  selectedDay.goalMet
                      ? Icons.check_circle_rounded
                      : Icons.radio_button_unchecked_rounded,
                  color: selectedDay.goalMet
                      ? const Color(0xFF43C98A)
                      : AppColors.deepPurple.withValues(alpha: 0.6),
                  size: 20,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    '${selectedDay.label}${_selectedDayIndex == _store.todayIndex ? ' (Today)' : ''}: '
                    '${selectedDay.points} pts',
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      color: AppColors.ink,
                      fontSize: 13,
                    ),
                  ),
                ),
                Text(
                  selectedDay.goalMet
                      ? 'Goal Met!'
                      : 'Goal: ${_store.dailyGoal} pts',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    color: selectedDay.goalMet
                        ? const Color(0xFF2E8B5E)
                        : AppColors.ink.withValues(alpha: 0.6),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDailyMissionsCard() {
    final missions = _store.dailyMissions;
    return FancyCard(
      padding: const EdgeInsets.all(16),
      color: Colors.white.withValues(alpha: 0.96),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Daily Missions',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    color: AppColors.ink,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF3C4),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '${_store.completedMissions}/${missions.length} done',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFFB26A00),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          for (int i = 0; i < missions.length; i++) ...[
            InkWell(
              onTap: () => _store.completeMission(missions[i].id),
              borderRadius: BorderRadius.circular(14),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: missions[i].color.withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(missions[i].icon, color: missions[i].color, size: 24),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            missions[i].title,
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: AppColors.ink,
                              decoration:
                                  missions[i].done ? TextDecoration.lineThrough : null,
                            ),
                          ),
                          Text(
                            '+${missions[i].points} pts & +1 star',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w800,
                              color: missions[i].done
                                  ? const Color(0xFF2E8B5E)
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
                        color: missions[i].done
                            ? const Color(0xFF5CD38F)
                            : Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: missions[i].done
                              ? const Color(0xFF5CD38F)
                              : const Color(0xFFD9D2EC),
                          width: 2,
                        ),
                      ),
                      child: missions[i].done
                          ? const Icon(Icons.check_rounded, color: Colors.white, size: 20)
                          : null,
                    ),
                  ],
                ),
              ),
            ),
            if (i != missions.length - 1)
              Divider(height: 14, color: AppColors.ink.withValues(alpha: 0.08)),
          ],
          const SizedBox(height: 10),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton.icon(
              onPressed: _store.resetDailyForDemo,
              icon: const Icon(Icons.refresh_rounded, size: 18),
              label: const Text(
                'Reset missions',
                style: TextStyle(fontWeight: FontWeight.w800),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryMetricCard extends StatelessWidget {
  final String title;
  final String value;
  final String subtitle;
  final IconData icon;
  final List<Color> gradient;

  const _SummaryMetricCard({
    required this.title,
    required this.value,
    required this.subtitle,
    required this.icon,
    required this.gradient,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.96),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white, width: 3),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.09),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: gradient),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: Colors.white, size: 24),
          ),
          const SizedBox(height: 10),
          Text(
            value,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w900,
              color: AppColors.ink,
            ),
          ),
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w800,
              color: AppColors.ink.withValues(alpha: 0.65),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            subtitle,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: gradient.last,
            ),
          ),
        ],
      ),
    );
  }
}

class _DayBar extends StatelessWidget {
  final DayProgress day;
  final bool isToday;
  final bool isSelected;
  final int maxPoints;
  final VoidCallback onTap;

  const _DayBar({
    required this.day,
    required this.isToday,
    required this.isSelected,
    required this.maxPoints,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final ratio = maxPoints <= 0 ? 0.0 : (day.points / maxPoints).clamp(0.0, 1.0);
    final barHeight = 16.0 + (78.0 * ratio);
    final barColors = day.goalMet
        ? const [Color(0xFF7BE3B0), Color(0xFF43C98A)]
        : day.points > 0
            ? const [Color(0xFF8EC5FF), Color(0xFF5A9CFF)]
            : const [Color(0xFFE7E2F4), Color(0xFFD9D2EC)];

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          if (day.goalMet)
            const Icon(Icons.star_rounded, color: Color(0xFFFFB300), size: 16)
          else
            Text(
              '${day.points}',
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w800,
                color: AppColors.ink.withValues(alpha: 0.55),
              ),
            ),
          const SizedBox(height: 4),
          AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            width: 24,
            height: barHeight,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: barColors,
              ),
              borderRadius: BorderRadius.circular(10),
              border: isSelected
                  ? Border.all(color: AppColors.deepPurple, width: 2.5)
                  : null,
            ),
          ),
          const SizedBox(height: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: isToday ? AppColors.deepPurple : Colors.transparent,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              day.short,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w900,
                color: isToday ? Colors.white : AppColors.ink.withValues(alpha: 0.7),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
