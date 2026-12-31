import 'package:material_ui/material_ui.dart';

class Mission {
  final String id;
  final String title;
  final IconData icon;
  final Color color;
  final int points;
  bool done;
  Mission({required this.id, required this.title, required this.icon, required this.color, required this.points, this.done = false});
}

class DayProgress {
  final String label; // Mon...
  final String short;
  int points;
  bool goalMet;
  DayProgress({required this.label, required this.short, this.points = 0, this.goalMet = false});
}

enum AchievementKind { starMilestone, trophy, badge, costume }

class StarMilestone {
  final String id;
  final String title;
  final int targetStars;
  final int bonusPoints;
  bool unlocked;
  StarMilestone({
    required this.id,
    required this.title,
    required this.targetStars,
    required this.bonusPoints,
    this.unlocked = false,
  });
}

class TrophyItem {
  final String id;
  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final String requirementLabel;
  bool unlocked;
  TrophyItem({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.requirementLabel,
    this.unlocked = false,
  });
}

class BadgeItem {
  final String id;
  final String title;
  final String description;
  final String emoji;
  final Color color;
  bool unlocked;
  BadgeItem({
    required this.id,
    required this.title,
    required this.description,
    required this.emoji,
    required this.color,
    this.unlocked = false,
  });
}

class BuddyCostume {
  final String id;
  final String name;
  final String description;
  final String emoji;
  final Color color;
  final int requiredStars;
  bool unlocked;
  BuddyCostume({
    required this.id,
    required this.name,
    required this.description,
    required this.emoji,
    required this.color,
    required this.requiredStars,
    this.unlocked = false,
  });
}

class CelebrationEvent {
  final AchievementKind kind;
  final String id;
  final String title;
  final String subtitle;
  final Color color;
  final IconData? icon;
  final String? emoji;
  final String? costumeId;

  const CelebrationEvent({
    required this.kind,
    required this.id,
    required this.title,
    required this.subtitle,
    required this.color,
    this.icon,
    this.emoji,
    this.costumeId,
  });
}

class ClassroomEntry {
  final String id;
  final String nickname;
  final String avatarEmoji;
  final int weeklyPoints;
  final int streakDays;
  final bool isCurrentUser;

  const ClassroomEntry({
    required this.id,
    required this.nickname,
    required this.avatarEmoji,
    required this.weeklyPoints,
    required this.streakDays,
    this.isCurrentUser = false,
  });
}

class ActivityLogEntry {
  final String title;
  final String category;
  final int points;
  final String timeLabel;

  const ActivityLogEntry({
    required this.title,
    required this.category,
    required this.points,
    required this.timeLabel,
  });
}

class WeeklyChallenge {
  final String id;
  final String title;
  final String description;
  final int rewardPoints;
  bool active;

  WeeklyChallenge({
    required this.id,
    required this.title,
    required this.description,
    required this.rewardPoints,
    this.active = true,
  });
}

class ProgressStore extends ChangeNotifier {
  ProgressStore._();
  static final ProgressStore instance = ProgressStore._();

  int stars = 12;
  int weeklyPoints = 35;
  int streakDays = 3;
  int weeklyGoal = 100;
  int dailyGoal = 20;
  String equippedCostumeId = 'classic';

  // Child-safe private classroom leaderboard settings
  bool leaderboardOptIn = true;
  bool classroomJoined = true;
  String classroomName = 'Rainbow Room 2B';
  String classroomCode = 'RBW-204';
  String playerNickname = 'Sunny Explorer';
  String playerAvatarEmoji = '🦋';

  final List<ClassroomEntry> _classmates = [
    const ClassroomEntry(id: 'c1', nickname: 'Brave Owl', avatarEmoji: '🦉', weeklyPoints: 85, streakDays: 5),
    const ClassroomEntry(id: 'c2', nickname: 'Kind Fox', avatarEmoji: '🦊', weeklyPoints: 70, streakDays: 4),
    const ClassroomEntry(id: 'c3', nickname: 'Happy Panda', avatarEmoji: '🐼', weeklyPoints: 50, streakDays: 3),
    const ClassroomEntry(id: 'c4', nickname: 'Gentle Bear', avatarEmoji: '🐻', weeklyPoints: 30, streakDays: 2),
    const ClassroomEntry(id: 'c5', nickname: 'Clever Bunny', avatarEmoji: '🐰', weeklyPoints: 20, streakDays: 2),
  ];

