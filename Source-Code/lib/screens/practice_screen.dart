import 'package:material_ui/material_ui.dart';

import '../data/preposition_data.dart';
import '../models/preposition_models.dart';
import '../providers/prepwise_controller.dart';
import '../theme/app_theme.dart';
import '../utils/score_system.dart';
import '../widgets/answer_feedback_banner.dart';
import '../widgets/daily_challenge_card.dart';
import 'fill_in_blank_screen.dart';

class PracticeScreen extends StatefulWidget {
  const PracticeScreen({
    super.key,
    required this.controller,
    this.launchCategory,
    this.launchDifficulty,
    this.launchDaily = false,
    this.launchToken = 0,
  });

  final PrepwiseController controller;
  final PrepositionCategory? launchCategory;
  final String? launchDifficulty;
  final bool launchDaily;
  final int launchToken;

  @override
  State<PracticeScreen> createState() => _PracticeScreenState();
}

class _PracticeScreenState extends State<PracticeScreen> {
  PrepositionCategory? _selectedCategory;
  String _activeLabel = 'Mixed Practice';
  bool _quizActive = false;
  bool _quizFinished = false;
  List<PracticeQuestion> _questions = const [];
  int _currentIndex = 0;
  String? _selectedAnswer;
  int _score = 0;
  final List<PracticeQuestion> _missedQuestions = [];

