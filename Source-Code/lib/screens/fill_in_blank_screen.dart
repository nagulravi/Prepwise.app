import 'package:material_ui/material_ui.dart';

import '../data/preposition_data.dart';
import '../models/preposition_models.dart';
import '../providers/prepwise_controller.dart';
import '../theme/app_theme.dart';

class FillInBlankScreen extends StatefulWidget {
  const FillInBlankScreen({
    super.key,
    required this.controller,
    this.questions,
  });

  final PrepwiseController controller;
  final List<PracticeQuestion>? questions;

  @override
  State<FillInBlankScreen> createState() => _FillInBlankScreenState();
}

class _FillInBlankScreenState extends State<FillInBlankScreen> {
  final TextEditingController _inputController = TextEditingController();
  late List<PracticeQuestion> _questions;
  int _index = 0;
  int _score = 0;
  bool _checked = false;
  bool _isCorrect = false;
  bool _showHint = false;
  bool _finished = false;

  @override
  void initState() {
    super.initState();
    _questions = widget.questions ?? PrepositionData.questions.take(8).toList(growable: false);
  }

  @override
  void dispose() {
    _inputController.dispose();
    super.dispose();
  }

  void _checkAnswer() {
    if (_checked) return;
    final question = _questions[_index];
    final typed = _inputController.text.trim().toLowerCase().replaceAll(RegExp(r'\s+'), ' ');
    final expected = question.correctAnswer.trim().toLowerCase();
    final correct = typed == expected;
    setState(() {
      _checked = true;
      _isCorrect = correct;
      if (correct) _score++;
    });
  }

  void _revealAnswer() {
    if (_checked) return;
    final question = _questions[_index];
    _inputController.text = question.correctAnswer;
    setState(() {
      _checked = true;
      _isCorrect = false;
    });
  }

  Future<void> _next() async {
    if (_index + 1 < _questions.length) {
      _inputController.clear();
      setState(() {
        _index++;
        _checked = false;
        _isCorrect = false;
        _showHint = false;
      });
      return;
    }
    await widget.controller.recordQuizSession(
      categoryLabel: 'Fill in the Blanks',
      score: _score,
      total: _questions.length,
    );
    if (!mounted) return;
    setState(() => _finished = true);
  }

  void _restart() {
    _inputController.clear();
    setState(() {
      _index = 0;
      _score = 0;
      _checked = false;
      _isCorrect = false;
      _showHint = false;
      _finished = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    if (_finished) {
      final total = _questions.length;
      final pct = total == 0 ? 0 : ((_score / total) * 100).round();
      return Scaffold(
        appBar: AppBar(title: const Text('Fill in the Blanks')),
        body: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        pct >= 75 ? Icons.emoji_events_rounded : Icons.edit_note_rounded,
                        size: 48,
                        color: pct >= 75 ? AppTheme.successGreen : colors.primary,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Activity Complete!',
                        style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'You typed $_score out of $total correctly ($pct%)',
                        style: theme.textTheme.titleMedium?.copyWith(color: colors.onSurfaceVariant),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () => Navigator.of(context).pop(),
                              child: const Text('Done'),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: FilledButton.icon(
                              onPressed: _restart,
                              icon: const Icon(Icons.replay_rounded),
                              label: const Text('Retry'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    }

    final question = _questions[_index];
    final progress = (_index + 1) / _questions.length;
    final firstLetter = question.correctAnswer.substring(0, 1).toUpperCase();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Fill in the Blanks'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Text(
                'Score: $_score',
                style: theme.textTheme.labelLarge?.copyWith(
                  color: colors.primary,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 28),
          children: [
            Row(
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(99),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 8,
                      backgroundColor: colors.primaryContainer.withValues(alpha: 0.5),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  '${_index + 1}/${_questions.length}',
                  style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w800),
                ),
              ],
            ),
            const SizedBox(height: 18),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: question.category.color.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            question.category.label,
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: question.category.color,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        const Spacer(),
                        TextButton.icon(
                          onPressed: _checked ? null : () => setState(() => _showHint = true),
                          icon: const Icon(Icons.lightbulb_outline_rounded, size: 16),
                          label: const Text('Hint'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    RichText(
                      text: TextSpan(
                        style: theme.textTheme.headlineSmall?.copyWith(
                          height: 1.45,
                          fontWeight: FontWeight.w700,
                        ),
                        children: [
                          TextSpan(text: '${question.sentenceBefore} '),
                          TextSpan(
                            text: _checked ? ' ${question.correctAnswer} ' : '  ______  ',
                            style: TextStyle(
                              color: _checked ? AppTheme.successGreen : colors.primary,
                              backgroundColor: _checked
                                  ? AppTheme.successGreen.withValues(alpha: 0.14)
                                  : colors.primaryContainer.withValues(alpha: 0.7),
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          TextSpan(text: ' ${question.sentenceAfter}'),
                        ],
                      ),
                    ),
                    if (_showHint && !_checked) ...[
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(
                          color: AppTheme.accentAmber.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          'Hint: Starts with "$firstLetter" (${question.correctAnswer.length} chars)',
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: AppTheme.accentAmber,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),
            TextField(
              key: const ValueKey('fill_blank_input'),
              controller: _inputController,
              enabled: !_checked,
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => _checkAnswer(),
              decoration: const InputDecoration(
                labelText: 'Type the missing preposition',
                hintText: 'e.g. on, in, at, beside, out of',
                prefixIcon: Icon(Icons.edit_rounded),
              ),
            ),
            const SizedBox(height: 16),
            if (!_checked)
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _revealAnswer,
                      child: const Text('Show Answer'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton.icon(
                      key: const ValueKey('fill_blank_check'),
                      onPressed: _checkAnswer,
                      icon: const Icon(Icons.check_rounded),
                      label: const Text('Check'),
                    ),
                  ),
                ],
              )
            else ...[
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: (_isCorrect ? AppTheme.successGreen : AppTheme.accentRose).withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _isCorrect ? 'Correct! Great job!' : 'Answer: "${question.correctAnswer}"',
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: _isCorrect ? AppTheme.successGreen : AppTheme.accentRose,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(question.explanation, style: theme.textTheme.bodyMedium),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              FilledButton.icon(
                onPressed: _next,
                icon: Icon(_index + 1 < _questions.length ? Icons.arrow_forward_rounded : Icons.flag_rounded),
                label: Text(_index + 1 < _questions.length ? 'Next Blank' : 'See Summary'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
