import 'package:material_ui/material_ui.dart';

import '../models/preposition_models.dart';
import '../providers/prepwise_controller.dart';
import '../theme/app_theme.dart';
import 'preposition_visual_diagram.dart';

Future<void> showLessonDetailSheet({
  required BuildContext context,
  required PrepositionLesson lesson,
  required PrepwiseController controller,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    useSafeArea: true,
    builder: (sheetContext) {
      return ListenableBuilder(
        listenable: controller,
        builder: (context, _) {
          final theme = Theme.of(context);
          final colors = theme.colorScheme;
          final isCompleted = controller.isLessonCompleted(lesson.id);
          final isBookmarked = controller.isLessonBookmarked(lesson.id);

          return DraggableScrollableSheet(
            expand: false,
            initialChildSize: 0.78,
            minChildSize: 0.5,
            maxChildSize: 0.94,
            builder: (context, scrollController) {
              return ListView(
                controller: scrollController,
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                        decoration: BoxDecoration(
                          color: lesson.category.color.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Text(
                          lesson.word,
                          style: theme.textTheme.headlineSmall?.copyWith(
                            color: lesson.category.color,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Preposition of ${lesson.category.label}',
                              style: theme.textTheme.labelLarge?.copyWith(
                                color: lesson.category.color,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              lesson.summary,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton.filledTonal(
                        tooltip: isBookmarked ? 'Remove bookmark' : 'Bookmark lesson',
                        onPressed: () => controller.toggleBookmark(lesson.id),
                        icon: Icon(
                          isBookmarked ? Icons.bookmark_rounded : Icons.bookmark_outline_rounded,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  PrepositionVisualDiagram(
                    word: lesson.word,
                    color: lesson.category.color,
                    height: 108,
                  ),
                  const SizedBox(height: 18),
                  Text('Core Rule', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 6),
                  Text(lesson.rule, style: theme.textTheme.bodyLarge),
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: colors.primaryContainer.withValues(alpha: 0.45),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.tips_and_updates_rounded, color: colors.primary, size: 20),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            lesson.tip,
                            style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text('Examples', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 10),
                  ...lesson.examples.map(
                    (ex) => Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: colors.surfaceContainerHighest.withValues(alpha: 0.45),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            ex.sentence,
                            style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Focus: "${ex.highlight}" · ${ex.note}',
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: lesson.category.color,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text('Avoid This Mistake', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: AppTheme.accentRose.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Row(
                                children: [
                                  Icon(Icons.close_rounded, color: AppTheme.accentRose, size: 16),
                                  SizedBox(width: 4),
                                  Text('Incorrect', style: TextStyle(color: AppTheme.accentRose, fontWeight: FontWeight.w700, fontSize: 12)),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Text(lesson.commonMistake, style: theme.textTheme.bodyMedium),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: AppTheme.successGreen.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Row(
                                children: [
                                  Icon(Icons.check_rounded, color: AppTheme.successGreen, size: 16),
                                  SizedBox(width: 4),
                                  Text('Correct', style: TextStyle(color: AppTheme.successGreen, fontWeight: FontWeight.w700, fontSize: 12)),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Text(lesson.correctUsage, style: theme.textTheme.bodyMedium),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 22),
                  FilledButton.icon(
                    onPressed: () => controller.toggleCompleted(lesson.id),
                    style: isCompleted
                        ? FilledButton.styleFrom(
                            backgroundColor: AppTheme.successGreen,
                            foregroundColor: Colors.white,
                          )
                        : null,
                    icon: Icon(isCompleted ? Icons.check_circle_rounded : Icons.task_alt_rounded),
                    label: Text(isCompleted ? 'Marked as Learned' : 'Mark Lesson as Learned'),
                  ),
                ],
              );
            },
          );
        },
      );
    },
  );
}
