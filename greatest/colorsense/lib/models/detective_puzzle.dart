class DetectivePuzzle {
  final int caseNumber;
  final String title;
  final String characterName;
  final String scene;
  final List<String> clues;
  final String emotion; // matches Emotion.name in kEmotions
  final List<String> options;
  final String explanation;

  const DetectivePuzzle({
    required this.caseNumber,
    required this.title,
    required this.characterName,
    required this.scene,
    required this.clues,
    required this.emotion,
    required this.options,
    required this.explanation,
  });
}
