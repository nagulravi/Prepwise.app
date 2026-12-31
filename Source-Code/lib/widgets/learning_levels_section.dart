import 'package:material_ui/material_ui.dart';

import '../providers/prepwise_controller.dart';
import '../theme/app_theme.dart';

class LearningLevel {
  const LearningLevel({
    required this.name,
    required this.subtitle,
    required this.difficulty,
    required this.lessonIds,
    required this.icon,
    required this.color,
  });

  final String name;
  final String subtitle;
  final String difficulty;
  final List<String> lessonIds;
  final IconData icon;
  final Color color;
}

class LearningLevelsSection extends StatelessWidget {
  const LearningLevelsSection({
    super.key,
    required this.controller,
    required this.onStartDifficulty,
  });

  final PrepwiseController controller;
  final ValueChanged<String> onStartDifficulty;

  static const List<LearningLevel> levels = [
    LearningLevel(
      name: 'Beginner',
      subtitle: 'Core everyday place, time & starter words',
      difficulty: 'Easy',
      lessonIds: [
        'place_in',
        'place_on',
        'place_at',
        'place_under',
        'place_behind',
        'place_beside',
        'time_at',
        'time_on',
        'time_in',
        'time_before',
        'time_after',
        'dir_to',
        'dir_from',
      ],
      icon: Icons.looks_one_rounded,
      color: AppTheme.successGreen,
    ),
    LearningLevel(
      name: 'Intermediate',
      subtitle: 'Nuanced pairs, duration & movement rules',
      difficulty: 'Medium',
      lessonIds: [
        'place_between',
        'place_among',
        'time_since',
        'time_for',
        'dir_into',
        'dir_out_of',
        'dir_through',
        'dir_toward',
        'cause_by',
        'cause_with',
      ],
      icon: Icons.looks_two_rounded,
      color: AppTheme.accentAmber,
    ),
    LearningLevel(
      name: 'Advanced',
      subtitle: 'Precision clauses, boundaries & idioms',
      difficulty: 'Hard',
      lessonIds: [
        'time_until',
        'dir_across',
        'cause_because_of',
        'cause_of',
        'cause_about',
      ],
      icon: Icons.looks_3_rounded,
      color: AppTheme.accentRose,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Learning Levels',
          style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 10),
        ...levels.map((level) {
          final done = level.lessonIds.where(controller.isLessonCompleted).length;
          final total = level.lessonIds.length;
          final progress = total == 0 ? 0.0 : done / total;
          return Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: level.color.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(level.icon, color: level.color, size: 22),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              level.name,
                              style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              '$done/$total',
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: level.color,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 2),
                        Text(
                          level.subtitle,
                          style: theme.textTheme.labelSmall?.copyWith(color: colors.onSurfaceVariant),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 6),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(99),
                          child: LinearProgressIndicator(
                            value: progress,
                            minHeight: 5,
                            backgroundColor: level.color.withValues(alpha: 0.14),
                            valueColor: AlwaysStoppedAnimation<Color>(level.color),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  FilledButton.tonal(
                    onPressed: () => onStartDifficulty(level.difficulty),
                    child: const Text('Quiz'),
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }
}
