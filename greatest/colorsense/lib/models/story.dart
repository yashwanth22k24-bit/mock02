import 'package:material_ui/material_ui.dart';

class StoryChoice {
  final String text;
  final String response;
  final String responseLine;
  final int nextChapter; // index in story.chapters, -1 means end

  const StoryChoice({
    required this.text,
    required this.response,
    required this.responseLine,
    required this.nextChapter,
  });
}

class FriendshipMission {
  final String title;
  final String description;
  final List<String> options;
  final int helpfulIndex; // index of the kindest choice (all are accepted, but this gets bonus)
  final String successResponse;
  final String successLine;

  const FriendshipMission({
    required this.title,
    required this.description,
    required this.options,
    required this.helpfulIndex,
    required this.successResponse,
    required this.successLine,
  });
}

class StoryChapter {
  final String title;
  final String narration;
  final String characterLine;
  final String mood;
  final String prompt; // shown above choices; empty for endings
  final List<StoryChoice> choices; // empty for ending chapter
  final FriendshipMission? mission;
  final String? endingLabel; // e.g. "Kind Heart Ending"

  const StoryChapter({
    required this.title,
    required this.narration,
    required this.characterLine,
    required this.mood,
    this.prompt = '',
    this.choices = const [],
    this.mission,
    this.endingLabel,
  });

  bool get isEnding => choices.isEmpty && mission == null;
}

class EmotionStory {
  final String id;
  final String title;
  final String emotionName;
  final String emoji;
  final Color color;
  final Color darkColor;
  final String sceneType;
  final String characterName;
  final String characterEmoji;
  final List<StoryChapter> chapters;

  const EmotionStory({
    required this.id,
    required this.title,
    required this.emotionName,
    required this.emoji,
    required this.color,
    required this.darkColor,
    required this.sceneType,
    required this.characterName,
    required this.characterEmoji,
    required this.chapters,
  });
}
