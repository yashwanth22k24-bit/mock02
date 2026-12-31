import 'package:material_ui/material_ui.dart';
import '../models/progress_store.dart';
import '../theme/app_theme.dart';
import '../widgets/colorful_background.dart';
import '../widgets/fancy_widgets.dart';

class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({super.key});

  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen> {
  final ProgressStore _store = ProgressStore.instance;

  @override
  void initState() {
    super.initState();
    _store.addListener(_onStoreChanged);
  }

  void _onStoreChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _store.removeListener(_onStoreChanged);
    super.dispose();
  }

  Future<void> _showJoinClassDialog() async {
    final codeController = TextEditingController(text: _store.classroomCode);
    final nickController = TextEditingController(text: _store.playerNickname);

    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: const Text(
          'Private Classroom',
          style: TextStyle(fontWeight: FontWeight.w900, color: AppColors.ink),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Enter your teacher\'s private class code and a fun nickname. No real names or chat are shared.',
              style: TextStyle(fontSize: 13),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: codeController,
              textCapitalization: TextCapitalization.characters,
              decoration: const InputDecoration(
                labelText: 'Class Code (e.g. RBW-204)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: nickController,
              decoration: const InputDecoration(
                labelText: 'Fun Nickname',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          if (_store.classroomJoined)
            TextButton(
              onPressed: () {
                _store.leavePrivateClassroom();
                Navigator.pop(ctx);
              },
              child: const Text('Leave Class'),
            ),
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              _store.joinPrivateClassroom(
                code: codeController.text,
                nickname: nickController.text,
              );
              Navigator.pop(ctx);
            },
            style: FilledButton.styleFrom(backgroundColor: AppColors.deepPurple),
            child: const Text('Join'),
          ),
        ],
      ),
    );
  }

  void _sendKindCheer(ClassroomEntry entry) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Sent a friendly cheer to ${entry.nickname}! 👏'),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final rankings = _store.classroomRankings;
    final myRank = _store.currentUserRank;

    return Scaffold(
      body: ColorfulBackground(
        gradientColors: const [
          Color(0xFFBEEBFF),
          Color(0xFFE9F7FF),
          Color(0xFFFFF4D6),
          Color(0xFFFFE5CC),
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
                    _buildPrivacyAndClassroomCard(myRank),
                    const SizedBox(height: 18),
                    if (!_store.classroomJoined)
                      _buildNoClassroomCard()
                    else ...[
                      if (!_store.leaderboardOptIn) ...[
                        _buildOptedOutBanner(),
                        const SizedBox(height: 14),
                      ],
                      if (rankings.length >= 3) ...[
                        _buildPodium(rankings.take(3).toList()),
                        const SizedBox(height: 18),
                      ],
                      _buildRankingsList(rankings),
                    ],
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
                    'Classroom Board',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      color: AppColors.ink,
                    ),
                  ),
                  Text(
                    'Weekly points in your private class',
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
                color: const Color(0xFFDFF7EA),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.white, width: 2),
              ),
              child: const Row(
                children: [
                  Icon(Icons.shield_rounded, color: Color(0xFF2E8B5E), size: 16),
                  SizedBox(width: 4),
                  Text(
                    'Kid-Safe',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF2E8B5E),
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

  Widget _buildPrivacyAndClassroomCard(int? myRank) {
    return FancyCard(
      padding: const EdgeInsets.all(16),
      color: Colors.white.withValues(alpha: 0.96),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: const Color(0xFFF3EEFF),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(Icons.school_rounded, color: AppColors.deepPurple),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _store.classroomJoined
                          ? _store.classroomName
                          : 'No Classroom Joined',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w900,
                        color: AppColors.ink,
                      ),
                    ),
                    Text(
                      _store.classroomJoined
                          ? 'Private Code: ${_store.classroomCode}'
                              '${myRank != null ? ' • Rank #$myRank' : ''}'
                          : 'Join with a teacher code to see your class',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColors.ink.withValues(alpha: 0.65),
                      ),
                    ),
                  ],
                ),
              ),
              TextButton(
                onPressed: _showJoinClassDialog,
                child: Text(
                  _store.classroomJoined ? 'Change' : 'Join',
                  style: const TextStyle(fontWeight: FontWeight.w900),
                ),
              ),
            ],
          ),
          const Divider(height: 20),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Optional Participation',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: AppColors.ink,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      _store.leaderboardOptIn
                          ? 'Sharing weekly points using fun nickname "${_store.playerNickname}"'
                          : 'Private mode: your score is hidden from classroom rankings',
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
                value: _store.leaderboardOptIn,
                onChanged: _store.setLeaderboardOptIn,
                activeThumbColor: AppColors.deepPurple,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildNoClassroomCard() {
    return FancyCard(
      padding: const EdgeInsets.all(20),
      color: Colors.white.withValues(alpha: 0.96),
      child: Column(
        children: [
          const Text('🏫', style: TextStyle(fontSize: 42)),
          const SizedBox(height: 10),
          const Text(
            'Learning Solo Right Now',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w900,
              color: AppColors.ink,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Join a private classroom with your teacher\'s code whenever you\'re ready!',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppColors.ink.withValues(alpha: 0.7),
            ),
          ),
          const SizedBox(height: 14),
          FilledButton(
            onPressed: _showJoinClassDialog,
            style: FilledButton.styleFrom(backgroundColor: AppColors.deepPurple),
            child: const Text('Join Private Classroom'),
          ),
        ],
      ),
    );
  }

  Widget _buildOptedOutBanner() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFF3EEFF),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white, width: 2),
      ),
      child: Row(
        children: [
          const Icon(Icons.visibility_off_rounded, color: AppColors.deepPurple),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'You are in Private Mode. Your ${_store.weeklyPoints} weekly points are saved for you and hidden from classmates.',
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: AppColors.ink,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPodium(List<ClassroomEntry> topThree) {
    return FancyCard(
      padding: const EdgeInsets.all(16),
      color: Colors.white.withValues(alpha: 0.96),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'This Week\'s Cheer Leaders',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w900,
              color: AppColors.ink,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: _PodiumColumn(
                  entry: topThree[1],
                  rank: 2,
                  height: 76,
                  color: const Color(0xFF93C5FD),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _PodiumColumn(
                  entry: topThree[0],
                  rank: 1,
                  height: 98,
                  color: const Color(0xFFFFD86B),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _PodiumColumn(
                  entry: topThree[2],
                  rank: 3,
                  height: 62,
                  color: const Color(0xFFFFB88C),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRankingsList(List<ClassroomEntry> rankings) {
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
                  'Private Class Rankings',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    color: AppColors.ink,
                  ),
                ),
              ),
              Text(
                '${rankings.length} learners',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  color: AppColors.deepPurple,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          for (int i = 0; i < rankings.length; i++) ...[
            _RankingRow(
              rank: i + 1,
              entry: rankings[i],
              onCheer: rankings[i].isCurrentUser
                  ? null
                  : () => _sendKindCheer(rankings[i]),
            ),
            if (i != rankings.length - 1)
              Divider(height: 14, color: AppColors.ink.withValues(alpha: 0.08)),
          ],
        ],
      ),
    );
  }
}

class _PodiumColumn extends StatelessWidget {
  final ClassroomEntry entry;
  final int rank;
  final double height;
  final Color color;

  const _PodiumColumn({
    required this.entry,
    required this.rank,
    required this.height,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(entry.avatarEmoji, style: const TextStyle(fontSize: 28)),
        const SizedBox(height: 4),
        Text(
          entry.isCurrentUser ? 'You' : entry.nickname,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w900,
            color: AppColors.ink,
          ),
        ),
        Text(
          '${entry.weeklyPoints} pts',
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            color: AppColors.ink.withValues(alpha: 0.65),
          ),
        ),
        const SizedBox(height: 6),
        Container(
          height: height,
          width: double.infinity,
          decoration: BoxDecoration(
            color: color,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
          ),
          child: Center(
            child: Text(
              '#$rank',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w900,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _RankingRow extends StatelessWidget {
  final int rank;
  final ClassroomEntry entry;
  final VoidCallback? onCheer;

  const _RankingRow({
    required this.rank,
    required this.entry,
    this.onCheer,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: entry.isCurrentUser
            ? const Color(0xFFF3EEFF)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 28,
            child: Text(
              '#$rank',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w900,
                color: rank <= 3 ? AppColors.deepPurple : AppColors.ink.withValues(alpha: 0.6),
              ),
            ),
          ),
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(13),
              border: Border.all(color: const Color(0xFFEAE4FA)),
            ),
            child: Center(
              child: Text(entry.avatarEmoji, style: const TextStyle(fontSize: 22)),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  entry.isCurrentUser ? '${entry.nickname} (You)' : entry.nickname,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: AppColors.ink,
                  ),
                ),
                Text(
                  '${entry.streakDays}-day streak',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: AppColors.ink.withValues(alpha: 0.6),
                  ),
                ),
              ],
            ),
          ),
          Text(
            '${entry.weeklyPoints} pts',
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w900,
              color: AppColors.deepPurple,
            ),
          ),
          if (onCheer != null) ...[
            const SizedBox(width: 6),
            IconButton(
              onPressed: onCheer,
              tooltip: 'Send Cheer',
              icon: const Text('👏', style: TextStyle(fontSize: 18)),
            ),
          ],
        ],
      ),
    );
  }
}
