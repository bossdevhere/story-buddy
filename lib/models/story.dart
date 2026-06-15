class Story {
  final String storyText;
  final String question;
  final List<String> options;
  final String answer;

  Story({
    required this.storyText,
    required this.question,
    required this.options,
    required this.answer,
  });

  factory Story.fromJson(Map<String, dynamic> json) {
    return Story(
      storyText: json['story'] as String,
      question: json['question'] as String,
      options: List<String>.from(json['options'] as List),
      answer: json['answer'] as String,
    );
  }
}