  // Protected Parent & Teacher Controls
  String parentPin = '2468';
  String teacherPin = '1357';
  bool parentalConsentGiven = true;
  bool privateJournalProtected = true;
  bool safeChildNavigation = true;

  final List<ActivityLogEntry> activityHistory = [
    const ActivityLogEntry(
      title: 'Completed "Learn 3 colors" mission',
      category: 'Daily Mission',
      points: 10,
      timeLabel: 'Today, 10:15 AM',
    ),
    const ActivityLogEntry(
      title: 'Played Emotion Explorer',
      category: 'Learning',
      points: 15,
      timeLabel: 'Yesterday, 4:30 PM',
    ),
    const ActivityLogEntry(
      title: 'Finished Ocean Breathing cycle',
      category: 'Calm Breathing',
      points: 10,
      timeLabel: 'Mon, 3:20 PM',
    ),
  ];

  final List<WeeklyChallenge> weeklyChallenges = [
    WeeklyChallenge(
      id: 'wc1',
      title: 'Kindness Week',
      description: 'Send 3 friendly cheers in Rainbow Room 2B',
      rewardPoints: 20,
      active: true,
    ),
    WeeklyChallenge(
      id: 'wc2',
      title: 'Calm Explorer',
      description: 'Complete 3 nature breathing sessions this week',
      rewardPoints: 15,
      active: true,
    ),
    WeeklyChallenge(
      id: 'wc3',
      title: 'Rainbow Artist',
      description: 'Save 1 colorful artwork in Drawing Studio',
      rewardPoints: 15,
      active: false,
    ),
  ];

  final List<CelebrationEvent> pendingCelebrations = [];

  final List<StarMilestone> starMilestones = [
    StarMilestone(id: 's1', title: '10-Star Spark', targetStars: 10, bonusPoints: 10, unlocked: true),
    StarMilestone(id: 's2', title: '15-Star Shiner', targetStars: 15, bonusPoints: 15, unlocked: false),
    StarMilestone(id: 's3', title: '25-Star Supernova', targetStars: 25, bonusPoints: 25, unlocked: false),
    StarMilestone(id: 's4', title: '40-Star Galaxy', targetStars: 40, bonusPoints: 35, unlocked: false),
  ];

  final List<TrophyItem> trophies = [
    TrophyItem(
      id: 't1',
      title: 'Color Starter Cup',
      description: 'Reach 30 weekly learning points',
      icon: Icons.emoji_events_rounded,
      color: const Color(0xFFFFB84D),
      requirementLabel: '30 weekly pts',
      unlocked: true,
    ),
    TrophyItem(
      id: 't2',
      title: '3-Day Streak Cup',
      description: 'Keep your learning streak going for 3 days',
      icon: Icons.local_fire_department_rounded,
      color: const Color(0xFFFF6A88),
      requirementLabel: '3-day streak',
      unlocked: true,
    ),
    TrophyItem(
      id: 't3',
      title: 'Daily Mission Hero',
      description: 'Complete all 3 daily missions in one day',
      icon: Icons.workspace_premium_rounded,
      color: const Color(0xFF7C6AE6),
      requirementLabel: '3/3 missions',
      unlocked: false,
    ),
    TrophyItem(
      id: 't4',
      title: 'Weekly Champion',
      description: 'Reach 100% of your weekly goal',
      icon: Icons.military_tech_rounded,
      color: const Color(0xFF43C98A),
      requirementLabel: 'Weekly goal met',
      unlocked: false,
    ),
  ];

  final List<BadgeItem> badges = [
    BadgeItem(
      id: 'b1',
      title: 'Rainbow Friend',
      description: 'Started your ColorSense adventure',
      emoji: '🌈',
      color: const Color(0xFF60A5FA),
      unlocked: true,
    ),
    BadgeItem(
      id: 'b2',
      title: 'Star Collector',
      description: 'Collect 15 bright stars',
      emoji: '🌟',
      color: const Color(0xFFFFB84D),
      unlocked: false,
    ),
    BadgeItem(
      id: 'b3',
      title: 'Goal Getter',
      description: 'Meet today\'s learning goal',
      emoji: '🎯',
      color: const Color(0xFF43C98A),
      unlocked: false,
    ),
    BadgeItem(
      id: 'b4',
      title: 'Super Streaker',
      description: 'Reach a 4-day learning streak',
      emoji: '🔥',
      color: const Color(0xFFFF6A88),
      unlocked: false,
    ),
    BadgeItem(
      id: 'b5',
      title: 'Point Master',
      description: 'Earn 60 weekly points',
      emoji: '⚡',
      color: const Color(0xFFA78BFA),
      unlocked: false,
    ),
  ];

