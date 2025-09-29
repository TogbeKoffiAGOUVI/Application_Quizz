class ThemeModel {
  final int id;
  final String title;
  final int phaseId;

  ThemeModel({
    required this.id,
    required this.title,
    required this.phaseId,
  });

  factory ThemeModel.fromJson(Map<String, dynamic> json) {
    return ThemeModel(
      id: json['id'],
      title: json['title'],
      phaseId: json['phase_id'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'phase_id': phaseId,
    };
  }
}
