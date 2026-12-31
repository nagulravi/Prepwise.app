import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class VocabItem {
  const VocabItem({
    required this.phrase,
    required this.preposition,
    required this.group,
    required this.meaning,
    required this.example,
    required this.color,
  });

  final String phrase;
  final String preposition;
  final String group;
  final String meaning;
  final String example;
  final Color color;
}

class VocabularySection extends StatefulWidget {
  const VocabularySection({super.key});

  static const List<VocabItem> everydayWords = [
    VocabItem(
      phrase: 'good at',
      preposition: 'at',
      group: 'Skills',
      meaning: 'Skilled or talented in doing something',
      example: 'She is really good at solving puzzles.',
      color: AppTheme.primarySeed,
    ),
    VocabItem(
      phrase: 'interested in',
      preposition: 'in',
      group: 'Feelings',
      meaning: 'Curious and wanting to learn more',
      example: 'He is interested in mobile app design.',
      color: AppTheme.accentTeal,
    ),
    VocabItem(
      phrase: 'proud of',
      preposition: 'of',
      group: 'Feelings',
      meaning: 'Feeling happy about an achievement',
      example: 'They are proud of their teamwork.',
      color: AppTheme.accentAmber,
    ),
    VocabItem(
      phrase: 'afraid of',
      preposition: 'of',
      group: 'Feelings',
      meaning: 'Feeling fear or worry about something',
      example: 'Do not be afraid of making mistakes.',
      color: AppTheme.accentRose,
    ),
    VocabItem(
      phrase: 'depend on',
      preposition: 'on',
      group: 'Actions',
      meaning: 'Rely on someone or need something',
      example: 'Our plans depend on the weather.',
      color: Color(0xFF0284C7),
    ),
    VocabItem(
      phrase: 'listen to',
      preposition: 'to',
      group: 'Actions',
      meaning: 'Pay attention to sounds or advice',
      example: 'Always listen to the full instructions.',
      color: Color(0xFF7C3AED),
    ),
    VocabItem(
      phrase: 'wait for',
      preposition: 'for',
      group: 'Actions',
      meaning: 'Stay until someone or something arrives',
      example: 'Please wait for the green signal.',
      color: Color(0xFFEA580C),
    ),
    VocabItem(
      phrase: 'apply for',
      preposition: 'for',
      group: 'Daily Use',
      meaning: 'Formally request a job, pass, or course',
      example: 'She decided to apply for an internship.',
      color: Color(0xFF059669),
    ),
    VocabItem(
      phrase: 'belong to',
      preposition: 'to',
      group: 'Daily Use',
      meaning: 'Be owned by or part of a group',
      example: 'This blue notebook belongs to Ravi.',
      color: AppTheme.primarySeed,
    ),
    VocabItem(
      phrase: 'similar to',
      preposition: 'to',
      group: 'Daily Use',
      meaning: 'Almost the same as something else',
      example: 'This rule is similar to the previous one.',
      color: AppTheme.accentTeal,
    ),
  ];

  @override
  State<VocabularySection> createState() => _VocabularySectionState();
}

class _VocabularySectionState extends State<VocabularySection> {
  bool _expanded = true;
  String _selectedGroup = 'All';

  static const _groups = ['All', 'Skills', 'Feelings', 'Actions', 'Daily Use'];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final items = _selectedGroup == 'All'
        ? VocabularySection.everydayWords
        : VocabularySection.everydayWords.where((w) => w.group == _selectedGroup).toList(growable: false);

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () => setState(() => _expanded = !_expanded),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppTheme.accentTeal.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.translate_rounded, color: AppTheme.accentTeal, size: 20),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Everyday Vocabulary',
                          style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
                        ),
                        Text(
                          '${VocabularySection.everydayWords.length} useful word + preposition pairs',
                          style: theme.textTheme.labelSmall?.copyWith(color: colors.onSurfaceVariant),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    _expanded ? Icons.expand_less_rounded : Icons.expand_more_rounded,
                    color: colors.onSurfaceVariant,
                  ),
                ],
              ),
            ),
            if (_expanded) ...[
              const SizedBox(height: 12),
              SizedBox(
                height: 36,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: _groups
                      .map(
                        (group) => Padding(
                          padding: const EdgeInsets.only(right: 6),
                          child: ChoiceChip(
                            label: Text(group),
                            selected: _selectedGroup == group,
                            visualDensity: VisualDensity.compact,
                            onSelected: (_) => setState(() => _selectedGroup = group),
                          ),
                        ),
                      )
                      .toList(),
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                height: 148,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: items.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 10),
                  itemBuilder: (context, index) {
                    final item = items[index];
                    return SizedBox(
                      width: 196,
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: item.color.withValues(alpha: 0.08),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: item.color.withValues(alpha: 0.25)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Flexible(
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                                    decoration: BoxDecoration(
                                      color: item.color,
                                      borderRadius: BorderRadius.circular(99),
                                    ),
                                    child: Text(
                                      item.phrase,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w800,
                                        fontSize: 12,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ),
                                const Spacer(),
                                Text(
                                  item.group,
                                  style: theme.textTheme.labelSmall?.copyWith(
                                    color: colors.onSurfaceVariant,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              item.meaning,
                              style: theme.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const Spacer(),
                            Text(
                              '"${item.example}"',
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: item.color,
                                fontStyle: FontStyle.italic,
                                fontWeight: FontWeight.w600,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