  final List<BuddyCostume> costumes = [
    BuddyCostume(
      id: 'classic',
      name: 'Classic Buddy',
      description: 'Original cheerful rainbow look',
      emoji: '🌈',
      color: const Color(0xFF7BDFF2),
      requiredStars: 0,
      unlocked: true,
    ),
    BuddyCostume(
      id: 'party_hat',
      name: 'Party Hat',
      description: 'Festive cone hat with a pom-pom',
      emoji: '🥳',
      color: const Color(0xFFFF8FB7),
      requiredStars: 10,
      unlocked: true,
    ),
    BuddyCostume(
      id: 'cool_shades',
      name: 'Cool Shades',
      description: 'Sunny rainbow-cool sunglasses',
      emoji: '😎',
      color: const Color(0xFF60A5FA),
      requiredStars: 13,
      unlocked: false,
    ),
    BuddyCostume(
      id: 'royal_crown',
      name: 'Royal Crown',
      description: 'Golden crown for color royalty',
      emoji: '👑',
      color: const Color(0xFFFFC84D),
      requiredStars: 15,
      unlocked: false,
    ),
    BuddyCostume(
      id: 'wizard_hat',
      name: 'Wizard Hat',
      description: 'Starry purple magic hat',
      emoji: '🧙',
      color: const Color(0xFF8B5CF6),
      requiredStars: 20,
      unlocked: false,
    ),
    BuddyCostume(
      id: 'super_cape',
      name: 'Hero Cape',
      description: 'Super-powered color hero cape',
      emoji: '🦸',
      color: const Color(0xFFFF5E7E),
      requiredStars: 25,
      unlocked: false,
    ),
  ];

  final List<Mission> dailyMissions = [
    Mission(id: 'm1', title: 'Learn 3 colors', icon: Icons.palette_rounded, color: const Color(0xFFFF9A9E), points: 10, done: true),
    Mission(id: 'm2', title: 'Try a feeling game', icon: Icons.videogame_asset_rounded, color: const Color(0xFF8EC5FF), points: 10, done: false),
    Mission(id: 'm3', title: 'Read an emotion story', icon: Icons.auto_stories_rounded, color: const Color(0xFF7BE3B0), points: 10, done: false),
  ];

  final List<DayProgress> week = [
    DayProgress(label: 'Mon', short: 'M', points: 20, goalMet: true),
    DayProgress(label: 'Tue', short: 'T', points: 15, goalMet: false),
    DayProgress(label: 'Wed', short: 'W', points: 0, goalMet: false),
    DayProgress(label: 'Thu', short: 'T', points: 0, goalMet: false),
    DayProgress(label: 'Fri', short: 'F', points: 0, goalMet: false),
    DayProgress(label: 'Sat', short: 'S', points: 0, goalMet: false),
    DayProgress(label: 'Sun', short: 'S', points: 0, goalMet: false),
  ];

  // Today is index 2 (Wed) for demo; makes tracker feel alive.
  int todayIndex = 2;

  int get completedMissions => dailyMissions.where((m) => m.done).length;
  int get todayPoints => week[todayIndex].points;
  bool get dailyGoalMet => todayPoints >= dailyGoal;
  bool get weeklyGoalMet => weeklyPoints >= weeklyGoal;
  int get unlockedTrophiesCount => trophies.where((t) => t.unlocked).length;
  int get unlockedBadgesCount => badges.where((b) => b.unlocked).length;
  int get unlockedCostumesCount => costumes.where((c) => c.unlocked).length;
  BuddyCostume get equippedCostume => costumes.firstWhere(
        (c) => c.id == equippedCostumeId,
        orElse: () => costumes.first,
      );

