import 'package:material_ui/material_ui.dart';

import '../data/preposition_data.dart';
import '../models/preposition_models.dart';
import '../providers/prepwise_controller.dart';
import '../widgets/category_card.dart';
import '../widgets/daily_challenge_card.dart';
import '../widgets/lesson_detail_sheet.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.controller,
    required this.onStartPractice,
    required this.onStartDailyChallenge,
    required this.onBrowseLessons,
    required this.onOpenDashboard,
    required this.onOpenProgress,
    required this.onOpenSaved,
    required this.onOpenCategory,
    required this.onOpenMenu,
    required this.onOpenAuth,
    this.onOpenSearch,
  });

  final PrepwiseController controller;
  final VoidCallback onStartPractice;
  final VoidCallback onStartDailyChallenge;
  final VoidCallback onBrowseLessons;
  final VoidCallback onOpenDashboard;
  final VoidCallback onOpenProgress;
  final VoidCallback onOpenSaved;
  final ValueChanged<PrepositionCategory> onOpenCategory;
  final VoidCallback onOpenMenu;
  final VoidCallback onOpenAuth;
  final VoidCallback? onOpenSearch;

  String _greetingText() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    return 'Good evening';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final daily = controller.lessonOfTheDay;
    final accuracyPct = (controller.averageAccuracy * 100).round();
    final masteryPct = (controller.masteryProgress * 100).round();

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
        children: [
          // Top bar with navigation menu button, app name, and theme toggle
          Row(
            children: [
              IconButton.filledTonal(
                tooltip: 'Open navigation menu',
                onPressed: onOpenMenu,
                icon: const Icon(Icons.menu_rounded),
              ),
              const SizedBox(width: 12),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [colors.primary, const Color(0xFF0D9488)],
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.auto_stories_rounded, color: Colors.white, size: 18),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Prepwise',
                      style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
                    ),
                    Text(
                      'Prepositions Learning Studio',
                      style: theme.textTheme.labelSmall?.copyWith(color: colors.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
              if (onOpenSearch != null) ...[
                IconButton.filledTonal(
                  tooltip: 'Search lessons & examples',
                  onPressed: onOpenSearch,
                  icon: const Icon(Icons.search_rounded),
                ),
                const SizedBox(width: 8),
              ],
              IconButton.filledTonal(
                tooltip: controller.isDarkMode ? 'Switch to light theme' : 'Switch to dark theme',
                onPressed: controller.toggleTheme,
                icon: Icon(controller.isDarkMode ? Icons.light_mode_rounded : Icons.dark_mode_rounded),
              ),
              const SizedBox(width: 8),
              IconButton.filledTonal(
                tooltip: controller.isLoggedIn ? 'Account (${controller.currentUser!.firstName})' : 'Sign in or register',
                onPressed: onOpenAuth,
                icon: controller.isLoggedIn
                    ? Text(
                        controller.currentUser!.initials,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                          color: colors.primary,
                        ),
                      )
                    : const Icon(Icons.person_outline_rounded),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Welcome message block
          Text(
            controller.isLoggedIn
                ? '${_greetingText()}, ${controller.currentUser!.firstName}!'
                : '${_greetingText()}, welcome to Prepwise!',
            style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          Text(
            'Build confidence with crisp rules, real examples, and quick quizzes.',
            style: theme.textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
          ),
          const SizedBox(height: 18),

          // Hero welcome banner with subtle decorative accents and mastery meter
          ClipRRect(
            borderRadius: BorderRadius.circular(26),
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [colors.primary, const Color(0xFF0D9488)],
                ),
              ),
              child: Stack(
                children: [
                  Positioned(
                    right: -28,
                    top: -28,
                    child: Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withValues(alpha: 0.12),
                      ),
                    ),
                  ),
                  Positioned(
                    right: 24,
                    bottom: -40,
                    child: Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withValues(alpha: 0.08),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(22),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(99),
                          ),
                          child: const Text(
                            'WELCOME • OFFLINE READY',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              fontSize: 11,
                              letterSpacing: 0.7,
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'Small words.\nBig clarity in every sentence.',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            height: 1.25,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(99),
                                child: LinearProgressIndicator(
                                  value: controller.masteryProgress,
                                  minHeight: 7,
                                  backgroundColor: Colors.white.withValues(alpha: 0.24),
                                  valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Text(
                              '$masteryPct% mastered',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 18),
                        Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: [
                            FilledButton.icon(
                              onPressed: onStartPractice,
                              style: FilledButton.styleFrom(
                                backgroundColor: Colors.white,
                                foregroundColor: colors.primary,
                              ),
                              icon: const Icon(Icons.play_arrow_rounded),
                              label: const Text('Start Quick Quiz'),
                            ),
                            OutlinedButton.icon(
                              onPressed: onBrowseLessons,
                              style: OutlinedButton.styleFrom(
                                foregroundColor: Colors.white,
                                side: BorderSide(color: Colors.white.withValues(alpha: 0.65)),
                              ),
                              icon: const Icon(Icons.menu_book_rounded),
                              label: const Text('Browse Lessons'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),

          // Quick Navigation Menu grid
          Text(
            'Quick Menu',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _QuickNavTile(
                  icon: Icons.menu_book_rounded,
                  label: 'Learn',
                  color: const Color(0xFF4F46E5),
                  onTap: onBrowseLessons,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _QuickNavTile(
                  icon: Icons.quiz_rounded,
                  label: 'Practice',
                  color: const Color(0xFF0D9488),
                  onTap: onStartPractice,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _QuickNavTile(
                  icon: Icons.bookmark_rounded,
                  label: 'Saved',
                  color: const Color(0xFFD97706),
                  onTap: onOpenSaved,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _QuickNavTile(
                  icon: Icons.insights_rounded,
                  label: 'Progress',
                  color: const Color(0xFFE11D48),
                  onTap: onOpenProgress,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),

          // Compact progress stats
          Row(
            children: [
              Expanded(
                child: _StatMiniCard(
                  icon: Icons.school_rounded,
                  color: const Color(0xFF4F46E5),
                  label: 'Learned',
                  value: '${controller.completedCount}/${controller.totalLessons}',
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _StatMiniCard(
                  icon: Icons.local_fire_department_rounded,
                  color: const Color(0xFFD97706),
                  label: 'Streak',
                  value: '${controller.dailyStreak}d',
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _StatMiniCard(
                  icon: Icons.track_changes_rounded,
                  color: const Color(0xFF0D9488),
                  label: 'Accuracy',
                  value: controller.totalQuestionsAnswered == 0 ? '--' : '$accuracyPct%',
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          DailyChallengeCard(
            controller: controller,
            onStartChallenge: onStartDailyChallenge,
          ),
          const SizedBox(height: 20),

          Row(
            children: [
              Expanded(
                child: Text(
                  'Explore Categories',
                  style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                ),
              ),
              TextButton.icon(
                onPressed: onOpenDashboard,
                icon: const Icon(Icons.dashboard_outlined, size: 16),
                label: const Text('Dashboard'),
              ),
            ],
          ),
          const SizedBox(height: 12),
          LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth >= 760 ? 4 : 2;
              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: PrepositionCategory.values.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: columns,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: columns == 4 ? 0.98 : 1.08,
                ),
                itemBuilder: (context, index) {
                  final category = PrepositionCategory.values[index];
                  final total = PrepositionData.lessonsForCategory(category).length;
                  final completed = controller.completedInCategory(category);
                  return CategoryCard(
                    category: category,
                    completed: completed,
                    total: total,
                    onTap: () => onOpenCategory(category),
                  );
                },
              );
            },
          ),
          const SizedBox(height: 22),

          Text(
            'Preposition of the Day',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          Card(
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () => showLessonDetailSheet(
                context: context,
                lesson: daily,
                controller: controller,
              ),
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      decoration: BoxDecoration(
                        color: daily.category.color.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Text(
                        daily.word,
                        style: theme.textTheme.titleLarge?.copyWith(
                          color: daily.category.color,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            daily.category.label,
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: daily.category.color,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            daily.summary,
                            style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Tap to read rule & examples',
                            style: theme.textTheme.bodySmall?.copyWith(color: colors.primary),
                          ),
                        ],
                      ),
                    ),
                    Icon(Icons.chevron_right_rounded, color: colors.onSurfaceVariant),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickNavTile extends StatelessWidget {
  const _QuickNavTile({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 20),
              ),
              const SizedBox(height: 6),
              Text(
                label,
                style: theme.textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w700),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatMiniCard extends StatelessWidget {
  const _StatMiniCard({
    required this.icon,
    required this.color,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final Color color;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        child: Column(
          children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(height: 6),
            Text(
              value,
              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
            ),
            Text(
              label,
              style: theme.textTheme.labelSmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
            ),
          ],
        ),
      ),
    );
  }
}
