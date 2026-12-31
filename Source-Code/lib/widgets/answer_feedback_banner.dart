import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class AnswerFeedbackBanner extends StatelessWidget {
  const AnswerFeedbackBanner({
    super.key,
    required this.isCorrect,
    required this.correctAnswer,
    required this.explanation,
    this.userAnswer,
  });

  final bool isCorrect;
  final String correctAnswer;
  final String explanation;
  final String? userAnswer;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final accent = isCorrect ? AppTheme.successGreen : AppTheme.accentRose;
    final trimmedUser = userAnswer?.trim();
    final showUserDiff = !isCorrect && trimmedUser != null && trimmedUser.isNotEmpty && trimmedUser != correctAnswer;

    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0.94, end: 1.0),
      duration: const Duration(milliseconds: 180),
      curve: Curves.easeOutCubic,
      builder: (context, scale, child) => Transform.scale(scale: scale, child: child),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: accent.withValues(alpha: 0.11),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: accent.withValues(alpha: 0.4), width: 1.2),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  isCorrect ? Icons.check_circle_rounded : Icons.cancel_rounded,
                  color: accent,
                  size: 22,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    isCorrect ? 'Correct answer!' : 'Incorrect — review the rule',
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: accent,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: accent,
                    borderRadius: BorderRadius.circular(99),
                  ),
                  child: Text(
                    isCorrect ? 'CORRECT' : 'INCORRECT',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ],
            ),
            if (showUserDiff) ...[
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: [
                  _AnswerPill(label: 'You: $trimmedUser', color: AppTheme.accentRose),
                  _AnswerPill(label: 'Right: $correctAnswer', color: AppTheme.successGreen),
                ],
              ),
            ],
            const SizedBox(height: 8),
            Text(explanation, style: theme.textTheme.bodyMedium),
          ],
        ),
      ),
    );
  }
}

class _AnswerPill extends StatelessWidget {
  const _AnswerPill({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: TextStyle(color: color, fontWeight: FontWeight.w700, fontSize: 12),
      ),
    );
  }
}
