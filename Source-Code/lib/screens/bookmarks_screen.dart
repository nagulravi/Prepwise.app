import 'package:material_ui/material_ui.dart';

import '../data/preposition_data.dart';
import '../models/preposition_models.dart';
import '../providers/prepwise_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/lesson_detail_sheet.dart';
import '../widgets/lesson_tile.dart';

class BookmarksScreen extends StatefulWidget {
  const BookmarksScreen({
    super.key,
    required this.controller,
  });

  final PrepwiseController controller;

  @override
  State<BookmarksScreen> createState() => _BookmarksScreenState();
}

class _BookmarksScreenState extends State<BookmarksScreen> {
  PrepositionCategory? _selectedCategory;

  Future<void> _confirmClearAll(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Clear all bookmarks?'),
        content: const Text('This removes all saved lessons from your bookmark list.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            style: FilledButton.styleFrom(backgroundColor: AppTheme.accentRose),
            child: const Text('Clear All'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await widget.controller.clearBookmarks();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return ListenableBuilder(
      listenable: widget.controller,
      builder: (context, _) {
        final allSaved = PrepositionData.lessons
            .where((l) => widget.controller.isLessonBookmarked(l.id))
            .toList(growable: false);
        final filtered = _selectedCategory == null
            ? allSaved
            : allSaved.where((l) => l.category == _selectedCategory).toList(growable: false);

        return Scaffold(
          appBar: AppBar(
            title: Text('Saved Lessons (${allSaved.length})'),
            actions: [
              if (allSaved.isNotEmpty)
                IconButton(
                  tooltip: 'Clear all bookmarks',
                  onPressed: () => _confirmClearAll(context),
                  icon: const Icon(Icons.delete_sweep_outlined),
                ),
            ],
          ),
          body: SafeArea(
            child: Column(
              children: [
                if (allSaved.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 8),
                    child: SizedBox(
                      height: 40,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: ChoiceChip(
                              label: const Text('All'),
                              selected: _selectedCategory == null,
                              onSelected: (_) => setState(() => _selectedCategory = null),
                            ),
                          ),
                          ...PrepositionCategory.values.map(
                            (category) => Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child: ChoiceChip(
                                label: Text(category.label),
                                selected: _selectedCategory == category,
                                onSelected: (_) => setState(() => _selectedCategory = category),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                Expanded(
                  child: filtered.isEmpty
                      ? Center(
                          child: Padding(
                            padding: const EdgeInsets.all(24),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.bookmark_border_rounded, size: 52, color: colors.onSurfaceVariant),
                                const SizedBox(height: 12),
                                Text(
                                  allSaved.isEmpty ? 'No saved lessons yet' : 'No saved lessons here',
                                  style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  'Tap the bookmark icon on any difficult preposition lesson to save it for quick revision.',
                                  textAlign: TextAlign.center,
                                  style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                                ),
                              ],
                            ),
                          ),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                          itemCount: filtered.length,
                          itemBuilder: (context, index) {
                            final lesson = filtered[index];
                            return LessonTile(
                              lesson: lesson,
                              isCompleted: widget.controller.isLessonCompleted(lesson.id),
                              isBookmarked: true,
                              onTap: () => showLessonDetailSheet(
                                context: context,
                                lesson: lesson,
                                controller: widget.controller,
                              ),
                              onBookmarkTap: () async {
                                await widget.controller.toggleBookmark(lesson.id);
                                if (!context.mounted) return;
                                ScaffoldMessenger.of(context)
                                  ..hideCurrentSnackBar()
                                  ..showSnackBar(
                                    SnackBar(content: Text('Removed "${lesson.word}" from Saved Lessons')),
                                  );
                              },
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
