import 'option.dart';

class Question {
  final int id;
  final String content;
  final int themeId;
  final List<Option> options;

  Question({
    required this.id,
    required this.content,
    required this.themeId,
    required this.options,
  });

  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      id: json['id'],
      content: json['content'],
      themeId: json['theme_id'],
      options: (json['options'] as List)
          .map((opt) => Option.fromJson(opt))
          .toList(),
    );
  }
}
