import 'package:material_ui/material_ui.dart';

import 'models/preposition_models.dart';
import 'providers/prepwise_controller.dart';
import 'screens/home_screen.dart';
import 'screens/learn_screen.dart';
import 'screens/practice_screen.dart';
import 'screens/progress_screen.dart';
import 'theme/app_theme.dart';

class PrepwiseApp extends StatefulWidget {
  const PrepwiseApp({super.key, this.controller});

  final PrepwiseController? controller;

  @override
  State<PrepwiseApp> createState() => _PrepwiseAppState();
}

class _PrepwiseAppState extends State<PrepwiseApp> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  late final PrepwiseController _controller;
  bool _ownsController = false;
  int _selectedIndex = 0;
  PrepositionCategory? _learnCategory;
  bool _openSavedFilter = false;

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
      if (index == 1) {
        _learnCategory = category;
        _openSavedFilter = savedOnly;
      }
    });
  }

  void _openCategory(PrepositionCategory category) {
    _selectTab(1, category: category);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _controller,
      builder: (context, _) {
        final screens = <Widget>[
          HomeScreen(
            controller: _controller,
            onStartPractice: () => _selectTab(2),
            onBrowseLessons: () => _selectTab(1),
            onOpenProgress: () => _selectTab(3),
            onOpenSaved: () => _selectTab(1, savedOnly: true),
            onOpenCategory: _openCategory,
            onOpenMenu: () => _scaffoldKey.currentState?.openDrawer(),
          ),
          LearnScreen(
            controller: _controller,
            initialCategory: _learnCategory,
            initialBookmarksOnly: _openSavedFilter,
          ),
          PracticeScreen(controller: _controller),
          ProgressScreen(controller: _controller),
        ];

        return MaterialApp(
          title: 'Prepwise',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: _controller.themeMode,
          home: Scaffold(
            key: _scaffoldKey,
            drawer: _PrepwiseDrawer(
              controller: _controller,
              selectedIndex: _selectedIndex,
              onDestinationSelected: (index) {
                _scaffoldKey.currentState?.closeDrawer();
                _selectTab(index);
              },
            ),
            body: IndexedStack(index: _selectedIndex, children: screens),
            bottomNavigationBar: NavigationBar(
              selectedIndex: _selectedIndex,
              onDestinationSelected: (index) => _selectTab(index),
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.home_outlined),
                  selectedIcon: Icon(Icons.home_rounded),
                  label: 'Home',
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
  });

  final PrepwiseController controller;
  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;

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
          child: SwitchListTile(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            secondary: Icon(controller.isDarkMode ? Icons.dark_mode_rounded : Icons.light_mode_rounded),
            title: const Text('Dark Mode'),
            value: controller.isDarkMode,
            onChanged: (_) => controller.toggleTheme(),
          ),
        ),
      ],
    );
  }
}
