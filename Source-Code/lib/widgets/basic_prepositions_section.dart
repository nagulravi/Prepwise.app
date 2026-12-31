import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class BasicPrepositionCardData {
  const BasicPrepositionCardData({
    required this.word,
    required this.lessonId,
    required this.simpleMeaning,
    required this.quickExample,
    required this.color,
  });

  final String word;
  final String lessonId;
  final String simpleMeaning;
  final String quickExample;
  final Color color;
}

class BasicPrepositionsSection extends StatefulWidget {
  const BasicPrepositionsSection({
    super.key,
    required this.onSelectLessonId,
  });

  final ValueChanged<String> onSelectLessonId;

  static const List<BasicPrepositionCardData> starterItems = [
    BasicPrepositionCardData(
      word: 'in',
      lessonId: 'place_in',
      simpleMeaning: 'Inside something or in a month/year',
      quickExample: 'in the box · in July',
      color: AppTheme.primarySeed,
    ),
    BasicPrepositionCardData(
      word: 'on',
      lessonId: 'place_on',
      simpleMeaning: 'On top of a surface or on a day/date',
      quickExample: 'on the desk · on Monday',
      color: AppTheme.accentTeal,
    ),
    BasicPrepositionCardData(
      word: 'at',
      lessonId: 'place_at',
      simpleMeaning: 'Exact spot or exact clock time',
      quickExample: 'at the door · at 8 AM',
      color: AppTheme.accentAmber,
    ),
    BasicPrepositionCardData(
      word: 'to',
      lessonId: 'dir_to',
      simpleMeaning: 'Moving toward a place or person',
      quickExample: 'go to school',
      color: Color(0xFF0284C7),
    ),
    BasicPrepositionCardData(
      word: 'from',
      lessonId: 'dir_from',
      simpleMeaning: 'Where something starts or comes from',
      quickExample: 'a gift from home',
      color: Color(0xFF7C3AED),
    ),
    BasicPrepositionCardData(
      word: 'of',
      lessonId: 'cause_of',
      simpleMeaning: 'Shows belonging or a part of a whole',
      quickExample: 'a cup of tea',
      color: AppTheme.accentRose,
    ),
    BasicPrepositionCardData(
      word: 'with',
      lessonId: 'cause_with',
      simpleMeaning: 'Together, or using a tool',
      quickExample: 'write with a pen',
      color: Color(0xFF059669),
    ),
    BasicPrepositionCardData(
      word: 'for',
      lessonId: 'time_for',
      simpleMeaning: 'How long something lasts',
      quickExample: 'study for an hour',
      color: Color(0xFFEA580C),
    ),
  ];

  @override
  State<BasicPrepositionsSection> createState() => _BasicPrepositionsSectionState();
}

class _BasicPrepositionsSectionState extends State<BasicPrepositionsSection> {
  bool _expanded = true;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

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
                      color: colors.primaryContainer,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(Icons.bolt_rounded, color: colors.primary, size: 20),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Basic Prepositions Made Simple',
                          style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
                        ),
                        Text(
                          'Start here: plain-English meanings & quick cheat sheet',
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
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: colors.primaryContainer.withValues(alpha: 0.35),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'What is a preposition?',
                      style: theme.textTheme.labelLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: colors.primary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'A short connector word (like in, on, or at) that tells you where, when, or how something relates to another word.',
                      style: theme.textTheme.bodySmall,
                    ),
                    const SizedBox(height: 10),
                    const Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: [
                        _CheatRulePill(label: 'AT', desc: 'Exact point / clock time', color: AppTheme.accentAmber),
                        _CheatRulePill(label: 'ON', desc: 'Surface / single day', color: AppTheme.accentTeal),
                        _CheatRulePill(label: 'IN', desc: 'Inside / month or year', color: AppTheme.primarySeed),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 126,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: BasicPrepositionsSection.starterItems.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 10),
                  itemBuilder: (context, index) {
                    final item = BasicPrepositionsSection.starterItems[index];
                    return SizedBox(
                      width: 158,
                      child: Material(
                        color: item.color.withValues(alpha: 0.08),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                          side: BorderSide(color: item.color.withValues(alpha: 0.25)),
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: InkWell(
                          onTap: () => widget.onSelectLessonId(item.lessonId),
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                                  decoration: BoxDecoration(
                                    color: item.color,
                                    borderRadius: BorderRadius.circular(99),
                                  ),
                                  child: Text(
                                    item.word,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w800,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  item.simpleMeaning,
                                  style: theme.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const Spacer(),
                                Text(
                                  item.quickExample,
                                  style: theme.textTheme.labelSmall?.copyWith(
                                    color: item.color,
                                    fontWeight: FontWeight.w700,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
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

class _CheatRulePill extends StatelessWidget {
  const _CheatRulePill({
    required this.label,
    required this.desc,
    required this.color,
  });

  final String label;
  final String desc;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(
        color: theme.cardTheme.color ?? theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: TextStyle(color: color, fontWeight: FontWeight.w900, fontSize: 12),
          ),
          const SizedBox(width: 6),
          Text(desc, style: theme.textTheme.labelSmall),
        ],
      ),
    );
  }
}
