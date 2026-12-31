import 'package:material_ui/material_ui.dart';

import 'models/preposition_models.dart';
import 'providers/prepwise_controller.dart';
import 'screens/auth_screen.dart';
import 'screens/bookmarks_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/home_screen.dart';
import 'screens/leaderboard_screen.dart';
import 'screens/learn_screen.dart';
import 'screens/practice_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/progress_screen.dart';
import 'screens/search_screen.dart';
import 'theme/app_theme.dart';
import 'widgets/fade_slide_in.dart';
import 'widgets/responsive_layout.dart';

class PrepwiseApp extends StatefulWidget {
  const PrepwiseApp({super.key, this.controller});

  final PrepwiseController? controller;

  @override
  State<PrepwiseApp> createState() => _PrepwiseAppState();
}

class _PrepwiseAppState extends State<PrepwiseApp> {
  final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  late final PrepwiseController _controller;
  bool _ownsController = false;
  int _selectedIndex = 0;
  PrepositionCategory? _learnCategory;
  bool _openSavedFilter = false;
  PrepositionCategory? _practiceLaunchCategory;
  String? _practiceLaunchDifficulty;
  bool _practiceLaunchDaily = false;
  int _practiceLaunchToken = 0;

  @override
  void initState() {
    super.initState();
    if (widget.controller != null) {
      _controller = widget.controller!;
    } else {
      _controller = PrepwiseController();
      _ownsController = true;
      _controller.load();
    }
  }

  @override
  void dispose() {
    if (_ownsController) {
      _controller.dispose();
    }
    super.dispose();
  }

  void _selectTab(int index, {PrepositionCategory? category, bool savedOnly = false}) {
    setState(() {
      _selectedIndex = index;
      if (index == 2) {
        _learnCategory = category;
        _openSavedFilter = savedOnly;
      }
    });
  }

  void _openCategory(PrepositionCategory category) {
    _selectTab(2, category: category);
  }

  void _practiceCategory(PrepositionCategory category) {
    setState(() {
      _practiceLaunchCategory = category;
      _practiceLaunchDifficulty = null;
      _practiceLaunchDaily = false;
      _practiceLaunchToken++;
      _selectedIndex = 3;
    });
  }

  void _practiceDifficulty(String difficulty) {
    setState(() {
      _practiceLaunchCategory = null;
      _practiceLaunchDifficulty = difficulty;
      _practiceLaunchDaily = false;
      _practiceLaunchToken++;
      _selectedIndex = 3;
    });
  }

  void _startDailyChallenge() {
    setState(() {
      _practiceLaunchCategory = null;
      _practiceLaunchDifficulty = null;
      _practiceLaunchDaily = true;
      _practiceLaunchToken++;
      _selectedIndex = 3;
    });
  }

  void _openAuth({AuthMode mode = AuthMode.login}) {
    _navigatorKey.currentState?.push(
      MaterialPageRoute<bool>(
        builder: (_) => AuthScreen(
          controller: _controller,
          initialMode: mode,
        ),
      ),
    );
  }

  void _openLeaderboard() {
    _navigatorKey.currentState?.push(
      MaterialPageRoute<void>(
        builder: (_) => LeaderboardScreen(controller: _controller),
      ),
    );
  }

  void _openBookmarks() {
    _navigatorKey.currentState?.push(
      MaterialPageRoute<void>(
        builder: (_) => BookmarksScreen(controller: _controller),
      ),
    );
  }

  void _openSearch() {
    _navigatorKey.currentState?.push(
      MaterialPageRoute<void>(
        builder: (_) => SearchScreen(controller: _controller),
      ),
    );
  }

