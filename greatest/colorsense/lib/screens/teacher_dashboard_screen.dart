import 'package:material_ui/material_ui.dart';
import '../models/progress_store.dart';
import '../theme/app_theme.dart';
import '../widgets/adult_gate_card.dart';
import '../widgets/colorful_background.dart';
import '../widgets/fancy_widgets.dart';

class TeacherDashboardScreen extends StatefulWidget {
  const TeacherDashboardScreen({super.key});

  @override
  State<TeacherDashboardScreen> createState() => _TeacherDashboardScreenState();
}

class _TeacherDashboardScreenState extends State<TeacherDashboardScreen> {
  final ProgressStore _store = ProgressStore.instance;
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
    super.dispose();
  }

  Future<void> _showAddStudentDialog() async {
    final nameCtrl = TextEditingController();
    final emojiCtrl = TextEditingController(text: '🐥');

    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
        title: const Text('Add Student Alias'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(
                labelText: 'Kid-Safe Nickname (e.g. Wise Koala)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: emojiCtrl,
              decoration: const InputDecoration(
                labelText: 'Avatar Emoji',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              _store.addClassroomStudent(nameCtrl.text, emojiCtrl.text);
              Navigator.pop(ctx);
            },
            style: FilledButton.styleFrom(backgroundColor: AppColors.deepPurple),
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  Future<void> _showNewChallengeDialog() async {
    final titleCtrl = TextEditingController();
    final descCtrl = TextEditingController();

    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
        title: const Text('New Weekly Challenge'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleCtrl,
              decoration: const InputDecoration(
                labelText: 'Challenge Title',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: descCtrl,
              decoration: const InputDecoration(
                labelText: 'Description',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              _store.addWeeklyChallenge(
                title: titleCtrl.text,
                description: descCtrl.text,
                rewardPoints: 20,
              );
              Navigator.pop(ctx);
            },
            style: FilledButton.styleFrom(backgroundColor: AppColors.deepPurple),
            child: const Text('Create'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ColorfulBackground(
        gradientColors: const [
          Color(0xFFEFFFF4),
          Color(0xFFDFF8EA),
          Color(0xFFE9F7FF),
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
                      ? _buildTeacherContent()
                      : AdultGateCard(
                          title: 'Protected Teacher Dashboard',
                          subtitle: 'Adult math check & teacher PIN required (default PIN: 1357)',
                          expectedPin: _store.teacherPin,
                          mathA: 12,
                          mathB: 7,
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
                  'Teacher Dashboard',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                    color: AppColors.ink,
                  ),
                ),
                Text(
                  'Classroom management, student progress & challenges',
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
              tooltip: 'Lock Teacher Dashboard',
              icon: const Icon(Icons.lock_rounded, color: AppColors.deepPurple),
            ),
        ],
      ),
    );
  }

  Widget _buildTeacherContent() {
    final students = _store.classroomRankings;
    final challenges = _store.weeklyChallenges;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FancyCard(
          padding: const EdgeInsets.all(16),
          color: Colors.white.withValues(alpha: 0.96),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Classroom Management',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                        color: AppColors.ink,
                      ),
                    ),
                  ),
                  FilledButton.tonalIcon(
                    onPressed: _showAddStudentDialog,
                    icon: const Icon(Icons.person_add_rounded, size: 18),
                    label: const Text('Add Student'),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                'Class: ${_store.classroomName} • Private Code: ${_store.classroomCode}',
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                  color: AppColors.deepPurple,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '${students.length} active learners • Safe alias mode enabled',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppColors.ink.withValues(alpha: 0.65),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        FancyCard(
          padding: const EdgeInsets.all(16),
          color: Colors.white.withValues(alpha: 0.96),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Student Progress',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                  color: AppColors.ink,
                ),
              ),
              const SizedBox(height: 12),
              for (int i = 0; i < students.length; i++) ...[
                Row(
                  children: [
                    Text(students[i].avatarEmoji, style: const TextStyle(fontSize: 22)),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            students[i].nickname,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w800,
                              color: AppColors.ink,
                            ),
                          ),
                          Text(
                            '${students[i].streakDays}-day streak',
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
                      '${students[i].weeklyPoints} pts',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w900,
                        color: AppColors.deepPurple,
                      ),
                    ),
                  ],
                ),
                if (i != students.length - 1)
                  Divider(height: 14, color: AppColors.ink.withValues(alpha: 0.08)),
              ],
            ],
          ),
        ),
        const SizedBox(height: 18),
        FancyCard(
          padding: const EdgeInsets.all(16),
          color: Colors.white.withValues(alpha: 0.96),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Weekly Challenges',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                        color: AppColors.ink,
                      ),
                    ),
                  ),
                  FilledButton.tonalIcon(
                    onPressed: _showNewChallengeDialog,
                    icon: const Icon(Icons.add_rounded, size: 18),
                    label: const Text('New'),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              for (int i = 0; i < challenges.length; i++) ...[
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${challenges[i].title} (+${challenges[i].rewardPoints} pts)',
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w800,
                              color: AppColors.ink,
                            ),
                          ),
                          Text(
                            challenges[i].description,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: AppColors.ink.withValues(alpha: 0.65),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Switch(
                      value: challenges[i].active,
                      onChanged: (_) => _store.toggleWeeklyChallenge(challenges[i].id),
                      activeThumbColor: AppColors.deepPurple,
                    ),
                  ],
                ),
                if (i != challenges.length - 1)
                  Divider(height: 14, color: AppColors.ink.withValues(alpha: 0.08)),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
