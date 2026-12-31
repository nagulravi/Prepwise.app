import 'package:material_ui/material_ui.dart';

import '../data/preposition_data.dart';
import '../models/preposition_models.dart';
import '../providers/prepwise_controller.dart';
import '../theme/app_theme.dart';
import '../utils/score_system.dart';
import '../widgets/lesson_detail_sheet.dart';
import 'leaderboard_screen.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({
    super.key,
    required this.controller,
  });

  final PrepwiseController controller;

  String _formatDate(DateTime dt) {
    final day = dt.day.toString().padLeft(2, '0');
    final month = dt.month.toString().padLeft(2, '0');
    final hour = dt.hour.toString().padLeft(2, '0');
    final min = dt.minute.toString().padLeft(2, '0');
    return '$day/$month/${dt.year} · $hour:$min';
  }

  Future<void> _confirmReset(BuildContext context) async {
    final shouldReset = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Reset progress?'),
        content: const Text(
          'This will clear your learned lessons, bookmarks, and quiz history on this device.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            style: FilledButton.styleFrom(backgroundColor: AppTheme.accentRose),
            child: const Text('Reset'),
          ),
        ],
      ),
    );
    if (shouldReset == true) {
      await controller.resetProgress();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final masteryPct = (controller.masteryProgress * 100).round();
    final accuracyPct = (controller.averageAccuracy * 100).round();
    final bookmarkedLessons = PrepositionData.lessons
        .where((l) => controller.isLessonBookmarked(l.id))
        .toList(growable: false);
    final completedLessons = PrepositionData.lessons
        .where((l) => controller.isLessonCompleted(l.id))
        .toList(growable: false);

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Your Progress',
                      style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
                    ),
                    Text(
                      'Stored offline on your device',
                      style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
              IconButton.filledTonal(
                tooltip: 'Open leaderboard',
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => LeaderboardScreen(controller: controller),
                  ),
                ),
                icon: const Icon(Icons.emoji_events_outlined),
              ),
              const SizedBox(width: 8),
              IconButton.filledTonal(
                tooltip: 'Reset local progress',
                onPressed: () => _confirmReset(context),
                icon: const Icon(Icons.refresh_rounded),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  SizedBox(
                    width: 82,
                    height: 82,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        CircularProgressIndicator(
                          value: controller.masteryProgress,
                          strokeWidth: 8,
                          backgroundColor: colors.primaryContainer.withValues(alpha: 0.55),
                          valueColor: AlwaysStoppedAnimation<Color>(colors.primary),
                        ),
                        Center(
                          child: Text(
                            '$masteryPct%',
                            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Overall Mastery',
                          style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${controller.completedCount} of ${controller.totalLessons} lessons learned',
                          style: theme.textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 12,
                          runSpacing: 4,
                          children: [
                            Text(
                              'Quizzes: ${controller.history.length}',
                              style: theme.textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w700),
                            ),
                            Text(
                              'Accuracy: ${controller.totalQuestionsAnswered == 0 ? '--' : '$accuracyPct%'}',
                              style: theme.textTheme.labelMedium?.copyWith(
                                color: AppTheme.accentTeal,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.stars_rounded, color: AppTheme.accentAmber, size: 22),
                      const SizedBox(width: 8),
                      Text(
                        'Score & Rank System',
                        style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: colors.primaryContainer,
                          borderRadius: BorderRadius.circular(99),
                        ),
                        child: Text(
                          'Grade: ${controller.overallGrade}',
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: colors.primary,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${controller.totalPoints} XP',
                              style: theme.textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.w800,
                                color: AppTheme.accentAmber,
                              ),
                            ),
                            Text(
                              controller.learnerRank,
                              style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                            ),
                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            'Best: ${controller.bestSessionScore} pts',
                            style: theme.textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w700),
                          ),
                          Text(
                            'Next: ${ScoreSystem.nextRankTarget(controller.totalPoints)} XP',
                            style: theme.textTheme.labelSmall?.copyWith(color: colors.onSurfaceVariant),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 22),
          Text(
            'Mastery by Category',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                children: PrepositionCategory.values.map((category) {
                  final total = PrepositionData.lessonsForCategory(category).length;
                  final done = controller.completedInCategory(category);
                  final progress = total == 0 ? 0.0 : done / total;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(category.icon, size: 18, color: category.color),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                category.label,
                                style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w700),
                              ),
                            ),
                            Text(
                              '$done / $total',
                              style: theme.textTheme.labelMedium?.copyWith(
                                color: colors.onSurfaceVariant,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(99),
                          child: LinearProgressIndicator(
                            value: progress,
                            minHeight: 7,
                            backgroundColor: category.color.withValues(alpha: 0.14),
                            valueColor: AlwaysStoppedAnimation<Color>(category.color),
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
          const SizedBox(height: 22),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Completed Lessons',
                  style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                ),
              ),
              Text(
                '${completedLessons.length}/${controller.totalLessons}',
                style: theme.textTheme.labelMedium?.copyWith(
                  color: AppTheme.successGreen,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          if (completedLessons.isEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Icon(Icons.check_circle_outline_rounded, color: colors.onSurfaceVariant),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'No completed lessons yet. Open any lesson and tap "Mark Lesson as Learned".',
                        style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                      ),
                    ),
                  ],
                ),
              ),
            )
          else
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: completedLessons
                  .map(
                    (lesson) => ActionChip(
                      avatar: const Icon(Icons.check_circle_rounded, size: 16, color: AppTheme.successGreen),
                      label: Text('${lesson.word} (${lesson.category.label})'),
                      onPressed: () => showLessonDetailSheet(
                        context: context,
                        lesson: lesson,
                        controller: controller,
                      ),
                    ),
                  )
                  .toList(),
            ),
          if (bookmarkedLessons.isNotEmpty) ...[
            const SizedBox(height: 22),
            Text(
              'Bookmarked Lessons',
              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: bookmarkedLessons
                  .map(
                    (lesson) => ActionChip(
                      avatar: Icon(Icons.bookmark_rounded, size: 16, color: lesson.category.color),
                      label: Text('${lesson.word} (${lesson.category.label})'),
                      onPressed: () => showLessonDetailSheet(
                        context: context,
                        lesson: lesson,
                        controller: controller,
                      ),
                    ),
                  )
                  .toList(),
            ),
          ],
          const SizedBox(height: 22),
          Text(
            'Quiz Scores Summary',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          Card(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
              child: Row(
                children: [
                  Expanded(
                    child: _ScoreMiniMetric(
                      value: '${controller.history.length}',
                      label: 'Quizzes',
                      color: AppTheme.primarySeed,
                    ),
                  ),
                  Expanded(
                    child: _ScoreMiniMetric(
                      value: '${controller.totalQuestionsAnswered}',
                      label: 'Answered',
                      color: AppTheme.accentTeal,
                    ),
                  ),
                  Expanded(
                    child: _ScoreMiniMetric(
                      value: '${controller.totalCorrectAnswers}',
                      label: 'Correct',
                      color: AppTheme.successGreen,
                    ),
                  ),
                  Expanded(
                    child: _ScoreMiniMetric(
                      value: '${controller.bestSessionScore}',
                      label: 'Best pts',
                      color: AppTheme.accentAmber,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 22),
          Text(
            'Recent Quiz History',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          if (controller.history.isEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Icon(Icons.quiz_outlined, size: 36, color: colors.onSurfaceVariant),
                    const SizedBox(height: 8),
                    Text(
                      'No quizzes completed yet',
                      style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Complete a session in the Practice tab to track your scores here.',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
            )
          else
            ...controller.history.take(10).map((record) {
              final breakdown = ScoreSystem.calculate(score: record.score, total: record.total);
              final pct = breakdown.percentage;
              return Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: (pct >= 75 ? AppTheme.successGreen : colors.primary)
                        .withValues(alpha: 0.14),
                    child: Text(
                      breakdown.grade,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        color: pct >= 75 ? AppTheme.successGreen : colors.primary,
                      ),
                    ),
                  ),
                  title: Text(
                    record.categoryLabel,
                    style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  subtitle: Text('${_formatDate(record.completedAt)} · +${breakdown.totalPoints} pts'),
                  trailing: Text(
                    '${record.score}/${record.total}',
                    style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                  ),
                ),
              );
            }),
        ],
      ),
    );
  }
}

class _ScoreMiniMetric extends StatelessWidget {
  const _ScoreMiniMetric({
    required this.value,
    required this.label,
    required this.color,
  });

  final String value;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        Text(
          value,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w800,
            color: color,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: theme.textTheme.labelSmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
        ),
      ],
    );
  }
}