  @override
  void didUpdateWidget(covariant PracticeScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.launchToken != oldWidget.launchToken) {
      if (widget.launchDaily) {
        _startCustomQuiz(
          label: 'Daily Challenge',
          pool: buildDailyChallengeQuestions(),
        );
      } else if (widget.launchCategory != null) {
        _startQuiz(widget.launchCategory);
      } else if (widget.launchDifficulty != null) {
        _startDifficultyQuiz(widget.launchDifficulty!);
      }
    }
  }

  void _startDifficultyQuiz(String difficulty) {
    final matched = PrepositionData.questions
        .where((q) => q.difficulty == difficulty)
        .toList();
    final pool = matched.isNotEmpty ? matched : PrepositionData.questions.toList();
    final levelName = difficulty == 'Easy'
        ? 'Beginner Level'
        : difficulty == 'Medium'
            ? 'Intermediate Level'
            : 'Advanced Level';
    _startCustomQuiz(label: levelName, pool: pool);
  }

  void _startCustomQuiz({required String label, required List<PracticeQuestion> pool, PrepositionCategory? category}) {
    if (pool.isEmpty) return;
    setState(() {
      _selectedCategory = category;
      _activeLabel = label;
      _questions = List<PracticeQuestion>.from(pool);
      _currentIndex = 0;
      _selectedAnswer = null;
      _score = 0;
      _missedQuestions.clear();
      _quizActive = true;
      _quizFinished = false;
    });
  }

  void _startQuiz(PrepositionCategory? category) {
    final pool = PrepositionData.questionsForCategory(category).toList();
    _startCustomQuiz(
      label: category?.label ?? 'Mixed Practice',
      pool: pool,
      category: category,
    );
  }

  void _startQuickFive() {
    final pool = PrepositionData.questions.toList()..shuffle();
    _startCustomQuiz(
      label: 'Quick 5-Q MCQ',
      pool: pool.take(5).toList(),
    );
  }

  void _startChallengeMode() {
    final pool = PrepositionData.questions.where((q) => q.difficulty != 'Easy').toList();
    _startCustomQuiz(
      label: 'Challenge MCQ',
      pool: pool,
    );
  }

  void _retryMissed() {
    if (_missedQuestions.isEmpty) return;
    _startCustomQuiz(
      label: '$_activeLabel (Retry)',
      pool: List<PracticeQuestion>.from(_missedQuestions),
      category: _selectedCategory,
    );
  }

  void _selectOption(String option) {
    if (_selectedAnswer != null) return;
    final question = _questions[_currentIndex];
    final isCorrect = option == question.correctAnswer;
    setState(() {
      _selectedAnswer = option;
      if (isCorrect) {
        _score++;
      } else {
        _missedQuestions.add(question);
      }
    });
  }

  Future<void> _nextQuestion() async {
    if (_currentIndex + 1 < _questions.length) {
      setState(() {
        _currentIndex++;
        _selectedAnswer = null;
      });
      return;
    }
    await widget.controller.recordQuizSession(
      categoryLabel: _activeLabel,
      score: _score,
      total: _questions.length,
    );
    if (!mounted) return;
    setState(() {
      _quizFinished = true;
    });
  }

  void _exitToHub() {
    setState(() {
      _quizActive = false;
      _quizFinished = false;
      _selectedAnswer = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_quizFinished) {
      return _buildSummary(context);
    }
    if (_quizActive && _questions.isNotEmpty) {
      return _buildQuiz(context);
    }
    return _buildHub(context);
  }

  Widget _buildHub(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
        children: [
          Text(
            'Practice Studio',
            style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          Text(
            'Choose a focused drill or test yourself across all topics.',
            style: theme.textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
          ),
          const SizedBox(height: 20),
          Card(
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () => _startQuiz(null),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [colors.primary, const Color(0xFF6366F1)],
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(Icons.shuffle_rounded, color: Colors.white, size: 28),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Mixed Challenge',
                            style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w800),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${PrepositionData.questions.length} questions across place, time, direction & cause',
                            style: TextStyle(color: Colors.white.withValues(alpha: 0.88), fontSize: 13),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.arrow_forward_rounded, color: Colors.white),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Card(
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: _startQuickFive,
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: AppTheme.accentTeal.withValues(alpha: 0.14),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(Icons.bolt_rounded, color: AppTheme.accentTeal, size: 20),
                          ),
                          const SizedBox(height: 10),
                          Text('Quick 5-Q', style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800)),
                          Text('5 shuffled MCQs', style: theme.textTheme.labelSmall?.copyWith(color: colors.onSurfaceVariant)),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Card(
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: _startChallengeMode,
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: AppTheme.accentRose.withValues(alpha: 0.14),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(Icons.local_fire_department_rounded, color: AppTheme.accentRose, size: 20),
                          ),
                          const SizedBox(height: 10),
                          Text('Hard Challenge', style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800)),
                          Text('Medium & Hard Qs', style: theme.textTheme.labelSmall?.copyWith(color: colors.onSurfaceVariant)),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Card(
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => FillInBlankScreen(controller: widget.controller),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppTheme.accentAmber.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(Icons.edit_note_rounded, color: AppTheme.accentAmber, size: 24),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Fill in the Blanks',
                            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                          ),
                          Text(
                            'Type the missing preposition with hints & instant check',
                            style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right_rounded),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 22),
          Text(
            'Practice by Category',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 12),
          ...PrepositionCategory.values.map((category) {
            final count = PrepositionData.questionsForCategory(category).length;
            return Card(
              clipBehavior: Clip.antiAlias,
              margin: const EdgeInsets.only(bottom: 12),
              child: InkWell(
                onTap: () => _startQuiz(category),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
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
                              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                            ),
                            Text(
                              '$count fill-in-the-blank questions',
                              style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                            ),
                          ],
                        ),
                      ),
                      FilledButton.tonal(
                        onPressed: () => _startQuiz(category),
                        child: const Text('Start'),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildQuiz(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final question = _questions[_currentIndex];
    final answered = _selectedAnswer != null;
    final isCorrect = _selectedAnswer == question.correctAnswer;
    final progress = (_currentIndex + 1) / _questions.length;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        children: [
          Row(
            children: [
              IconButton.filledTonal(
                tooltip: 'Back to practice hub',
                onPressed: _exitToHub,
                icon: const Icon(Icons.close_rounded),
              ),
              const SizedBox(width: 12),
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
                '${_currentIndex + 1}/${_questions.length}',
                style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w800),
              ),
            ],
          ),
          const SizedBox(height: 22),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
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
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: colors.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  question.difficulty,
                  style: theme.textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w600),
                ),
              ),
              const Spacer(),
              Text(
                'Score: $_score',
                style: theme.textTheme.labelLarge?.copyWith(
                  color: colors.primary,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(22),
              child: RichText(
                text: TextSpan(
                  style: theme.textTheme.headlineSmall?.copyWith(
                    height: 1.45,
                    fontWeight: FontWeight.w700,
                  ),
                  children: [
                    TextSpan(text: '${question.sentenceBefore} '),
                    TextSpan(
                      text: answered ? ' ${question.correctAnswer} ' : '  ______  ',
                      style: TextStyle(
                        color: answered ? AppTheme.successGreen : colors.primary,
                        backgroundColor: answered
                            ? AppTheme.successGreen.withValues(alpha: 0.14)
                            : colors.primaryContainer.withValues(alpha: 0.7),
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    TextSpan(text: ' ${question.sentenceAfter}'),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          ...question.options.asMap().entries.map((entry) {
            final idx = entry.key;
            final option = entry.value;
            final letter = String.fromCharCode(65 + idx);
            final isSelected = _selectedAnswer == option;
            final isAnswer = option == question.correctAnswer;
            Color? borderColor;
            Color? fillColor;
            IconData? trailingIcon;
            Color? iconColor;
            Color badgeColor = colors.primaryContainer;
            Color badgeTextColor = colors.primary;

            if (answered) {
              if (isAnswer) {
                borderColor = AppTheme.successGreen;
                fillColor = AppTheme.successGreen.withValues(alpha: 0.12);
                trailingIcon = Icons.check_circle_rounded;
                iconColor = AppTheme.successGreen;
                badgeColor = AppTheme.successGreen;
                badgeTextColor = Colors.white;
              } else if (isSelected && !isAnswer) {
                borderColor = AppTheme.accentRose;
                fillColor = AppTheme.accentRose.withValues(alpha: 0.12);
                trailingIcon = Icons.cancel_rounded;
                iconColor = AppTheme.accentRose;
                badgeColor = AppTheme.accentRose;
                badgeTextColor = Colors.white;
              }
            }

            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              child: Material(
                color: fillColor ?? theme.cardTheme.color ?? colors.surface,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(
                    color: borderColor ?? colors.outlineVariant.withValues(alpha: 0.55),
                    width: borderColor != null ? 1.8 : 1.0,
                  ),
                ),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: answered ? null : () => _selectOption(option),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    child: Row(
                      children: [
                        Container(
                          width: 30,
                          height: 30,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: badgeColor,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            letter,
                            style: TextStyle(
                              color: badgeTextColor,
                              fontWeight: FontWeight.w800,
                              fontSize: 13,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            option,
                            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                          ),
                        ),
                        if (trailingIcon != null) Icon(trailingIcon, color: iconColor),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }),
          if (answered) ...[
            const SizedBox(height: 6),
            AnswerFeedbackBanner(
              isCorrect: isCorrect,
              correctAnswer: question.correctAnswer,
              userAnswer: _selectedAnswer,
              explanation: question.explanation,
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: _nextQuestion,
              icon: Icon(_currentIndex + 1 < _questions.length ? Icons.arrow_forward_rounded : Icons.flag_rounded),
              label: Text(_currentIndex + 1 < _questions.length ? 'Next Question' : 'See Results'),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildSummary(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final total = _questions.length;
    final breakdown = ScoreSystem.calculate(score: _score, total: total);
    final pct = breakdown.percentage;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 28),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: (pct >= 75 ? AppTheme.successGreen : colors.primary).withValues(alpha: 0.14),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      pct >= 75 ? Icons.emoji_events_rounded : Icons.auto_awesome_rounded,
                      size: 44,
                      color: pct >= 75 ? AppTheme.successGreen : colors.primary,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    pct >= 80
                        ? 'Outstanding work!'
                        : pct >= 50
                            ? 'Solid progress!'
                            : 'Keep practicing!',
                    style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'You scored $_score out of $total ($pct%)',
                    style: theme.textTheme.titleMedium?.copyWith(color: colors.onSurfaceVariant),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    alignment: WrapAlignment.center,
                    children: [
                      Chip(
                        avatar: const Icon(Icons.stars_rounded, size: 16, color: AppTheme.accentAmber),
                        label: Text('+${breakdown.totalPoints} pts (bonus +${breakdown.accuracyBonus})'),
                      ),
                      Chip(
                        label: Text('Grade ${breakdown.grade} · ${breakdown.label}'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _exitToHub,
                          icon: const Icon(Icons.grid_view_rounded),
                          label: const Text('All Quizzes'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: () => _startQuiz(_selectedCategory),
                          icon: const Icon(Icons.replay_rounded),
                          label: const Text('Retry'),
                        ),
                      ),
                    ],
                  ),
                  if (_missedQuestions.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.tonalIcon(
                        onPressed: _retryMissed,
                        icon: const Icon(Icons.healing_rounded),
                        label: Text('Retry ${_missedQuestions.length} Missed'),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
          if (_missedQuestions.isNotEmpty) ...[
            const SizedBox(height: 22),
            Text(
              'Review Missed Questions',
              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 10),
            ..._missedQuestions.map(
              (q) => Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(q.fullSentence, style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w700)),
                      const SizedBox(height: 6),
                      Text(
                        q.explanation,
                        style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
