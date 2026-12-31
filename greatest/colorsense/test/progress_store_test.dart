import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:colorsense/models/progress_store.dart';
import 'package:colorsense/models/sound_controller.dart';
import 'package:colorsense/widgets/colorful_background.dart';
import 'package:colorsense/widgets/rainbow_buddy.dart';
import 'package:colorsense/widgets/sound_controls_bar.dart';
import 'package:colorsense/screens/progress_screen.dart';
import 'package:colorsense/screens/rewards_screen.dart';
import 'package:colorsense/screens/leaderboard_screen.dart';
import 'package:colorsense/screens/breathing_screen.dart';
import 'package:colorsense/screens/drawing_studio_screen.dart';
import 'package:colorsense/screens/feelings_journal_screen.dart';
import 'package:colorsense/screens/magical_map_screen.dart';
import 'package:colorsense/screens/parent_section_screen.dart';
import 'package:colorsense/screens/teacher_dashboard_screen.dart';

void main() {
  test('ProgressStore tracks weekly points, daily missions, streaks, goals, and 7-day progress', () {
    final store = ProgressStore.instance;

    expect(store.week.length, 7);
    expect(store.weeklyPoints, 35);
    expect(store.streakDays, 3);
    expect(store.weeklyGoal, 100);
    expect(store.dailyMissions.length, 3);

    final initialStars = store.stars;
    store.completeMission('m2');
    expect(store.weeklyPoints, 45);
    expect(store.todayPoints, 10);
    expect(store.stars, initialStars + 1);
    expect(store.dailyGoalMet, isFalse);

    store.completeMission('m3');
    expect(store.weeklyPoints, 55);
    expect(store.todayPoints, 20);
    expect(store.dailyGoalMet, isTrue);
    expect(store.week[store.todayIndex].goalMet, isTrue);
    expect(store.streakDays, 4);

    // Completing all missions & earning stars unlocks trophy, badge, and costume celebrations.
    expect(store.trophies.firstWhere((t) => t.id == 't3').unlocked, isTrue);
    expect(store.badges.firstWhere((b) => b.id == 'b3').unlocked, isTrue);
    expect(store.costumes.firstWhere((c) => c.id == 'cool_shades').unlocked, isTrue);
    expect(store.pendingCelebrations, isNotEmpty);

    // Equipping unlocked costume succeeds; equipping locked costume returns false.
    expect(store.equipCostume('cool_shades'), isTrue);
    expect(store.equippedCostumeId, 'cool_shades');
    expect(store.equipCostume('super_cape'), isFalse);

    store.setWeeklyGoal(140);
    expect(store.weeklyGoal, 140);
    expect(store.weeklyGoalMet, isFalse);
  });

  testWidgets('ProgressScreen displays all 5 tracking sections', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: ProgressScreen(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('My Progress'), findsOneWidget);
    expect(find.text('Weekly Points'), findsOneWidget);
    expect(find.text('Learning Streak'), findsOneWidget);
    expect(find.text('Weekly Goal'), findsOneWidget);
    expect(find.text('7-Day Progress Tracker'), findsOneWidget);
    expect(find.text('Daily Missions'), findsOneWidget);
  });

  testWidgets('RewardsScreen displays stars, costumes, trophies, badges and celebrates unlocks', (WidgetTester tester) async {
    // Clear any leftover queued celebrations from previous unit test.
    while (ProgressStore.instance.popCelebration() != null) {}

    await tester.pumpWidget(
      const MaterialApp(
        home: RewardsScreen(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('My Rewards'), findsOneWidget);
    expect(find.text('Unlockable Stars'), findsOneWidget);
    expect(find.text('Character Costumes'), findsOneWidget);
    expect(find.text('Trophies'), findsOneWidget);
    expect(find.text('Badges'), findsOneWidget);

    // Earn a star to reach 15 stars and trigger celebration dialog(s).
    await tester.tap(find.text('+1 Star'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 250));

    expect(find.text('Awesome!'), findsOneWidget);
    while (find.text('Awesome!').evaluate().isNotEmpty) {
      await tester.tap(find.text('Awesome!'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 250));
    }
  });

  testWidgets('LeaderboardScreen supports private classroom rankings and optional participation', (WidgetTester tester) async {
    final store = ProgressStore.instance;
    store.setLeaderboardOptIn(true);

    await tester.pumpWidget(
      const MaterialApp(
        home: LeaderboardScreen(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Classroom Board'), findsOneWidget);
    expect(find.text('Kid-Safe'), findsOneWidget);
    expect(find.text('Private Class Rankings'), findsOneWidget);
    expect(find.textContaining('(You)'), findsOneWidget);

    // Toggle optional participation off -> hides current user from rankings.
    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();

    expect(find.textContaining('(You)'), findsNothing);
    expect(find.textContaining('Private Mode'), findsOneWidget);
  });

  testWidgets('BreathingScreen switches between balloon, flower, and ocean modes', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: BreathingScreen()));
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.text('Calm Breathing'), findsOneWidget);
    expect(find.text('Balloon'), findsOneWidget);
    expect(find.text('Flower'), findsOneWidget);
    expect(find.text('Ocean'), findsOneWidget);

    await tester.tap(find.text('Ocean'));
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.text('Start Breathing'), findsOneWidget);
  });

  testWidgets('DrawingStudioScreen renders brushes, colors, eraser, undo, redo, and save', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: DrawingStudioScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Drawing Studio'), findsOneWidget);
    expect(find.text('Round'), findsOneWidget);
    expect(find.text('Marker'), findsOneWidget);
    expect(find.text('Sparkle'), findsOneWidget);
    expect(find.text('Eraser'), findsOneWidget);
    expect(find.text('Save'), findsOneWidget);
    expect(find.byIcon(Icons.undo_rounded), findsOneWidget);
    expect(find.byIcon(Icons.redo_rounded), findsOneWidget);
  });

  testWidgets('FeelingsJournalScreen saves private mood check-in and shows weekly chart', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: FeelingsJournalScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Feelings Journal'), findsOneWidget);
    expect(find.text('Weekly Emotion Chart'), findsOneWidget);

    await tester.tap(find.text('Calm').first);
    await tester.enterText(find.byType(TextField), 'Feeling peaceful today');
    await tester.tap(find.text('Save Private Check-In'));
    await tester.pumpAndSettle();

    expect(find.text('Feeling peaceful today'), findsOneWidget);
  });

  testWidgets('MagicalMapScreen displays forests, beaches, schools, and missions', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: MagicalMapScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Magical World Map'), findsOneWidget);
    expect(find.text('Forests'), findsOneWidget);
    expect(find.text('Beaches'), findsOneWidget);
    expect(find.text('Schools'), findsOneWidget);
    expect(find.text('Missions'), findsOneWidget);

    await tester.tap(find.text('Beaches'));
    await tester.pumpAndSettle();
    expect(find.text('Sparkle Beach'), findsOneWidget);
  });

  testWidgets('ParentSectionScreen enforces adult math, PIN, lockout, and shows reports & controls', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: ParentSectionScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Protected Parents Section'), findsOneWidget);
    expect(find.textContaining('14 × 6'), findsOneWidget);

    // 3 failed attempts trigger retry lockout.
    for (int i = 0; i < 3; i++) {
      await tester.tap(find.text('Unlock Section'));
      await tester.pump();
    }
    expect(find.textContaining('Locked ('), findsOneWidget);

    // Advance 30s past lockout timer.
    await tester.pump(const Duration(seconds: 31));
    expect(find.text('Unlock Section'), findsOneWidget);

    // Enter valid math answer (84) and default parent PIN (2468).
    final fields = find.byType(TextField);
    await tester.enterText(fields.at(0), '84');
    await tester.enterText(fields.at(1), '2468');
    await tester.tap(find.text('Unlock Section'));
    await tester.pumpAndSettle();

    expect(find.text('Parent Reports • Learning Progress'), findsOneWidget);
    expect(find.text('Achievements Overview'), findsOneWidget);
    expect(find.text('Activity History'), findsOneWidget);
    expect(find.text('Consent, Privacy & Safe Navigation'), findsOneWidget);
    expect(find.text('Audio, Voice & Sound Test'), findsOneWidget);
    expect(find.text('Test Buddy Voice'), findsOneWidget);
    expect(find.text('PIN & Data Deletion Controls'), findsOneWidget);

    await tester.ensureVisible(find.text('Test Buddy Voice'));
    await tester.tap(find.text('Test Buddy Voice'));
    await tester.pump();
    expect(SoundController.instance.lastSpokenLine, contains('ColorSense voice is working'));
  });

  testWidgets('TeacherDashboardScreen unlocks with teacher gate and shows classroom management & challenges', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: TeacherDashboardScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Protected Teacher Dashboard'), findsOneWidget);
    expect(find.textContaining('12 × 7'), findsOneWidget);

    final fields = find.byType(TextField);
    await tester.enterText(fields.at(0), '84');
    await tester.enterText(fields.at(1), '1357');
    await tester.tap(find.text('Unlock Section'));
    await tester.pumpAndSettle();

    expect(find.text('Classroom Management'), findsOneWidget);
    expect(find.text('Student Progress'), findsOneWidget);
    expect(find.text('Weekly Challenges'), findsOneWidget);
  });

  test('SoundController manages music, SFX, story voices, and mute all', () {
    final sound = SoundController.instance;
    if (sound.isAllMuted) sound.toggleMuteAll();
    expect(sound.isAllMuted, isFalse);

    sound.setMusicTrack('Ocean Calm');
    expect(sound.selectedMusicTrack, 'Ocean Calm');

    sound.setStoryVoice('Gentle Owl');
    expect(sound.selectedStoryVoice, 'Gentle Owl');

    sound.toggleMuteAll();
    expect(sound.isAllMuted, isTrue);
    expect(sound.musicEnabled, isFalse);
    expect(sound.sfxEnabled, isFalse);
    expect(sound.voiceEnabled, isFalse);

    sound.toggleMuteAll();
    expect(sound.isAllMuted, isFalse);

    sound.setMusicVolume(0.4);
    sound.setSfxVolume(0.5);
    sound.setVoiceVolume(0.8);
    expect(sound.musicVolume, 0.4);
    expect(sound.sfxVolume, 0.5);
    expect(sound.voiceVolume, 0.8);
  });

  testWidgets('Animated background, buddy movements, and SoundControlsSheet render properly', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: ColorfulBackground(
            animate: true,
            child: Center(
              child: RainbowBuddy(
                size: 120,
                wave: true,
                animate: true,
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.byType(RainbowBuddy), findsOneWidget);

    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: SoundControlsSheet()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Sound, Music & Story Voices'), findsOneWidget);
    expect(find.text('Background Music'), findsOneWidget);
    expect(find.text('Story Voices'), findsOneWidget);
    expect(find.text('Sound Effects'), findsOneWidget);
    expect(find.text('Mute All'), findsOneWidget);
  });
}
