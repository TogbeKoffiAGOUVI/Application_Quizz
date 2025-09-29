class Phase {
  final int id;
  final String title;
  final int points;

  Phase({required this.id, required this.title, required this.points});

  factory Phase.fromJson(Map<String, dynamic> json) {
    return Phase(id: json['id'], title: json['title'], points: json['points']);
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'title': title, 'points': points};
  }
}
