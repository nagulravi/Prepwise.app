import 'package:material_ui/material_ui.dart';

import '../data/preposition_data.dart';
import '../models/preposition_models.dart';
import '../providers/prepwise_controller.dart';
import '../widgets/basic_prepositions_section.dart';
import '../widgets/lesson_detail_sheet.dart';
import '../widgets/lesson_tile.dart';
import '../widgets/preposition_visual_diagram.dart';
import '../widgets/vocabulary_section.dart';

class LearnScreen extends StatefulWidget {
  const LearnScreen({
    super.key,
    required this.controller,
    this.initialCategory,
    this.initialBookmarksOnly = false,
  });

  final PrepwiseController controller;
  final PrepositionCategory? initialCategory;
  final bool initialBookmarksOnly;

  @override
  State<LearnScreen> createState() => _LearnScreenState();
}

class _LearnScreenState extends State<LearnScreen> {
  final TextEditingController _searchController = TextEditingController();
  PrepositionCategory? _selectedCategory;
  bool _bookmarksOnly = false;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _selectedCategory = widget.initialCategory;
    _bookmarksOnly = widget.initialBookmarksOnly;
  }

  @override
  void didUpdateWidget(covariant LearnScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialCategory != oldWidget.initialCategory) {
      _selectedCategory = widget.initialCategory;
    }
    if (widget.initialBookmarksOnly != oldWidget.initialBookmarksOnly) {
      _bookmarksOnly = widget.initialBookmarksOnly;
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final normalized = _query.trim().toLowerCase();

    final showBasics = _selectedCategory == null && !_bookmarksOnly && normalized.isEmpty;

    final filtered = PrepositionData.lessons.where((lesson) {
      if (_selectedCategory != null && lesson.category != _selectedCategory) {
        return false;
      }
      if (_bookmarksOnly && !widget.controller.isLessonBookmarked(lesson.id)) {
        return false;
      }
      if (normalized.isEmpty) return true;
      return lesson.word.toLowerCase().contains(normalized) ||
          lesson.summary.toLowerCase().contains(normalized) ||
          lesson.category.label.toLowerCase().contains(normalized) ||
          lesson.rule.toLowerCase().contains(normalized);
    }).toList(growable: false);

    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Learn Guide',
                            style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
                          ),
                          Text(
                            '${filtered.length} ${filtered.length == 1 ? 'lesson' : 'lessons'} ready offline',
                            style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                          ),
                        ],
                      ),
                    ),
                    FilterChip(
                      selected: _bookmarksOnly,
                      onSelected: (value) => setState(() => _bookmarksOnly = value),
                      avatar: Icon(
                        _bookmarksOnly ? Icons.bookmark_rounded : Icons.bookmark_outline_rounded,
                        size: 18,
                      ),
                      label: const Text('Saved'),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: _searchController,
                  onChanged: (value) => setState(() => _query = value),
                  decoration: InputDecoration(
                    hintText: 'Search preposition, rule, or topic...',
                    prefixIcon: const Icon(Icons.search_rounded),
                    suffixIcon: _query.isEmpty
                        ? null
                        : IconButton(
                            onPressed: () {
                              _searchController.clear();
                              setState(() => _query = '');
                            },
                            icon: const Icon(Icons.close_rounded),
                          ),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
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
              ],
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
                          Icon(Icons.menu_book_rounded, size: 48, color: colors.onSurfaceVariant),
                          const SizedBox(height: 10),
                          Text(
                            _bookmarksOnly
                                ? 'No bookmarked lessons yet'
                                : 'No matching prepositions found',
                            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            _bookmarksOnly
                                ? 'Tap the bookmark icon on any lesson to save it here.'
                                : 'Try clearing your search or selecting another category.',
                            textAlign: TextAlign.center,
                            style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                          ),
                        ],
                      ),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                    itemCount: filtered.length + (showBasics ? 3 : 0),
                    itemBuilder: (context, index) {
                      if (showBasics && index == 0) {
                        return BasicPrepositionsSection(
                          onSelectLessonId: (lessonId) {
                            final lesson = PrepositionData.lessons.firstWhere(
                              (item) => item.id == lessonId,
                              orElse: () => PrepositionData.lessons.first,
                            );
                            showLessonDetailSheet(
                              context: context,
                              lesson: lesson,
                              controller: widget.controller,
                            );
                          },
                        );
                      }
                      if (showBasics && index == 1) {
                        return VisualExamplesSection(
                          onSelectLessonId: (lessonId) {
                            final lesson = PrepositionData.lessons.firstWhere(
                              (item) => item.id == lessonId,
                              orElse: () => PrepositionData.lessons.first,
                            );
                            showLessonDetailSheet(
                              context: context,
                              lesson: lesson,
                              controller: widget.controller,
                            );
                          },
                        );
                      }
                      if (showBasics && index == 2) {
                        return const VocabularySection();
                      }
                      final lesson = filtered[showBasics ? index - 3 : index];
                      return LessonTile(
                        lesson: lesson,
                        isCompleted: widget.controller.isLessonCompleted(lesson.id),
                        isBookmarked: widget.controller.isLessonBookmarked(lesson.id),
                        onTap: () => showLessonDetailSheet(
                          context: context,
                          lesson: lesson,
                          controller: widget.controller,
                        ),
                        onBookmarkTap: () async {
                          final wasSaved = widget.controller.isLessonBookmarked(lesson.id);
                          await widget.controller.toggleBookmark(lesson.id);
                          if (!context.mounted) return;
                          ScaffoldMessenger.of(context)
                            ..hideCurrentSnackBar()
                            ..showSnackBar(
                              SnackBar(
                                content: Text(
                                  wasSaved
                                      ? 'Removed "${lesson.word}" from Saved Lessons'
                                      : 'Saved "${lesson.word}" to bookmarks',
                                ),
                              ),
                            );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
