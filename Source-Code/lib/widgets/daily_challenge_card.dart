import 'package:material_ui/material_ui.dart';

import '../data/preposition_data.dart';
import '../models/preposition_models.dart';
import '../providers/prepwise_controller.dart';
import '../theme/app_theme.dart';

List<PracticeQuestion> buildDailyChallengeQuestions([DateTime? date]) {
  final target = date ?? DateTime.now();
  final daySeed = target.year * 372 + target.month * 31 + target.day;
  final total = PrepositionData.questions.length;
  final picked = <PracticeQuestion>[];
  final used = <int>{};
  var cursor = daySeed % total;
  while (picked.length < 5 && picked.length < total) {
    if (used.add(cursor)) {
      picked.add(PrepositionData.questions[cursor]);
    }
    cursor = (cursor + 3) % total;
  }
  return picked;
}

class DailyChallengeCard extends StatelessWidget {
  const DailyChallengeCard({
    super.key,
    required this.controller,
    required this.onStartChallenge,
  });

  final PrepwiseController controller;
  final VoidCallback onStartChallenge;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final done = controller.isDailyChallengeCompletedToday;
    final accent = done ? AppTheme.successGreen : AppTheme.accentAmber;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onStartChallenge,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            border: Border(left: BorderSide(color: accent, width: 5)),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(11),
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  done ? Icons.verified_rounded : Icons.today_rounded,
                  color: accent,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          'Daily Challenge',
                          style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                          decoration: BoxDecoration(
                            color: accent.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(99),
                          ),
                          child: Text(
                            done ? 'DONE' : '5 Qs',
                            style: TextStyle(
                              color: accent,
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      done
                          ? 'Completed today! Replay to sharpen your streak.'
                          : 'Complete today’s 5-question mix to earn bonus XP.',
                      style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              FilledButton.tonal(
                onPressed: onStartChallenge,
                child: Text(done ? 'Replay' : 'Play'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