  void _openProfile() {
    _navigatorKey.currentState?.push(
      MaterialPageRoute<void>(
        builder: (_) => ProfileScreen(controller: _controller),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _controller,
      builder: (context, _) {
        final screens = <Widget>[
          HomeScreen(
            controller: _controller,
            onStartPractice: () => _selectTab(3),
            onStartDailyChallenge: _startDailyChallenge,
            onBrowseLessons: () => _selectTab(2),
            onOpenDashboard: () => _selectTab(1),
            onOpenProgress: () => _selectTab(4),
            onOpenSaved: _openBookmarks,
            onOpenCategory: _openCategory,
            onOpenMenu: () => _scaffoldKey.currentState?.openDrawer(),
            onOpenAuth: () => _controller.isLoggedIn ? _openProfile() : _openAuth(mode: AuthMode.login),
            onOpenSearch: _openSearch,
          ),
          DashboardScreen(
            controller: _controller,
            onStudyCategory: _openCategory,
            onPracticeCategory: _practiceCategory,
            onStartDifficulty: _practiceDifficulty,
          ),
          LearnScreen(
            controller: _controller,
            initialCategory: _learnCategory,
            initialBookmarksOnly: _openSavedFilter,
          ),
          PracticeScreen(
            controller: _controller,
            launchCategory: _practiceLaunchCategory,
            launchDifficulty: _practiceLaunchDifficulty,
            launchDaily: _practiceLaunchDaily,
            launchToken: _practiceLaunchToken,
          ),
          ProgressScreen(controller: _controller),
        ];

        return MaterialApp(
          navigatorKey: _navigatorKey,
          title: 'Prepwise',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: _controller.themeMode,
          home: LayoutBuilder(
            builder: (context, constraints) {
              final useRail = constraints.maxWidth >= ResponsiveBreakpoints.rail;
              final extendedRail = constraints.maxWidth >= ResponsiveBreakpoints.desktop;
              final mainBody = ResponsiveContent(
                child: TabTransition(
                  tabIndex: _selectedIndex,
                  child: IndexedStack(index: _selectedIndex, children: screens),
                ),
              );

              return Scaffold(
                key: _scaffoldKey,
                drawer: _PrepwiseDrawer(
                  controller: _controller,
                  selectedIndex: _selectedIndex,
                  onDestinationSelected: (index) {
                    _scaffoldKey.currentState?.closeDrawer();
                    _selectTab(index);
                  },
                  onOpenAuth: (mode) {
                    _scaffoldKey.currentState?.closeDrawer();
                    _openAuth(mode: mode);
                  },
                  onOpenLeaderboard: () {
                    _scaffoldKey.currentState?.closeDrawer();
                    _openLeaderboard();
                  },
                  onOpenBookmarks: () {
                    _scaffoldKey.currentState?.closeDrawer();
                    _openBookmarks();
                  },
                  onOpenSearch: () {
                    _scaffoldKey.currentState?.closeDrawer();
                    _openSearch();
                  },
                  onOpenProfile: () {
                    _scaffoldKey.currentState?.closeDrawer();
                    _openProfile();
                  },
                ),
                body: useRail
                    ? Row(
                        children: [
                          NavigationRail(
                            key: const ValueKey('adaptive_nav_rail'),
                            selectedIndex: _selectedIndex,
                            extended: extendedRail,
                            labelType: extendedRail ? NavigationRailLabelType.none : NavigationRailLabelType.all,
                            onDestinationSelected: (index) => _selectTab(index),
                            leading: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              child: extendedRail
                                  ? Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(Icons.auto_stories_rounded, color: AppTheme.primarySeed),
                                        const SizedBox(width: 8),
                                        const Text(
                                          'Prepwise',
                                          style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
                                        ),
                                      ],
                                    )
                                  : const Icon(Icons.auto_stories_rounded, color: AppTheme.primarySeed),
                            ),
                            destinations: const [
                              NavigationRailDestination(
                                icon: Icon(Icons.home_outlined),
                                selectedIcon: Icon(Icons.home_rounded),
                                label: Text('Home'),
                              ),
                              NavigationRailDestination(
                                icon: Icon(Icons.dashboard_outlined),
                                selectedIcon: Icon(Icons.dashboard_rounded),
                                label: Text('Dashboard'),
                              ),
                              NavigationRailDestination(
                                icon: Icon(Icons.menu_book_outlined),
                                selectedIcon: Icon(Icons.menu_book_rounded),
                                label: Text('Learn'),
                              ),
                              NavigationRailDestination(
                                icon: Icon(Icons.quiz_outlined),
                                selectedIcon: Icon(Icons.quiz_rounded),
                                label: Text('Practice'),
                              ),
                              NavigationRailDestination(
                                icon: Icon(Icons.insights_outlined),
                                selectedIcon: Icon(Icons.insights_rounded),
                                label: Text('Progress'),
                              ),
                            ],
                          ),
                          const VerticalDivider(width: 1),
                          Expanded(child: mainBody),
                        ],
                      )
                    : mainBody,
                bottomNavigationBar: useRail
                    ? null
                    : NavigationBar(
                        selectedIndex: _selectedIndex,
                        onDestinationSelected: (index) => _selectTab(index),
                        destinations: const [
                          NavigationDestination(
                            icon: Icon(Icons.home_outlined),
                            selectedIcon: Icon(Icons.home_rounded),
                            label: 'Home',
                          ),
                          NavigationDestination(
                            icon: Icon(Icons.dashboard_outlined),
                            selectedIcon: Icon(Icons.dashboard_rounded),
                            label: 'Dashboard',
                          ),
                          NavigationDestination(
                            icon: Icon(Icons.menu_book_outlined),
                            selectedIcon: Icon(Icons.menu_book_rounded),
                            label: 'Learn',
                          ),
                          NavigationDestination(
                            icon: Icon(Icons.quiz_outlined),
                            selectedIcon: Icon(Icons.quiz_rounded),
                            label: 'Practice',
                          ),
                          NavigationDestination(
                            icon: Icon(Icons.insights_outlined),
                            selectedIcon: Icon(Icons.insights_rounded),
                            label: 'Progress',
                          ),
                        ],
                      ),
              );
            },
          ),
        );
      },
    );
  }
}

