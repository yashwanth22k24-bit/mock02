import 'package:material_ui/material_ui.dart';
import '../models/progress_store.dart';
import '../theme/app_theme.dart';
import '../widgets/colorful_background.dart';
import '../widgets/fancy_widgets.dart';

class MoodOption {
  final String id;
  final String label;
  final String emoji;
  final Color color;

  const MoodOption({
    required this.id,
    required this.label,
    required this.emoji,
    required this.color,
  });
}

class FeelingEntry {
  final String dayLabel;
  final MoodOption mood;
  final String note;

  const FeelingEntry({
    required this.dayLabel,
    required this.mood,
    required this.note,
  });
}

class FeelingsJournalScreen extends StatefulWidget {
  const FeelingsJournalScreen({super.key});

  @override
  State<FeelingsJournalScreen> createState() => _FeelingsJournalScreenState();
}

class _FeelingsJournalScreenState extends State<FeelingsJournalScreen> {
  static const List<MoodOption> _moods = [
    MoodOption(id: 'happy', label: 'Happy', emoji: '😊', color: Color(0xFFFFD86B)),
    MoodOption(id: 'calm', label: 'Calm', emoji: '😌', color: Color(0xFF7BE3B0)),
    MoodOption(id: 'excited', label: 'Excited', emoji: '🤩', color: Color(0xFFFF9A8B)),
    MoodOption(id: 'sad', label: 'Sad', emoji: '😢', color: Color(0xFF8EC5FF)),
    MoodOption(id: 'worried', label: 'Worried', emoji: '😟', color: Color(0xFFA78BFA)),
    MoodOption(id: 'angry', label: 'Angry', emoji: '😠', color: Color(0xFFFF6A88)),
  ];

  final TextEditingController _noteController = TextEditingController();
  int _selectedMoodIndex = 0;

  late final List<FeelingEntry> _weeklyEntries = [
    FeelingEntry(dayLabel: 'Mon', mood: _moods[0], note: 'Played color match with buddy!'),
    FeelingEntry(dayLabel: 'Tue', mood: _moods[1], note: 'Ocean breathing helped me relax.'),
    FeelingEntry(dayLabel: 'Wed', mood: _moods[2], note: 'Unlocked a new star milestone!'),
    FeelingEntry(dayLabel: 'Thu', mood: _moods[1], note: 'Quiet reading time in class.'),
    FeelingEntry(dayLabel: 'Fri', mood: _moods[0], note: 'Drew a rainbow castle.'),
  ];

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  void _saveEntry() {
    final mood = _moods[_selectedMoodIndex];
    final note = _noteController.text.trim().isEmpty
        ? 'Checked in feeling ${mood.label.toLowerCase()}.'
        : _noteController.text.trim();

    setState(() {
      _weeklyEntries.insert(
        0,
        FeelingEntry(dayLabel: 'Today', mood: mood, note: note),
      );
      _noteController.clear();
    });

    ProgressStore.instance.addPoints(5);
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Saved private ${mood.label} check-in! +5 pts 🔒')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ColorfulBackground(
        gradientColors: const [
          Color(0xFFE7F5FF),
          Color(0xFFF3EEFF),
          Color(0xFFFFF3DF),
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
                    _buildDailyCheckInCard(),
                    const SizedBox(height: 18),
                    _buildWeeklyEmotionChart(),
                    const SizedBox(height: 18),
                    _buildRecentEntriesCard(),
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
                    'Feelings Journal',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      color: AppColors.ink,
                    ),
                  ),
                  Text(
                    'Private daily mood & weekly emotion chart',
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
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFFF3EEFF),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.white, width: 2),
              ),
              child: const Row(
                children: [
                  Icon(Icons.lock_rounded, color: AppColors.deepPurple, size: 15),
                  SizedBox(width: 4),
                  Text(
                    'Private',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w900,
                      color: AppColors.deepPurple,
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

  Widget _buildDailyCheckInCard() {
    return FancyCard(
      padding: const EdgeInsets.all(16),
      color: Colors.white.withValues(alpha: 0.96),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'How are you feeling today?',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w900,
              color: AppColors.ink,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (int i = 0; i < _moods.length; i++)
                GestureDetector(
                  onTap: () => setState(() => _selectedMoodIndex = i),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: _selectedMoodIndex == i
                          ? _moods[i].color.withValues(alpha: 0.25)
                          : const Color(0xFFF6F4FC),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: _selectedMoodIndex == i
                            ? _moods[i].color
                            : Colors.transparent,
                        width: 2,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(_moods[i].emoji, style: const TextStyle(fontSize: 20)),
                        const SizedBox(width: 6),
                        Text(
                          _moods[i].label,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w800,
                            color: AppColors.ink,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 14),
          TextField(
            controller: _noteController,
            maxLines: 3,
            decoration: InputDecoration(
              hintText: 'Write a private note about your day (only you can see this)...',
              filled: true,
              fillColor: const Color(0xFFF8F7FC),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: _saveEntry,
              icon: const Icon(Icons.favorite_rounded),
              label: const Text(
                'Save Private Check-In',
                style: TextStyle(fontWeight: FontWeight.w900),
              ),
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.deepPurple,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWeeklyEmotionChart() {
    final counts = <String, int>{};
    for (final entry in _weeklyEntries) {
      counts[entry.mood.id] = (counts[entry.mood.id] ?? 0) + 1;
    }
    final total = _weeklyEntries.isEmpty ? 1 : _weeklyEntries.length;

    return FancyCard(
      padding: const EdgeInsets.all(16),
      color: Colors.white.withValues(alpha: 0.96),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Weekly Emotion Chart',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w900,
              color: AppColors.ink,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Your mood pattern across ${_weeklyEntries.length} check-ins',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: AppColors.ink.withValues(alpha: 0.6),
            ),
          ),
          const SizedBox(height: 14),
          for (final mood in _moods) ...[
            if ((counts[mood.id] ?? 0) > 0)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  children: [
                    Text(mood.emoji, style: const TextStyle(fontSize: 18)),
                    const SizedBox(width: 8),
                    SizedBox(
                      width: 64,
                      child: Text(
                        mood.label,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                          color: AppColors.ink,
                        ),
                      ),
                    ),
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: LinearProgressIndicator(
                          value: (counts[mood.id] ?? 0) / total,
                          minHeight: 12,
                          backgroundColor: const Color(0xFFF3F1F7),
                          valueColor: AlwaysStoppedAnimation<Color>(mood.color),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '${counts[mood.id]}',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w900,
                        color: AppColors.ink,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ],
      ),
    );
  }

  Widget _buildRecentEntriesCard() {
    return FancyCard(
      padding: const EdgeInsets.all(16),
      color: Colors.white.withValues(alpha: 0.96),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Private Notes',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w900,
              color: AppColors.ink,
            ),
          ),
          const SizedBox(height: 10),
          for (int i = 0; i < _weeklyEntries.length; i++) ...[
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: _weeklyEntries[i].mood.color.withValues(alpha: 0.22),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: Text(
                      _weeklyEntries[i].mood.emoji,
                      style: const TextStyle(fontSize: 22),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${_weeklyEntries[i].dayLabel} • ${_weeklyEntries[i].mood.label}',
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w900,
                          color: AppColors.ink,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        _weeklyEntries[i].note,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppColors.ink.withValues(alpha: 0.72),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (i != _weeklyEntries.length - 1)
              Divider(height: 16, color: AppColors.ink.withValues(alpha: 0.08)),
          ],
        ],
      ),
    );
  }
}
