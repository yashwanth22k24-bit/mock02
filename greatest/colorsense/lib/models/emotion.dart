import 'package:material_ui/material_ui.dart';

class Emotion {
  final String name;
  final String emoji;
  final Color color;
  final Color darkColor;
  final String expression;
  final String tagline;
  final List<String> examples;
  final String buddyMessage;

  const Emotion({
    required this.name,
    required this.emoji,
    required this.color,
    required this.darkColor,
    required this.expression,
    required this.tagline,
    required this.examples,
    required this.buddyMessage,
  });
}

const List<Emotion> kEmotions = [
  Emotion(
    name: 'Happy',
    emoji: '😊',
    color: Color(0xFFFFD966),
    darkColor: Color(0xFFF4A900),
    expression: 'smiling',
    tagline: 'Feeling bright and cheerful!',
    buddyMessage: 'When you feel happy, your smile can light up the room!',
    examples: [
      'Getting a big hug from someone you love.',
      'Playing your favorite game with a friend.',
      'Eating your favorite yummy snack.',
    ],
  ),
  Emotion(
    name: 'Sad',
    emoji: '😢',
    color: Color(0xFF90CAF9),
    darkColor: Color(0xFF3D8BD9),
    expression: 'sad',
    tagline: 'Feeling down or tearful.',
    buddyMessage: 'It is okay to feel sad. Talking to someone can help.',
    examples: [
      'When your favorite toy breaks.',
      'When a friend cannot come to play.',
      'Missing someone you care about.',
    ],
  ),
  Emotion(
    name: 'Angry',
    emoji: '😠',
    color: Color(0xFFFF8A80),
    darkColor: Color(0xFFE04A4A),
    expression: 'angry',
    tagline: 'Feeling mad or upset.',
    buddyMessage: 'When you feel angry, take slow breaths to calm down.',
    examples: [
      'When someone knocks down your block tower.',
      'When you have to stop playing before you are ready.',
      'When something feels unfair.',
    ],
  ),
  Emotion(
    name: 'Scared',
    emoji: '😨',
    color: Color(0xFFCE93D8),
    darkColor: Color(0xFF8E5AA3),
    expression: 'scared',
    tagline: 'Feeling afraid or worried.',
    buddyMessage: 'Feeling scared is normal. A grown-up can help you feel safe.',
    examples: [
      'Hearing a loud thunder during a storm.',
      'Being in a dark room alone.',
      'Seeing a big dog barking loudly.',
    ],
  ),
  Emotion(
    name: 'Surprised',
    emoji: '😲',
    color: Color(0xFFFFCC80),
    darkColor: Color(0xFFF08A24),
    expression: 'surprised',
    tagline: 'Something unexpected happened!',
    buddyMessage: 'Surprises can be fun and exciting to discover!',
    examples: [
      'Opening a gift you did not expect.',
      'Seeing a magic trick for the first time.',
      'When a friend jumps out and says "Boo!" playfully.',
    ],
  ),
  Emotion(
    name: 'Excited',
    emoji: '🤩',
    color: Color(0xFFFFAB91),
    darkColor: Color(0xFFFF6D4A),
    expression: 'excited',
    tagline: 'Full of energy and can\'t wait!',
    buddyMessage: 'Excitement is that bouncy feeling when something great is coming!',
    examples: [
      'The night before your birthday party.',
      'Going on a trip to the park or zoo.',
      'Getting ready to open a new box of crayons.',
    ],
  ),
  Emotion(
    name: 'Calm',
    emoji: '😌',
    color: Color(0xFFA5D6A7),
    darkColor: Color(0xFF4E9E63),
    expression: 'calm',
    tagline: 'Peaceful, relaxed, and cozy.',
    buddyMessage: 'Calm feels like a quiet, warm hug inside.',
    examples: [
      'Listening to a soft bedtime story.',
      'Sitting quietly and coloring a picture.',
      'Cuddling with a soft blanket.',
    ],
  ),
  Emotion(
    name: 'Silly',
    emoji: '🤪',
    color: Color(0xFF80DEEA),
    darkColor: Color(0xFF00A6B8),
    expression: 'silly',
    tagline: 'Playful, goofy, and giggly!',
    buddyMessage: 'Being silly is a fun way to laugh and play!',
    examples: [
      'Making funny faces in the mirror.',
      'Dancing in a goofy way to music.',
      'Telling a joke that makes everyone laugh.',
    ],
  ),
  Emotion(
    name: 'Proud',
    emoji: '😎',
    color: Color(0xFFFFF59D),
    darkColor: Color(0xFFD4A800),
    expression: 'proud',
    tagline: 'Feeling great about what you did!',
    buddyMessage: 'Feeling proud means you worked hard and did something awesome!',
    examples: [
      'Finishing a puzzle all by yourself.',
      'Learning to tie your shoes.',
      'Sharing your toys kindly with a friend.',
    ],
  ),
  Emotion(
    name: 'Shy',
    emoji: '🙈',
    color: Color(0xFFF8BBD0),
    darkColor: Color(0xFFD96C97),
    expression: 'shy',
    tagline: 'Feeling quiet or a little nervous.',
    buddyMessage: 'It is okay to feel shy. You can take your time.',
    examples: [
      'Meeting someone new for the first time.',
      'Speaking in front of the class.',
      'Hiding behind a parent in a new place.',
    ],
  ),
  Emotion(
    name: 'Confused',
    emoji: '🤔',
    color: Color(0xFFB39DDB),
    darkColor: Color(0xFF6F55B5),
    expression: 'confused',
    tagline: 'Not sure what is happening.',
    buddyMessage: 'When you feel confused, asking a question is a superpower!',
    examples: [
      'When a game has rules you do not understand yet.',
      'Getting mixed up about which way to go.',
      'Not knowing the answer to a tricky question.',
    ],
  ),
  Emotion(
    name: 'Loved',
    emoji: '🥰',
    color: Color(0xFFF48FB1),
    darkColor: Color(0xFFE04F80),
    expression: 'loved',
    tagline: 'Feeling cared for and special.',
    buddyMessage: 'You are loved every single day, just for being you!',
    examples: [
      'When someone gives you a warm hug.',
      'When a family member says "I love you."',
      'When a friend shares something special with you.',
    ],
  ),
];