class _PrepwiseDrawer extends StatelessWidget {
  const _PrepwiseDrawer({
    required this.controller,
    required this.selectedIndex,
    required this.onDestinationSelected,
    required this.onOpenAuth,
    required this.onOpenLeaderboard,
    required this.onOpenBookmarks,
    required this.onOpenSearch,
    required this.onOpenProfile,
  });

  final PrepwiseController controller;
  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;
  final ValueChanged<AuthMode> onOpenAuth;
  final VoidCallback onOpenLeaderboard;
  final VoidCallback onOpenBookmarks;
  final VoidCallback onOpenSearch;
  final VoidCallback onOpenProfile;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return NavigationDrawer(
      selectedIndex: selectedIndex,
      onDestinationSelected: onDestinationSelected,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 14),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [colors.primary, const Color(0xFF0D9488)],
                  ),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(Icons.auto_stories_rounded, color: Colors.white, size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Prepwise',
                      style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
                    ),
                    Text(
                      '${controller.completedCount}/${controller.totalLessons} lessons mastered',
                      style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const Padding(
          padding: EdgeInsets.fromLTRB(28, 4, 28, 8),
          child: Divider(),
        ),
        const NavigationDrawerDestination(
          icon: Icon(Icons.home_outlined),
          selectedIcon: Icon(Icons.home_rounded),
          label: Text('Home'),
        ),
        const NavigationDrawerDestination(
          icon: Icon(Icons.dashboard_outlined),
          selectedIcon: Icon(Icons.dashboard_rounded),
          label: Text('Dashboard'),
        ),
        const NavigationDrawerDestination(
          icon: Icon(Icons.menu_book_outlined),
          selectedIcon: Icon(Icons.menu_book_rounded),
          label: Text('Learn Guide'),
        ),
        const NavigationDrawerDestination(
          icon: Icon(Icons.quiz_outlined),
          selectedIcon: Icon(Icons.quiz_rounded),
          label: Text('Practice Studio'),
        ),
        const NavigationDrawerDestination(
          icon: Icon(Icons.insights_outlined),
          selectedIcon: Icon(Icons.insights_rounded),
          label: Text('Progress Tracker'),
        ),
        const Padding(
          padding: EdgeInsets.fromLTRB(28, 10, 28, 4),
          child: Divider(),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: ListTile(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            leading: const Icon(Icons.person_outline_rounded),
            title: const Text('Profile & Badges'),
            onTap: onOpenProfile,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: ListTile(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            leading: const Icon(Icons.search_rounded),
            title: const Text('Search'),
            onTap: onOpenSearch,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: ListTile(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            leading: const Icon(Icons.bookmark_outline_rounded),
            title: Text('Saved Lessons (${controller.bookmarkedCount})'),
            onTap: onOpenBookmarks,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: ListTile(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            leading: const Icon(Icons.emoji_events_outlined),
            title: const Text('Leaderboard'),
            onTap: onOpenLeaderboard,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: SwitchListTile(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            secondary: Icon(controller.isDarkMode ? Icons.dark_mode_rounded : Icons.light_mode_rounded),
            title: const Text('Dark Mode'),
            value: controller.isDarkMode,
            onChanged: (_) => controller.toggleTheme(),
          ),
        ),
        const Padding(
          padding: EdgeInsets.fromLTRB(28, 6, 28, 6),
          child: Divider(),
        ),
        if (controller.isLoggedIn) ...[
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: ListTile(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              leading: CircleAvatar(
                child: Text(
                  controller.currentUser!.initials,
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
              ),
              title: Text(
                controller.currentUser!.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              subtitle: Text(
                controller.currentUser!.email,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              onTap: onOpenProfile,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: ListTile(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              leading: const Icon(Icons.logout_rounded),
              title: const Text('Sign Out'),
              onTap: () async {
                Navigator.of(context).pop();
                await controller.logoutUser();
              },
            ),
          ),
        ] else ...[
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: ListTile(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              leading: const Icon(Icons.login_rounded),
              title: const Text('Sign In'),
              onTap: () => onOpenAuth(AuthMode.login),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: ListTile(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              leading: const Icon(Icons.person_add_alt_1_rounded),
              title: const Text('Create Account'),
              onTap: () => onOpenAuth(AuthMode.register),
            ),
          ),
        ],
      ],
    );
  }
}
