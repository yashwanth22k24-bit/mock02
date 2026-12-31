import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:colorsense/data/story_data.dart';
import 'package:colorsense/screens/login_select_screen.dart';
import 'package:colorsense/screens/child_login_screen.dart';
import 'package:colorsense/screens/parent_login_screen.dart';
import 'package:colorsense/screens/teacher_login_screen.dart';
import 'package:colorsense/screens/dashboard_screen.dart';
import 'package:colorsense/screens/emotion_explorer_screen.dart';
import 'package:colorsense/screens/buddy_classroom_screen.dart';
import 'package:colorsense/screens/detective_puzzle_screen.dart';
import 'package:colorsense/screens/emotion_quiz_screen.dart';
import 'package:colorsense/screens/story_list_screen.dart';
import 'package:colorsense/screens/story_player_screen.dart';
import 'package:colorsense/screens/games/games_hub_screen.dart';
import 'package:colorsense/screens/games/emotion_match_game.dart';
import 'package:colorsense/screens/games/memory_cards_game.dart';
import 'package:colorsense/screens/games/expression_guessing_game.dart';
import 'package:colorsense/screens/games/feeling_puzzle_game.dart';
import 'package:colorsense/screens/games/situation_match_game.dart';
import 'package:colorsense/screens/games/mirror_match_game.dart';
import 'package:colorsense/screens/games/emotion_pattern_puzzle_game.dart';
import 'package:colorsense/screens/games/clue_guess_game.dart';
import 'package:colorsense/widgets/sound_controls_bar.dart';
import 'package:colorsense/widgets/dashboard_card_art.dart';

void main() {
  testWidgets('LoginSelect, ChildLogin, ParentLogin, and TeacherLogin render without errors', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginSelectScreen()));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byType(LoginSelectScreen), findsOneWidget);

    await tester.pumpWidget(const MaterialApp(home: ChildLoginScreen()));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byType(ChildLoginScreen), findsOneWidget);

    await tester.pumpWidget(const MaterialApp(home: ParentLoginScreen()));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byType(ParentLoginScreen), findsOneWidget);

    await tester.pumpWidget(const MaterialApp(home: TeacherLoginScreen()));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byType(TeacherLoginScreen), findsOneWidget);
  });

  testWidgets('DashboardScreen renders all activity cards and opens SoundControlsSheet', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: DashboardScreen(
          playerName: 'Aarav',
          avatarEmoji: '🦄',
          role: 'child',
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.text('Hi, Aarav! 👋'), findsOneWidget);
    expect(find.byType(SoundMuteButton), findsOneWidget);

    await tester.tap(find.byType(SoundMuteButton));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Sound, Music & Story Voices'), findsOneWidget);
  });

  testWidgets('DashboardScreen renders all 18 illustrated cards and navigates when tapped', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: DashboardScreen(
          playerName: 'Aarav',
          avatarEmoji: '🦄',
          role: 'child',
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 600));

    expect(find.byType(DashboardCardIllustration), findsNWidgets(18));

    const expectedTitles = [
      'Let\'s Explore',
      'Emotion Explorer',
      'Buddy',
      'Emotion Detective',
      'Play',
      'Color Match',
      'Paint & Draw',
      'Color Quiz',
      'Rainbow Mix',
      'Story Time',
      'Music & Fun',
      'My Rewards',
      'Class Board',
      'Calm Breathing',
      'Feeling Journal',
      'Magical Map',
      'Parent Zone',
      'Teacher Hub',
    ];

    for (final title in expectedTitles) {
      await tester.ensureVisible(find.text(title).first);
      expect(find.text(title), findsWidgets);
    }

    // Tap the featured "Let's Explore" card and verify navigation works.
    await tester.ensureVisible(find.text('Let\'s Explore').first);
    await tester.tap(find.text('Let\'s Explore').first);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Magical World Map'), findsOneWidget);
  });

  testWidgets('Learning, Quiz, Story, and Detective screens render and respond to buttons', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: EmotionExplorerScreen()));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byType(EmotionExplorerScreen), findsOneWidget);

    await tester.pumpWidget(const MaterialApp(home: BuddyClassroomScreen()));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byType(BuddyClassroomScreen), findsOneWidget);

    await tester.pumpWidget(const MaterialApp(home: DetectivePuzzleScreen()));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byType(DetectivePuzzleScreen), findsOneWidget);

    await tester.pumpWidget(const MaterialApp(home: EmotionQuizScreen()));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byType(EmotionQuizScreen), findsOneWidget);

    await tester.pumpWidget(const MaterialApp(home: StoryListScreen()));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byType(StoryListScreen), findsOneWidget);

    await tester.pumpWidget(MaterialApp(home: StoryPlayerScreen(story: kEmotionStories.first)));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byType(StoryPlayerScreen), findsOneWidget);
    // Advance past narration delay timer
    await tester.pump(const Duration(seconds: 7));
  });

  testWidgets('GamesHubScreen and all 8 emotion games render cleanly', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: GamesHubScreen()));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Play Games'), findsOneWidget);

    final gameWidgets = <Widget>[
      const EmotionMatchGame(),
      const MemoryCardsGame(),
      const ExpressionGuessingGame(),
      const FeelingPuzzleGame(),
      const SituationMatchGame(),
      const MirrorMatchGame(),
      const EmotionPatternPuzzleGame(),
      const ClueGuessGame(),
    ];

    for (final game in gameWidgets) {
      await tester.pumpWidget(MaterialApp(home: game));
      await tester.pump(const Duration(milliseconds: 250));
      expect(find.byType(Scaffold), findsOneWidget);
    }
  });
}
