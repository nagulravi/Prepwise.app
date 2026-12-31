import 'package:material_ui/material_ui.dart';

import '../data/preposition_data.dart';
import '../models/preposition_models.dart';
import '../providers/prepwise_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/lesson_detail_sheet.dart';
import '../widgets/lesson_tile.dart';
import '../widgets/vocabulary_section.dart';

enum _SearchScope { all, lessons, vocabulary, examples }

class SearchScreen extends StatefulWidget {
  const SearchScreen({
    super.key,
    required this.controller,
  });

  final PrepwiseController controller;

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _queryController = TextEditingController();
  _SearchScope _scope = _SearchScope.all;
  String _query = '';

  static const _quickTags = ['in', 'on', 'behind', 'before', 'toward', 'good at', 'tunnel'];

  @override
  void dispose() {
    _queryController.dispose();
    super.dispose();
  }

  void _applyQuery(String value) {
    _queryController.text = value;
    _queryController.selection = TextSelection.collapsed(offset: value.length);
    setState(() => _query = value);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final q = _query.trim().toLowerCase();

    final lessonMatches = (_scope == _SearchScope.all || _scope == _SearchScope.lessons)
        ? PrepositionData.lessons.where((l) {
            if (q.isEmpty) return true;
            return l.word.toLowerCase().contains(q) ||
                l.summary.toLowerCase().contains(q) ||
                l.rule.toLowerCase().contains(q) ||
                l.category.label.toLowerCase().contains(q);
          }).toList(growable: false)
        : const <PrepositionLesson>[];

    final vocabMatches = (_scope == _SearchScope.all || _scope == _SearchScope.vocabulary)
        ? VocabularySection.everydayWords.where((v) {
            if (q.isEmpty) return true;
            return v.phrase.toLowerCase().contains(q) ||
                v.meaning.toLowerCase().contains(q) ||
                v.group.toLowerCase().contains(q) ||
                v.example.toLowerCase().contains(q);
          }).toList(growable: false)
        : const <VocabItem>[];

    final exampleMatches = (_scope == _SearchScope.all || _scope == _SearchScope.examples)
        ? PrepositionData.lessons.expand((lesson) {
            return lesson.examples
                .where((ex) {
                  if (q.isEmpty) return false;
                  return ex.sentence.toLowerCase().contains(q) ||
                      ex.note.toLowerCase().contains(q) ||
                      ex.highlight.toLowerCase().contains(q);
                })
                .map((ex) => (lesson: lesson, example: ex));
          }).toList(growable: false)
        : const <({PrepositionLesson lesson, PrepositionExample example})>[];

    final totalMatches = lessonMatches.length + vocabMatches.length + exampleMatches.length;

    return Scaffold(
      appBar: AppBar(title: const Text('Search Prepwise')),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextField(
                    key: const ValueKey('global_search_input'),
                    controller: _queryController,
                    autofocus: true,
                    onChanged: (value) => setState(() => _query = value),
                    decoration: InputDecoration(
                      hintText: 'Search prepositions, vocabulary, or examples...',
                      prefixIcon: const Icon(Icons.search_rounded),
                      suffixIcon: _query.isEmpty
                          ? null
                          : IconButton(
                              tooltip: 'Clear search',
                              onPressed: () => _applyQuery(''),
                              icon: const Icon(Icons.close_rounded),
                            ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 38,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        _scopeChip('All', _SearchScope.all),
                        _scopeChip('Lessons', _SearchScope.lessons),
                        _scopeChip('Vocabulary', _SearchScope.vocabulary),
                        _scopeChip('Examples', _SearchScope.examples),
                      ],
                    ),
                  ),
                  if (q.isEmpty) ...[
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: _quickTags
                          .map(
                            (tag) => ActionChip(
                              label: Text(tag),
                              visualDensity: VisualDensity.compact,
                              onPressed: () => _applyQuery(tag),
                            ),
                          )
                          .toList(),
                    ),
                  ] else ...[
                    const SizedBox(height: 8),
                    Text(
                      '$totalMatches ${totalMatches == 1 ? 'result' : 'results'} found',
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: colors.onSurfaceVariant,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            Expanded(
              child: totalMatches == 0
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.search_off_rounded, size: 48, color: colors.onSurfaceVariant),
                            const SizedBox(height: 10),
                            Text(
                              'No matches found',
                              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Try another word like "in", "good at", or "tunnel".',
                              textAlign: TextAlign.center,
                              style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                            ),
                          ],
                        ),
                      ),
                    )
                  : ListView(
                      padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                      children: [
                        if (lessonMatches.isNotEmpty) ...[
                          _SectionHeader(
                            title: 'Preposition Lessons',
                            count: lessonMatches.length,
                            color: AppTheme.primarySeed,
                          ),
                          ...lessonMatches.map(
                            (lesson) => LessonTile(
                              lesson: lesson,
                              isCompleted: widget.controller.isLessonCompleted(lesson.id),
                              isBookmarked: widget.controller.isLessonBookmarked(lesson.id),
                              onTap: () => showLessonDetailSheet(
                                context: context,
                                lesson: lesson,
                                controller: widget.controller,
                              ),
                              onBookmarkTap: () => widget.controller.toggleBookmark(lesson.id),
                            ),
                          ),
                        ],
                        if (vocabMatches.isNotEmpty) ...[
                          const SizedBox(height: 8),
                          _SectionHeader(
                            title: 'Vocabulary',
                            count: vocabMatches.length,
                            color: AppTheme.accentTeal,
                          ),
                          ...vocabMatches.map(
                            (v) => Card(
                              margin: const EdgeInsets.only(bottom: 10),
                              child: ListTile(
                                leading: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: v.color.withValues(alpha: 0.14),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Text(
                                    v.preposition,
                                    style: TextStyle(color: v.color, fontWeight: FontWeight.w800),
                                  ),
                                ),
                                title: Text(
                                  v.phrase,
                                  style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
                                ),
                                subtitle: Text('${v.meaning}\n"${v.example}"'),
                                isThreeLine: true,
                              ),
                            ),
                          ),
                        ],
                        if (exampleMatches.isNotEmpty) ...[
                          const SizedBox(height: 8),
                          _SectionHeader(
                            title: 'Examples',
                            count: exampleMatches.length,
                            color: AppTheme.accentAmber,
                          ),
                          ...exampleMatches.map(
                            (item) => Card(
                              margin: const EdgeInsets.only(bottom: 10),
                              child: ListTile(
                                onTap: () => showLessonDetailSheet(
                                  context: context,
                                  lesson: item.lesson,
                                  controller: widget.controller,
                                ),
                                leading: Icon(Icons.format_quote_rounded, color: item.lesson.category.color),
                                title: Text(
                                  item.example.sentence,
                                  style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w700),
                                ),
                                subtitle: Text('${item.lesson.word} · ${item.example.note}'),
                                trailing: const Icon(Icons.chevron_right_rounded),
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _scopeChip(String label, _SearchScope value) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: _scope == value,
        visualDensity: VisualDensity.compact,
        onSelected: (_) => setState(() => _scope = value),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    required this.count,
    required this.color,
  });

  final String title;
  final int count;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, top: 4),
      child: Row(
        children: [
          Text(title, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(99),
            ),
            child: Text(
              '$count',
              style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.w800),
            ),
          ),
        ],
      ),
    );
  }
}
