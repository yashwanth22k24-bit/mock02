import 'package:material_ui/material_ui.dart';
import '../models/progress_store.dart';
import '../models/sound_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/adult_gate_card.dart';
import '../widgets/colorful_background.dart';
import '../widgets/fancy_widgets.dart';
import '../widgets/sound_controls_bar.dart';

class ParentSectionScreen extends StatefulWidget {
  const ParentSectionScreen({super.key});

  @override
  State<ParentSectionScreen> createState() => _ParentSectionScreenState();
}

class _ParentSectionScreenState extends State<ParentSectionScreen> {
  final ProgressStore _store = ProgressStore.instance;
  final TextEditingController _pinUpdateController = TextEditingController();
  bool _unlocked = false;

  @override
  void initState() {
    super.initState();
    _store.addListener(_onStore);
  }

  void _onStore() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _store.removeListener(_onStore);
    _pinUpdateController.dispose();
    super.dispose();
  }

  Future<void> _confirmResetAll() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
        title: const Text('Reset Child Progress?'),
        content: const Text(
          'This will clear stars, weekly points, streaks, daily missions, and activity history.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: FilledButton.styleFrom(backgroundColor: const Color(0xFFD92B56)),
            child: const Text('Reset All'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      _store.resetAllChildProgress();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Child progress data deleted.')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ColorfulBackground(
        gradientColors: const [
          Color(0xFFEAF4FF),
          Color(0xFFEDE4FF),
          Color(0xFFFFF4DC),
        ],
        showHills: true,
        child: SafeArea(
          child: Column(
            children: [
              _buildTopBar(context),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
                  child: _unlocked
                      ? _buildParentDashboard()
                      : AdultGateCard(
                          title: 'Protected Parents Section',
                          subtitle: 'Adult math check & secure PIN required (default PIN: 2468)',
                          expectedPin: _store.parentPin,
                          onUnlocked: () => setState(() => _unlocked = true),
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
                  'Parents Section',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                    color: AppColors.ink,
                  ),
                ),
                Text(
                  'Reports, consent, privacy & safety controls',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: AppColors.deepPurple,
                  ),
                ),
              ],
            ),
          ),
          if (_unlocked)
            IconButton(
              onPressed: () => setState(() => _unlocked = false),
              tooltip: 'Lock Parent Section',
              icon: const Icon(Icons.lock_rounded, color: AppColors.deepPurple),
            ),
        ],
      ),
    );
  }

  Widget _buildParentDashboard() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLearningProgressReport(),
        const SizedBox(height: 18),
        _buildAchievementsSummary(),
        const SizedBox(height: 18),
        _buildActivityHistoryCard(),
        const SizedBox(height: 18),
        _buildPrivacyConsentControls(),
        const SizedBox(height: 18),
        _buildAudioSettingsCard(),
        const SizedBox(height: 18),
        _buildSecurityAndDeletionCard(),
      ],
    );
  }

  Widget _buildLearningProgressReport() {
    return FancyCard(
      padding: const EdgeInsets.all(16),
      color: Colors.white.withValues(alpha: 0.96),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Parent Reports • Learning Progress',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w900,
              color: AppColors.ink,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _ReportStat('Weekly Points', '${_store.weeklyPoints}', const Color(0xFF5A9CFF)),
              const SizedBox(width: 10),
              _ReportStat('Streak', '${_store.streakDays}d', const Color(0xFFFF6A88)),
              const SizedBox(width: 10),
              _ReportStat('Stars', '${_store.stars}', const Color(0xFFFFB300)),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            'Weekly Goal: ${_store.weeklyPoints} / ${_store.weeklyGoal} pts • '
            'Daily Missions: ${_store.completedMissions}/${_store.dailyMissions.length}',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: AppColors.ink.withValues(alpha: 0.72),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAchievementsSummary() {
    return FancyCard(
      padding: const EdgeInsets.all(16),
      color: Colors.white.withValues(alpha: 0.96),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Achievements Overview',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w900,
              color: AppColors.ink,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              Chip(
                label: Text(
                  '🏆 ${_store.unlockedTrophiesCount}/${_store.trophies.length} Trophies',
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
              ),
              Chip(
                label: Text(
                  '🎖️ ${_store.unlockedBadgesCount}/${_store.badges.length} Badges',
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
              ),
              Chip(
                label: Text(
                  '🧥 ${_store.unlockedCostumesCount}/${_store.costumes.length} Costumes',
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActivityHistoryCard() {
    final history = _store.activityHistory;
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
                  'Activity History',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    color: AppColors.ink,
                  ),
                ),
              ),
              if (_store.privateJournalProtected)
                const Text(
                  '🔒 Notes Hidden',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    color: AppColors.deepPurple,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 10),
          if (history.isEmpty)
            Text(
              'No activity history recorded.',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppColors.ink.withValues(alpha: 0.6),
              ),
            )
          else
            for (int i = 0; i < history.length && i < 6; i++) ...[
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          history[i].title,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w800,
                            color: AppColors.ink,
                          ),
                        ),
                        Text(
                          '${history[i].category} • ${history[i].timeLabel}',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: AppColors.ink.withValues(alpha: 0.6),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    '+${history[i].points} pts',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF2E8B5E),
                    ),
                  ),
                ],
              ),
              if (i != history.length - 1 && i < 5)
                Divider(height: 14, color: AppColors.ink.withValues(alpha: 0.08)),
            ],
        ],
      ),
    );
  }

  Widget _buildPrivacyConsentControls() {
    return FancyCard(
      padding: const EdgeInsets.all(16),
      color: Colors.white.withValues(alpha: 0.96),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Consent, Privacy & Safe Navigation',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w900,
              color: AppColors.ink,
            ),
          ),
          const SizedBox(height: 10),
          _ToggleRow(
            title: 'Parental Consent',
            subtitle: 'Allow private classroom participation & progress tracking',
            value: _store.parentalConsentGiven,
            onChanged: _store.setParentalConsent,
          ),
          const Divider(height: 14),
          _ToggleRow(
            title: 'Private Journal Protection',
            subtitle: 'Keep child\'s personal feelings journal notes hidden from reports',
            value: _store.privateJournalProtected,
            onChanged: _store.setPrivateJournalProtected,
          ),
          const Divider(height: 14),
          _ToggleRow(
            title: 'Safe Child Navigation',
            subtitle: 'Require adult math & PIN gate for parent and teacher areas',
            value: _store.safeChildNavigation,
            onChanged: _store.setSafeChildNavigation,
          ),
        ],
      ),
    );
  }

  Widget _buildAudioSettingsCard() {
    final sound = SoundController.instance;
    return FancyCard(
      padding: const EdgeInsets.all(16),
      color: Colors.white.withValues(alpha: 0.96),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Audio, Voice & Sound Test',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w900,
              color: AppColors.ink,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Test Buddy TTS voice, sound effects, and open volume/mute settings.',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColors.ink.withValues(alpha: 0.65),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: () {
                    sound.testBuddyVoice();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Testing ${sound.selectedStoryVoice} voice...'),
                        duration: const Duration(seconds: 2),
                      ),
                    );
                  },
                  icon: const Icon(Icons.record_voice_over_rounded, size: 18),
                  label: const Text('Test Buddy Voice'),
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.deepPurple,
                    foregroundColor: Colors.white,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => sound.testSoundEffects(),
                  icon: const Icon(Icons.music_note_rounded, size: 18),
                  label: const Text('Test SFX'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: TextButton.icon(
              onPressed: () => showSoundControlsSheet(context),
              icon: const Icon(Icons.tune_rounded),
              label: const Text('Open Volume & Mute Settings'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSecurityAndDeletionCard() {
    return FancyCard(
      padding: const EdgeInsets.all(16),
      color: Colors.white.withValues(alpha: 0.96),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'PIN & Data Deletion Controls',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w900,
              color: AppColors.ink,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _pinUpdateController,
                  keyboardType: TextInputType.number,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'New 4+ Digit PIN',
                    border: OutlineInputBorder(),
                    isDense: true,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              FilledButton(
                onPressed: () {
                  if (_pinUpdateController.text.trim().length >= 4) {
                    _store.updateParentPin(_pinUpdateController.text);
                    _pinUpdateController.clear();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Parent PIN updated.')),
                    );
                  }
                },
                style: FilledButton.styleFrom(backgroundColor: AppColors.deepPurple),
                child: const Text('Save PIN'),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _store.clearActivityHistory,
                  icon: const Icon(Icons.history_toggle_off_rounded, size: 18),
                  label: const Text('Clear History'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: FilledButton.icon(
                  onPressed: _confirmResetAll,
                  icon: const Icon(Icons.delete_forever_rounded, size: 18),
                  label: const Text('Delete Data'),
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFFD92B56),
                    foregroundColor: Colors.white,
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

class _ReportStat extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _ReportStat(this.label, this.value, this.color);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w900,
                color: color,
              ),
            ),
            Text(
              label,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w800,
                color: AppColors.ink,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ToggleRow extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _ToggleRow({
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  color: AppColors.ink,
                ),
              ),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppColors.ink.withValues(alpha: 0.65),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Switch(
          value: value,
          onChanged: onChanged,
          activeThumbColor: AppColors.deepPurple,
        ),
      ],
    );
  }
}
