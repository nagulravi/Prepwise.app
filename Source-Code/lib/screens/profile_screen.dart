import 'package:material_ui/material_ui.dart';

import '../providers/prepwise_controller.dart';
import '../theme/app_theme.dart';
import 'auth_screen.dart';

class _Achievement {
  const _Achievement({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.unlocked,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final bool unlocked;
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({
    super.key,
    required this.controller,
  });

  final PrepwiseController controller;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final theme = Theme.of(context);
        final colors = theme.colorScheme;
        final user = controller.currentUser;
        final masteryPct = (controller.masteryProgress * 100).round();
        final accuracyPct = controller.totalQuestionsAnswered == 0
            ? 0
            : (controller.averageAccuracy * 100).round();

        final achievements = <_Achievement>[
          _Achievement(
            title: 'First Step',
            subtitle: 'Complete 1 lesson',
            icon: Icons.flag_rounded,
            color: AppTheme.primarySeed,
            unlocked: controller.completedCount >= 1,
          ),
          _Achievement(
            title: 'Quiz Starter',
            subtitle: 'Finish 1 practice quiz',
            icon: Icons.quiz_rounded,
            color: AppTheme.accentTeal,
            unlocked: controller.history.isNotEmpty,
          ),
          _Achievement(
            title: 'High Flyer',
            subtitle: 'Reach 80%+ quiz accuracy',
            icon: Icons.trending_up_rounded,
            color: AppTheme.successGreen,
            unlocked: controller.history.isNotEmpty && accuracyPct >= 80,
          ),
          _Achievement(
            title: 'XP Collector',
            subtitle: 'Earn 100+ total XP',
            icon: Icons.stars_rounded,
            color: AppTheme.accentAmber,
            unlocked: controller.totalPoints >= 100,
          ),
          _Achievement(
            title: 'Bookmark Pro',
            subtitle: 'Save 3+ tough lessons',
            icon: Icons.bookmark_rounded,
            color: const Color(0xFF7C3AED),
            unlocked: controller.bookmarkedCount >= 3,
          ),
          _Achievement(
            title: 'Daily Champion',
            subtitle: 'Finish today’s challenge',
            icon: Icons.today_rounded,
            color: const Color(0xFFEA580C),
            unlocked: controller.isDailyChallengeCompletedToday,
          ),
          _Achievement(
            title: 'Dedicated Scholar',
            subtitle: 'Complete 5+ lessons',
            icon: Icons.school_rounded,
            color: const Color(0xFF0284C7),
            unlocked: controller.completedCount >= 5,
          ),
          _Achievement(
            title: 'Preposition Master',
            subtitle: 'Master all lessons or 600 XP',
            icon: Icons.workspace_premium_rounded,
            color: AppTheme.accentRose,
            unlocked: controller.completedCount >= controller.totalLessons || controller.totalPoints >= 600,
          ),
        ];

        final unlockedCount = achievements.where((a) => a.unlocked).length;

        return Scaffold(
          appBar: AppBar(title: const Text('Profile & Achievements')),
          body: SafeArea(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 28),
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 34,
                          backgroundColor: colors.primaryContainer,
                          child: user != null
                              ? Text(
                                  user.initials,
                                  style: theme.textTheme.headlineSmall?.copyWith(
                                    color: colors.primary,
                                    fontWeight: FontWeight.w800,
                                  ),
                                )
                              : Icon(Icons.person_rounded, size: 34, color: colors.primary),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          user?.name ?? 'Guest Learner',
                          style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          user?.email ?? 'Sign in to personalize your local profile',
                          style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                        ),
                        const SizedBox(height: 10),
                        Chip(
                          avatar: const Icon(Icons.military_tech_rounded, size: 16, color: AppTheme.accentAmber),
                          label: Text('${controller.learnerRank} · ${controller.totalPoints} XP'),
                        ),
                        const SizedBox(height: 12),
                        if (user == null)
                          FilledButton.icon(
                            onPressed: () => Navigator.of(context).push(
                              MaterialPageRoute<bool>(
                                builder: (_) => AuthScreen(controller: controller),
                              ),
                            ),
                            icon: const Icon(Icons.login_rounded),
                            label: const Text('Sign In / Register'),
                          )
                        else
                          OutlinedButton.icon(
                            onPressed: () => controller.logoutUser(),
                            icon: const Icon(Icons.logout_rounded),
                            label: const Text('Sign Out'),
                          ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  'Learning Progress',
                  style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 10),
                GridView.count(
                  crossAxisCount: 3,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 1.08,
                  children: [
                    _ProfileStat(label: 'Mastery', value: '$masteryPct%', color: AppTheme.primarySeed),
                    _ProfileStat(
                      label: 'Lessons',
                      value: '${controller.completedCount}/${controller.totalLessons}',
                      color: AppTheme.accentTeal,
                    ),
                    _ProfileStat(
                      label: 'Accuracy',
                      value: controller.history.isEmpty ? '--' : '$accuracyPct%',
                      color: AppTheme.successGreen,
                    ),
                    _ProfileStat(label: 'Streak', value: '${controller.dailyStreak}d', color: AppTheme.accentAmber),
                    _ProfileStat(label: 'Quizzes', value: '${controller.history.length}', color: const Color(0xFF0284C7)),
                    _ProfileStat(label: 'Saved', value: '${controller.bookmarkedCount}', color: const Color(0xFF7C3AED)),
                  ],
                ),
                const SizedBox(height: 22),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Achievements',
                        style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                      ),
                    ),
                    Text(
                      '$unlockedCount/${achievements.length} unlocked',
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: AppTheme.accentAmber,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                ...achievements.map(
                  (a) => Card(
                    margin: const EdgeInsets.only(bottom: 10),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: (a.unlocked ? a.color : colors.surfaceContainerHighest)
                            .withValues(alpha: a.unlocked ? 0.16 : 0.7),
                        child: Icon(
                          a.icon,
                          color: a.unlocked ? a.color : colors.onSurfaceVariant,
                          size: 20,
                        ),
                      ),
                      title: Text(
                        a.title,
                        style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
                      ),
                      subtitle: Text(a.subtitle),
                      trailing: Icon(
                        a.unlocked ? Icons.check_circle_rounded : Icons.lock_outline_rounded,
                        color: a.unlocked ? AppTheme.successGreen : colors.onSurfaceVariant,
                        size: 20,
                      ),
                    ),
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

class _ProfileStat extends StatelessWidget {
  const _ProfileStat({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              value,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w800,
                color: color,
              ),
              maxLines: 1,
            ),
            const SizedBox(height: 3),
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
