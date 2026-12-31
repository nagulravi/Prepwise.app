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
  late final PrepwiseController _controller;
  bool _ownsController = false;
  int _selectedIndex = 0;
  PrepositionCategory? _learnCategory;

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

  void _openCategory(PrepositionCategory category) {
    setState(() {
      _learnCategory = category;
      _selectedIndex = 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _controller,
      builder: (context, _) {
        final screens = <Widget>[
          HomeScreen(
            controller: _controller,
            onStartPractice: () => setState(() => _selectedIndex = 2),
            onOpenCategory: _openCategory,
          ),
          LearnScreen(
            controller: _controller,
            initialCategory: _learnCategory,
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
            body: IndexedStack(index: _selectedIndex, children: screens),
            bottomNavigationBar: NavigationBar(
              selectedIndex: _selectedIndex,
              onDestinationSelected: (index) => setState(() => _selectedIndex = index),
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
