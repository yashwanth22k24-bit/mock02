import 'package:material_ui/material_ui.dart';
import '../models/progress_store.dart';
import '../theme/app_theme.dart';
import '../widgets/achievement_celebration_dialog.dart';
import '../widgets/colorful_background.dart';
import '../widgets/fancy_widgets.dart';
import '../widgets/rainbow_buddy.dart';

class RewardsScreen extends StatefulWidget {
  const RewardsScreen({super.key});

  @override
  State<RewardsScreen> createState() => _RewardsScreenState();
}

class _RewardsScreenState extends State<RewardsScreen> {
  final ProgressStore _store = ProgressStore.instance;
  bool _showingCelebration = false;

  @override
  void initState() {
    super.initState();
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
          Color(0xFFFFF3CF),
          Color(0xFFFFE6EE),
          Color(0xFFE7F5FF),
          Color(0xFFDDF4FF),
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
                    _buildStarMilestonesCard(),
                    const SizedBox(height: 18),
                    _buildCostumesCard(),
                    const SizedBox(height: 18),
                    _buildTrophiesCard(),
                    const SizedBox(height: 18),
                    _buildBadgesCard(),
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
                    'My Rewards',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      color: AppColors.ink,
                    ),
                  ),
                  Text(
                    'Stars, trophies, badges & buddy costumes',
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
                color: Colors.white.withValues(alpha: 0.95),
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

  Widget _buildStarMilestonesCard() {
    final milestones = _store.starMilestones;
    final next = milestones.where((m) => !m.unlocked).toList();
    final nextTarget = next.isNotEmpty ? next.first.targetStars : milestones.last.targetStars;
    final progress = nextTarget <= 0 ? 1.0 : (_store.stars / nextTarget).clamp(0.0, 1.0);

    return FancyCard(
      padding: const EdgeInsets.all(16),
      color: Colors.white.withValues(alpha: 0.96),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFFFD86B), Color(0xFFFFB84D)],
                  ),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(Icons.star_rounded, color: Colors.white, size: 26),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Unlockable Stars',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                        color: AppColors.ink,
                      ),
                    ),
                    Text(
                      next.isNotEmpty
                          ? '${next.first.targetStars - _store.stars} stars to ${next.first.title}'
                          : 'All star tiers unlocked!',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColors.ink.withValues(alpha: 0.65),
                      ),
                    ),
                  ],
                ),
              ),
              FilledButton.tonal(
                onPressed: () => _store.earnStars(1),
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFFFFF3C4),
                  foregroundColor: const Color(0xFFB26A00),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                child: const Text('+1 Star', style: TextStyle(fontWeight: FontWeight.w900)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 12,
              backgroundColor: const Color(0xFFFFF4D6),
              valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFFFFB300)),
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final m in milestones)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  decoration: BoxDecoration(
                    color: m.unlocked ? const Color(0xFFFFF3C4) : const Color(0xFFF6F4FC),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: m.unlocked ? const Color(0xFFFFD54F) : Colors.transparent,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        m.unlocked ? Icons.star_rounded : Icons.lock_outline_rounded,
                        size: 16,
                        color: m.unlocked
                            ? const Color(0xFFFF9800)
                            : AppColors.ink.withValues(alpha: 0.4),
                      ),
                      const SizedBox(width: 5),
                      Text(
                        '${m.targetStars}★ ${m.title}',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                          color: m.unlocked
                              ? const Color(0xFF9C5700)
                              : AppColors.ink.withValues(alpha: 0.55),
                        ),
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

  Widget _buildCostumesCard() {
    final costumes = _store.costumes;
    final equipped = _store.equippedCostume;

    return FancyCard(
      padding: const EdgeInsets.all(16),
      color: Colors.white.withValues(alpha: 0.96),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Character Costumes',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                        color: AppColors.ink,
                      ),
                    ),
                    Text(
                      'Dress up Rainbow Buddy with stars',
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
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: const Color(0xFFF3EEFF),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '${_store.unlockedCostumesCount}/${costumes.length}',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w900,
                    color: AppColors.deepPurple,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFF4F8FF), Color(0xFFFFF4FA)],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                RainbowBuddy(
                  size: 104,
                  smiling: true,
                  wave: true,
                  costumeId: _store.equippedCostumeId,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Wearing Now',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          color: AppColors.deepPurple,
                        ),
                      ),
                      Text(
                        '${equipped.emoji} ${equipped.name}',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                          color: AppColors.ink,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        equipped.description,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppColors.ink.withValues(alpha: 0.7),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: costumes.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 1.45,
            ),
            itemBuilder: (context, index) {
              final c = costumes[index];
              final isEquipped = c.id == _store.equippedCostumeId;
              return InkWell(
                onTap: c.unlocked
                    ? () => _store.equipCostume(c.id)
                    : null,
                borderRadius: BorderRadius.circular(18),
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: isEquipped
                        ? c.color.withValues(alpha: 0.18)
                        : c.unlocked
                            ? const Color(0xFFF9F8FE)
                            : const Color(0xFFF3F1F7),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: isEquipped
                          ? c.color
                          : c.unlocked
                              ? c.color.withValues(alpha: 0.35)
                              : Colors.transparent,
                      width: 2,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Text(c.emoji, style: const TextStyle(fontSize: 22)),
                          const Spacer(),
                          if (isEquipped)
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                              decoration: BoxDecoration(
                                color: c.color,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Text(
                                'Equipped',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w900,
                                  color: Colors.white,
                                ),
                              ),
                            )
                          else if (!c.unlocked)
                            Text(
                              '🔒 ${c.requiredStars}★',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                                color: AppColors.ink.withValues(alpha: 0.55),
                              ),
                            )
                          else
                            Text(
                              'Tap to wear',
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w800,
                                color: c.color,
                              ),
                            ),
                        ],
                      ),
                      Text(
                        c.name,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w900,
                          color: c.unlocked
                              ? AppColors.ink
                              : AppColors.ink.withValues(alpha: 0.5),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildTrophiesCard() {
    final trophies = _store.trophies;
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
                  'Trophies',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    color: AppColors.ink,
                  ),
                ),
              ),
              Text(
                '${_store.unlockedTrophiesCount}/${trophies.length} unlocked',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  color: AppColors.deepPurple,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          for (int i = 0; i < trophies.length; i++) ...[
            _TrophyRow(
              trophy: trophies[i],
              onCelebrate: trophies[i].unlocked
                  ? () => showAchievementCelebration(
                        context,
                        CelebrationEvent(
                          kind: AchievementKind.trophy,
                          id: trophies[i].id,
                          title: trophies[i].title,
                          subtitle: trophies[i].description,
                          color: trophies[i].color,
                          icon: trophies[i].icon,
                        ),
                      )
                  : null,
            ),
            if (i != trophies.length - 1)
              Divider(height: 14, color: AppColors.ink.withValues(alpha: 0.08)),
          ],
        ],
      ),
    );
  }

  Widget _buildBadgesCard() {
    final badges = _store.badges;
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
                  'Badges',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    color: AppColors.ink,
                  ),
                ),
              ),
              Text(
                '${_store.unlockedBadgesCount}/${badges.length} unlocked',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  color: AppColors.deepPurple,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              for (final b in badges)
                InkWell(
                  onTap: b.unlocked
                      ? () => showAchievementCelebration(
                            context,
                            CelebrationEvent(
                              kind: AchievementKind.badge,
                              id: b.id,
                              title: '${b.title} Badge!',
                              subtitle: b.description,
                              color: b.color,
                              emoji: b.emoji,
                            ),
                          )
                      : null,
                  borderRadius: BorderRadius.circular(18),
                  child: Container(
                    width: 150,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: b.unlocked
                          ? b.color.withValues(alpha: 0.14)
                          : const Color(0xFFF3F1F7),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: b.unlocked
                            ? b.color.withValues(alpha: 0.45)
                            : Colors.transparent,
                        width: 2,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              b.unlocked ? b.emoji : '🔒',
                              style: const TextStyle(fontSize: 24),
                            ),
                            const Spacer(),
                            if (b.unlocked)
                              Icon(Icons.celebration_rounded, size: 16, color: b.color),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          b.title,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w900,
                            color: b.unlocked
                                ? AppColors.ink
                                : AppColors.ink.withValues(alpha: 0.5),
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          b.description,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: AppColors.ink.withValues(alpha: 0.6),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TrophyRow extends StatelessWidget {
  final TrophyItem trophy;
  final VoidCallback? onCelebrate;

  const _TrophyRow({required this.trophy, this.onCelebrate});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            color: trophy.unlocked
                ? trophy.color.withValues(alpha: 0.18)
                : const Color(0xFFF3F1F7),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(
            trophy.unlocked ? trophy.icon : Icons.lock_outline_rounded,
            color: trophy.unlocked
                ? trophy.color
                : AppColors.ink.withValues(alpha: 0.4),
            size: 26,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                trophy.title,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: trophy.unlocked
                      ? AppColors.ink
                      : AppColors.ink.withValues(alpha: 0.55),
                ),
              ),
              Text(
                trophy.description,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppColors.ink.withValues(alpha: 0.6),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        if (trophy.unlocked)
          IconButton(
            onPressed: onCelebrate,
            tooltip: 'Celebrate',
            icon: Icon(Icons.celebration_rounded, color: trophy.color),
          )
        else
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
            decoration: BoxDecoration(
              color: const Color(0xFFF3F1F7),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              trophy.requirementLabel,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w800,
                color: AppColors.ink.withValues(alpha: 0.55),
              ),
            ),
          ),
      ],
    );
  }
}