  List<ClassroomEntry> get classroomRankings {
    if (!classroomJoined) return const [];
    final entries = <ClassroomEntry>[
      ..._classmates,
      if (leaderboardOptIn)
        ClassroomEntry(
          id: 'me',
          nickname: playerNickname,
          avatarEmoji: playerAvatarEmoji,
          weeklyPoints: weeklyPoints,
          streakDays: streakDays,
          isCurrentUser: true,
        ),
    ];
    entries.sort((a, b) => b.weeklyPoints.compareTo(a.weeklyPoints));
    return entries;
  }

  int? get currentUserRank {
    if (!classroomJoined || !leaderboardOptIn) return null;
    final list = classroomRankings;
    final idx = list.indexWhere((e) => e.isCurrentUser);
    return idx == -1 ? null : idx + 1;
  }

  void setLeaderboardOptIn(bool value) {
    if (leaderboardOptIn == value) return;
    leaderboardOptIn = value;
    notifyListeners();
  }

  void joinPrivateClassroom({required String code, String? nickname}) {
    final trimmed = code.trim().toUpperCase();
    if (trimmed.isEmpty) return;
    classroomCode = trimmed;
    classroomName = trimmed == 'RBW-204' ? 'Rainbow Room 2B' : 'Classroom $trimmed';
    if (nickname != null && nickname.trim().isNotEmpty) {
      playerNickname = nickname.trim();
    }
    classroomJoined = true;
    notifyListeners();
  }

  void leavePrivateClassroom() {
    classroomJoined = false;
    notifyListeners();
  }

  void setParentalConsent(bool value) {
    parentalConsentGiven = value;
    if (!value) {
      leaderboardOptIn = false;
    }
    notifyListeners();
  }

  void setPrivateJournalProtected(bool value) {
    privateJournalProtected = value;
    notifyListeners();
  }

  void setSafeChildNavigation(bool value) {
    safeChildNavigation = value;
    notifyListeners();
  }

  void updateParentPin(String newPin) {
    final trimmed = newPin.trim();
    if (trimmed.length >= 4) {
      parentPin = trimmed;
      notifyListeners();
    }
  }

  void logActivity(String title, String category, int points) {
    activityHistory.insert(
      0,
      ActivityLogEntry(
        title: title,
        category: category,
        points: points,
        timeLabel: 'Just now',
      ),
    );
    notifyListeners();
  }

  void clearActivityHistory() {
    activityHistory.clear();
    notifyListeners();
  }

  void resetAllChildProgress() {
    stars = 0;
    weeklyPoints = 0;
    streakDays = 0;
    for (final d in week) {
      d.points = 0;
      d.goalMet = false;
    }
    for (final m in dailyMissions) {
      m.done = false;
    }
    activityHistory.clear();
    notifyListeners();
  }

  void updateClassroomDetails(String name, String code) {
    if (name.trim().isNotEmpty) classroomName = name.trim();
    if (code.trim().isNotEmpty) classroomCode = code.trim().toUpperCase();
    notifyListeners();
  }

  void addClassroomStudent(String nickname, String avatarEmoji) {
    final clean = nickname.trim();
    if (clean.isEmpty) return;
    _classmates.add(
      ClassroomEntry(
        id: 'c${_classmates.length + 1}',
        nickname: clean,
        avatarEmoji: avatarEmoji.trim().isEmpty ? '🐣' : avatarEmoji.trim(),
        weeklyPoints: 0,
        streakDays: 0,
      ),
    );
    notifyListeners();
  }

  void toggleWeeklyChallenge(String id) {
    final matches = weeklyChallenges.where((c) => c.id == id).toList();
    if (matches.isEmpty) return;
    matches.first.active = !matches.first.active;
    notifyListeners();
  }

  void addWeeklyChallenge({
    required String title,
    required String description,
    required int rewardPoints,
  }) {
    if (title.trim().isEmpty) return;
    weeklyChallenges.insert(
      0,
      WeeklyChallenge(
        id: 'wc${weeklyChallenges.length + 1}',
        title: title.trim(),
        description: description.trim().isEmpty
            ? 'Complete this classroom challenge!'
            : description.trim(),
        rewardPoints: rewardPoints,
        active: true,
      ),
    );
    notifyListeners();
  }
  double get dailyProgress =>
      dailyGoal <= 0 ? 0.0 : (todayPoints / dailyGoal).clamp(0.0, 1.0);
  double get weeklyProgress =>
      weeklyGoal <= 0 ? 0.0 : (weeklyPoints / weeklyGoal).clamp(0.0, 1.0);
  int get daysGoalMet => week.where((d) => d.goalMet).length;

