import 'package:material_ui/material_ui.dart';

import '../providers/prepwise_controller.dart';
import '../theme/app_theme.dart';
import '../utils/score_system.dart';

class LeaderboardEntry {
  const LeaderboardEntry({
    required this.name,
    required this.points,
    required this.accuracyPct,
    required this.quizzes,
    this.isCurrentUser = false,
  });

  final String name;
  final int points;
  final int accuracyPct;
  final int quizzes;
  final bool isCurrentUser;
}

class LeaderboardScreen extends StatelessWidget {
  const LeaderboardScreen({
    super.key,
    required this.controller,
  });

  final PrepwiseController controller;

  static const List<LeaderboardEntry> _demoPeers = [
    LeaderboardEntry(name: 'Ananya Nair', points: 420, accuracyPct: 92, quizzes: 6),
    LeaderboardEntry(name: 'Karthik Raj', points: 310, accuracyPct: 86, quizzes: 5),
    LeaderboardEntry(name: 'Meera Iyer', points: 235, accuracyPct: 82, quizzes: 4),
    LeaderboardEntry(name: 'Rohan Das', points: 165, accuracyPct: 78, quizzes: 3),
    LeaderboardEntry(name: 'Divya Menon', points: 95, accuracyPct: 75, quizzes: 2),
  ];

  List<LeaderboardEntry> _buildRankings() {
    final you = LeaderboardEntry(
      name: controller.currentUser?.firstName ?? 'You',
      points: controller.totalPoints,
      accuracyPct: controller.totalQuestionsAnswered == 0 ? 0 : (controller.averageAccuracy * 100).round(),
      quizzes: controller.history.length,
      isCurrentUser: true,
    );
    final list = <LeaderboardEntry>[..._demoPeers, you]
      ..sort((a, b) => b.points.compareTo(a.points));
    return list;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final rankings = _buildRankings();
    final myRank = rankings.indexWhere((e) => e.isCurrentUser) + 1;

    return Scaffold(
      appBar: AppBar(title: const Text('Leaderboard')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 28),
          children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [colors.primary, AppTheme.accentTeal],
                ),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(Icons.emoji_events_rounded, color: Colors.white, size: 28),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Your Rank: #$myRank',
                          style: const TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.w800),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${controller.totalPoints} XP · ${controller.learnerRank}',
                          style: TextStyle(color: Colors.white.withValues(alpha: 0.9), fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            Text(
              'Top Learners',
              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 10),
            ...rankings.asMap().entries.map((entry) {
              final rank = entry.key + 1;
              final item = entry.value;
              final badgeColor = rank == 1
                  ? const Color(0xFFD97706)
                  : rank == 2
                      ? const Color(0xFF64748B)
                      : rank == 3
                          ? const Color(0xFFB45309)
                          : colors.primary;
              return Card(
                margin: const EdgeInsets.only(bottom: 10),
                color: item.isCurrentUser ? colors.primaryContainer.withValues(alpha: 0.55) : null,
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: badgeColor.withValues(alpha: 0.16),
                    child: Text(
                      '#$rank',
                      style: TextStyle(
                        color: badgeColor,
                        fontWeight: FontWeight.w800,
                        fontSize: 13,
                      ),
                    ),
                  ),
                  title: Row(
                    children: [
                      Flexible(
                        child: Text(
                          item.isCurrentUser ? '${item.name} (You)' : item.name,
                          style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  subtitle: Text(
                    '${item.quizzes} quizzes · ${item.accuracyPct}% acc · ${ScoreSystem.learnerRank(item.points)}',
                    style: theme.textTheme.labelSmall?.copyWith(color: colors.onSurfaceVariant),
                  ),
                  trailing: Text(
                    '${item.points} XP',
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: item.isCurrentUser ? colors.primary : AppTheme.accentAmber,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              );
            }),
            const SizedBox(height: 10),
            Text(
              'Offline demo leaderboard — peer scores are local sample benchmarks to motivate your progress.',
              textAlign: TextAlign.center,
              style: theme.textTheme.labelSmall?.copyWith(color: colors.onSurfaceVariant),
            ),
          ],
        ),
      ),
    );
  }
}
