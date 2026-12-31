import 'package:material_ui/material_ui.dart';

import '../data/preposition_data.dart';
import '../models/preposition_models.dart';
import '../providers/prepwise_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/learning_levels_section.dart';

enum _CategoryFilter { all, inProgress, notStarted, mastered }

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({
    super.key,
    required this.controller,
    required this.onStudyCategory,
    required this.onPracticeCategory,
    this.onStartDifficulty,
  });

  final PrepwiseController controller;
  final ValueChanged<PrepositionCategory> onStudyCategory;
  final ValueChanged<PrepositionCategory> onPracticeCategory;
  final ValueChanged<String>? onStartDifficulty;

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  _CategoryFilter _filter = _CategoryFilter.all;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final controller = widget.controller;
    final overallPct = (controller.masteryProgress * 100).round();

    final categories = PrepositionCategory.values.where((category) {
      final total = PrepositionData.lessonsForCategory(category).length;
      final done = controller.completedInCategory(category);
      switch (_filter) {
        case _CategoryFilter.all:
          return true;
        case _CategoryFilter.inProgress:
          return done > 0 && done < total;
        case _CategoryFilter.notStarted:
          return done == 0;
        case _CategoryFilter.mastered:
          return total > 0 && done >= total;
      }
    }).toList(growable: false);

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
        children: [
          Text(
            'Learning Dashboard',
            style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          Text(
            'Browse preposition categories, preview words, and track mastery.',
            style: theme.textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
          ),
          const SizedBox(height: 18),

          // Summary overview banner
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: _DashboardStat(
                          value: '${PrepositionCategory.values.length}',
                          label: 'Categories',
                          color: AppTheme.primarySeed,
                        ),
                      ),
                      Expanded(
                        child: _DashboardStat(
                          value: '${PrepositionData.lessons.length}',
                          label: 'Lessons',
                          color: AppTheme.accentTeal,
                        ),
                      ),
                      Expanded(
                        child: _DashboardStat(
                          value: '${PrepositionData.questions.length}',
                          label: 'Quiz Qs',
                          color: AppTheme.accentAmber,
                        ),
                      ),
                      Expanded(
                        child: _DashboardStat(
                          value: '$overallPct%',
                          label: 'Mastered',
                          color: AppTheme.accentRose,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(99),
                    child: LinearProgressIndicator(
                      value: controller.masteryProgress,
                      minHeight: 8,
                      backgroundColor: colors.primaryContainer.withValues(alpha: 0.55),
                      valueColor: AlwaysStoppedAnimation<Color>(colors.primary),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          LearningLevelsSection(
            controller: controller,
            onStartDifficulty: (difficulty) {
              if (widget.onStartDifficulty != null) {
                widget.onStartDifficulty!(difficulty);
              } else {
                widget.onPracticeCategory(PrepositionCategory.place);
              }
            },
          ),
          const SizedBox(height: 12),

          // Status filters
          SizedBox(
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _buildFilterChip('All', _CategoryFilter.all),
                _buildFilterChip('In Progress', _CategoryFilter.inProgress),
                _buildFilterChip('Not Started', _CategoryFilter.notStarted),
                _buildFilterChip('Mastered', _CategoryFilter.mastered),
              ],
            ),
          ),
          const SizedBox(height: 14),

          if (categories.isEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Icon(Icons.dashboard_outlined, size: 42, color: colors.onSurfaceVariant),
                    const SizedBox(height: 8),
                    Text(
                      'No categories in this filter',
                      style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Try switching back to All to see every preposition category.',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
            )
          else
            ...categories.map((category) {
              final lessons = PrepositionData.lessonsForCategory(category);
              final quizCount = PrepositionData.questionsForCategory(category).length;
              final done = controller.completedInCategory(category);
              final total = lessons.length;
              final progress = total == 0 ? 0.0 : done / total;
              final statusLabel = done == 0
                  ? 'Not started'
                  : done >= total
                      ? 'Mastered'
                      : 'In progress';
              final statusColor = done == 0
                  ? colors.onSurfaceVariant
                  : done >= total
                      ? AppTheme.successGreen
                      : category.color;

              return Card(
                margin: const EdgeInsets.only(bottom: 14),
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: category.color.withValues(alpha: 0.14),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Icon(category.icon, color: category.color, size: 24),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  category.label,
                                  style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                                ),
                                Text(
                                  category.subtitle,
                                  style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                            decoration: BoxDecoration(
                              color: statusColor.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(99),
                            ),
                            child: Text(
                              statusLabel,
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: statusColor,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: lessons
                            .take(6)
                            .map(
                              (lesson) => Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: colors.surfaceContainerHighest.withValues(alpha: 0.6),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  lesson.word,
                                  style: theme.textTheme.labelSmall?.copyWith(fontWeight: FontWeight.w700),
                                ),
                              ),
                            )
                            .toList(),
                      ),
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          Text(
                            '$done of $total lessons learned',
                            style: theme.textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w700),
                          ),
                          const Spacer(),
                          Text(
                            '$quizCount quiz questions',
                            style: theme.textTheme.labelSmall?.copyWith(color: colors.onSurfaceVariant),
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
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: () => widget.onStudyCategory(category),
                              icon: const Icon(Icons.menu_book_rounded, size: 18),
                              label: const Text('Study'),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: FilledButton.icon(
                              onPressed: () => widget.onPracticeCategory(category),
                              style: FilledButton.styleFrom(backgroundColor: category.color),
                              icon: const Icon(Icons.quiz_rounded, size: 18),
                              label: const Text('Practice'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            }),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, _CategoryFilter value) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: _filter == value,
        onSelected: (_) => setState(() => _filter = value),
      ),
    );
  }
}

class _DashboardStat extends StatelessWidget {
  const _DashboardStat({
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
          style: theme.textTheme.titleLarge?.copyWith(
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
