class Score {
  final int id;
  final int userId;
  final int phaseId;
  final int points;
  final Map phase;

  Score({
    required this.id,
    required this.userId,
    required this.phaseId,
    required this.points,
    required this.phase,
  });

  factory Score.fromJson(Map<String, dynamic> json) {
    return Score(
      id: json['id'],
      userId: json['user_id'],
      phaseId: json['phase_id'],
      points: json['points'],
      phase: json['phase'],
    );
  }
}
