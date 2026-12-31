import 'package:material_ui/material_ui.dart';

enum PrepositionCategory {
  place(
    label: 'Place',
    subtitle: 'Where something is',
    icon: Icons.location_on_rounded,
    color: Color(0xFF4F46E5),
  ),
  time(
    label: 'Time',
    subtitle: 'When something happens',
    icon: Icons.schedule_rounded,
    color: Color(0xFF0D9488),
  ),
  direction(
    label: 'Direction',
    subtitle: 'Where something moves',
    icon: Icons.trending_flat_rounded,
    color: Color(0xFFD97706),
  ),
  cause(
    label: 'Cause & Agent',
    subtitle: 'Why, how, or by whom',
    icon: Icons.lightbulb_rounded,
    color: Color(0xFFE11D48),
  );

  const PrepositionCategory({
    required this.label,
    required this.subtitle,
    required this.icon,
    required this.color,
  });

  final String label;
  final String subtitle;
  final IconData icon;
  final Color color;
}

class PrepositionExample {
  const PrepositionExample({
    required this.sentence,
    required this.highlight,
    required this.note,
  });

  final String sentence;
  final String highlight;
  final String note;
}

class PrepositionLesson {
  const PrepositionLesson({
    required this.id,
    required this.word,
    required this.category,
    required this.summary,
    required this.rule,
    required this.tip,
    required this.examples,
    required this.commonMistake,
    required this.correctUsage,
  });

  final String id;
  final String word;
  final PrepositionCategory category;
  final String summary;
  final String rule;
  final String tip;
  final List<PrepositionExample> examples;
  final String commonMistake;
  final String correctUsage;
}

class PracticeQuestion {
  const PracticeQuestion({
    required this.id,
    required this.category,
    required this.sentenceBefore,
    required this.sentenceAfter,
    required this.options,
    required this.correctAnswer,
    required this.explanation,
    required this.difficulty,
  });

  final String id;
  final PrepositionCategory category;
  final String sentenceBefore;
  final String sentenceAfter;
  final List<String> options;
  final String correctAnswer;
  final String explanation;
  final String difficulty;

  String get fullSentence => '$sentenceBefore $correctAnswer $sentenceAfter';
}

class QuizSessionRecord {
  const QuizSessionRecord({
    required this.id,
    required this.categoryLabel,
    required this.score,
    required this.total,
    required this.completedAt,
  });

  final String id;
  final String categoryLabel;
  final int score;
  final int total;
  final DateTime completedAt;

  double get accuracy => total == 0 ? 0 : score / total;

  Map<String, dynamic> toJson() => {
        'id': id,
        'categoryLabel': categoryLabel,
        'score': score,
        'total': total,
        'completedAt': completedAt.toIso8601String(),
      };

  factory QuizSessionRecord.fromJson(Map<String, dynamic> json) {
    return QuizSessionRecord(
      id: json['id'] as String? ?? '',
      categoryLabel: json['categoryLabel'] as String? ?? 'Mixed',
      score: json['score'] as int? ?? 0,
      total: json['total'] as int? ?? 0,
      completedAt: DateTime.tryParse(json['completedAt'] as String? ?? '') ?? DateTime.now(),
    );
  }
}