  void setWeeklyGoal(int goal) {
    if (goal <= 0 || goal == weeklyGoal) return;
    weeklyGoal = goal;
    _checkUnlocks();
    notifyListeners();
  }

  void setDailyGoal(int goal) {
    if (goal <= 0 || goal == dailyGoal) return;
    dailyGoal = goal;
    for (final day in week) {
      day.goalMet = day.points >= dailyGoal;
    }
    _checkUnlocks();
    notifyListeners();
  }

  void completeMission(String id) {
    final m = dailyMissions.where((m) => m.id == id).toList();
    if (m.isEmpty || m.first.done) return;
    m.first.done = true;
    addPoints(m.first.points, addStar: true);
  }

  void addPoints(int amount, {bool addStar = false}) {
    weeklyPoints += amount;
    week[todayIndex].points += amount;
    if (week[todayIndex].points >= dailyGoal) {
      final wasMet = week[todayIndex].goalMet;
      week[todayIndex].goalMet = true;
      if (!wasMet) {
        // streak increases when today's goal first met
        streakDays += 1;
      }
    }
    if (addStar) stars += 1;
    _checkUnlocks();
    notifyListeners();
  }

  void earnStars(int count) {
    if (count <= 0) return;
    stars += count;
    _checkUnlocks();
    notifyListeners();
  }

  bool equipCostume(String id) {
    final matches = costumes.where((c) => c.id == id && c.unlocked).toList();
    if (matches.isEmpty) return false;
    equippedCostumeId = id;
    notifyListeners();
    return true;
  }

  CelebrationEvent? popCelebration() {
    if (pendingCelebrations.isEmpty) return null;
    return pendingCelebrations.removeAt(0);
  }

  void _checkUnlocks() {
    for (final milestone in starMilestones) {
      if (!milestone.unlocked && stars >= milestone.targetStars) {
        milestone.unlocked = true;
        pendingCelebrations.add(
          CelebrationEvent(
            kind: AchievementKind.starMilestone,
            id: milestone.id,
            title: milestone.title,
            subtitle: 'You collected ${milestone.targetStars} bright stars!',
            color: const Color(0xFFFFB300),
            icon: Icons.star_rounded,
          ),
        );
      }
    }

    for (final costume in costumes) {
      if (!costume.unlocked && stars >= costume.requiredStars) {
        costume.unlocked = true;
        pendingCelebrations.add(
          CelebrationEvent(
            kind: AchievementKind.costume,
            id: costume.id,
            title: '${costume.name} Unlocked!',
            subtitle: costume.description,
            color: costume.color,
            emoji: costume.emoji,
            costumeId: costume.id,
          ),
        );
      }
    }

    void unlockTrophy(String id) {
      final t = trophies.firstWhere((e) => e.id == id);
      if (!t.unlocked) {
        t.unlocked = true;
        pendingCelebrations.add(
          CelebrationEvent(
            kind: AchievementKind.trophy,
            id: t.id,
            title: t.title,
            subtitle: t.description,
            color: t.color,
            icon: t.icon,
          ),
        );
      }
    }

    if (weeklyPoints >= 30) unlockTrophy('t1');
    if (streakDays >= 3) unlockTrophy('t2');
    if (completedMissions == dailyMissions.length) unlockTrophy('t3');
    if (weeklyGoalMet) unlockTrophy('t4');

    void unlockBadge(String id) {
      final b = badges.firstWhere((e) => e.id == id);
      if (!b.unlocked) {
        b.unlocked = true;
        pendingCelebrations.add(
          CelebrationEvent(
            kind: AchievementKind.badge,
            id: b.id,
            title: '${b.title} Badge!',
            subtitle: b.description,
            color: b.color,
            emoji: b.emoji,
          ),
        );
      }
    }

    if (stars >= 15) unlockBadge('b2');
    if (dailyGoalMet) unlockBadge('b3');
    if (streakDays >= 4) unlockBadge('b4');
    if (weeklyPoints >= 60) unlockBadge('b5');
  }

  void recordActivity(String name) {
    // gentle auto-reward when child visits learning activities
    // avoid double-counting by only giving small points for some actions
    // but keep simple: no-op here; missions handle points.
  }

  void resetDailyForDemo() {
    for (final m in dailyMissions) { m.done = false; }
    notifyListeners();
  }
}
