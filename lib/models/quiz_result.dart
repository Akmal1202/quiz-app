class QuizResult {
  final int score;
  final int total;
  final DateTime date;

  QuizResult({
    required this.score,
    required this.total,
    required this.date,
  });

  Map<String, dynamic> toJson() => {
    'score': score,
    'total': total,
    'date': date.toIso8601String(),
  };

  factory QuizResult.fromJson(Map<String, dynamic> json) {
    return QuizResult(
      score: json['score'],
      total: json['total'],
      date: DateTime.parse(json['date']),
    );
  }
}
