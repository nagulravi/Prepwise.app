import '../models/preposition_models.dart';

class SessionScoreBreakdown {
  const SessionScoreBreakdown({
    required this.basePoints,
    required this.accuracyBonus,
    required this.totalPoints,
    required this.percentage,
    required this.grade,
    required this.label,
  });

  final int basePoints;
  final int accuracyBonus;
  final int totalPoints;
  final int percentage;
  final String grade;
  final String label;
}

abstract final class ScoreSystem {
  static const int pointsPerCorrect = 10;

  static SessionScoreBreakdown calculate({
    required int score,
    required int total,
  }) {
    final safeTotal = total <= 0 ? 1 : total;
    final pct = ((score / safeTotal) * 100).round().clamp(0, 100);
    final base = score * pointsPerCorrect;
    final bonus = pct >= 90
        ? 25
        : pct >= 75
            ? 15
            : pct >= 50
                ? 5
                : 0;
    return SessionScoreBreakdown(
      basePoints: base,
      accuracyBonus: bonus,
      totalPoints: base + bonus,
      percentage: pct,
      grade: gradeForPercentage(pct),
      label: labelForPercentage(pct),
    );
  }

  static String gradeForPercentage(int percentage) {
    if (percentage >= 90) return 'A+';
    if (percentage >= 80) return 'A';
    if (percentage >= 70) return 'B';
    if (percentage >= 55) return 'C';
    return 'D';
  }

  static String labelForPercentage(int percentage) {
    if (percentage >= 90) return 'Outstanding';
    if (percentage >= 80) return 'Excellent';
    if (percentage >= 70) return 'Great Job';
    if (percentage >= 55) return 'Keep Going';
    return 'Needs Practice';
  }

  static int totalPointsFromHistory(List<QuizSessionRecord> history) {
    return history.fold<int>(
      0,
      (sum, r) => sum + calculate(score: r.score, total: r.total).totalPoints,
    );
  }

  static String learnerRank(int totalPoints) {
    if (totalPoints >= 600) return 'Preposition Master';
    if (totalPoints >= 350) return 'Grammar Expert';
    if (totalPoints >= 180) return 'Confident Learner';
    if (totalPoints >= 60) return 'Rising Explorer';
    return 'Beginner';
  }

  static int nextRankTarget(int totalPoints) {
    if (totalPoints >= 600) return 600;
    if (totalPoints >= 350) return 600;
    if (totalPoints >= 180) return 350;
    if (totalPoints >= 60) return 180;
    return 60;
  }
}
