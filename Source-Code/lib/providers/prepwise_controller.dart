import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/preposition_data.dart';
import '../models/preposition_models.dart';

class PrepwiseController extends ChangeNotifier {
  static const _completedKey = 'prepwise_completed_lessons';
  static const _bookmarkedKey = 'prepwise_bookmarked_lessons';
  static const _historyKey = 'prepwise_quiz_history';
  static const _darkModeKey = 'prepwise_dark_mode';

  final Set<String> _completedLessonIds = <String>{};
  final Set<String> _bookmarkedLessonIds = <String>{};
  final List<QuizSessionRecord> _history = <QuizSessionRecord>[];
  ThemeMode _themeMode = ThemeMode.light;
  bool _loaded = false;

  Set<String> get completedLessonIds => Set.unmodifiable(_completedLessonIds);
  Set<String> get bookmarkedLessonIds => Set.unmodifiable(_bookmarkedLessonIds);
  List<QuizSessionRecord> get history => List.unmodifiable(_history);
  ThemeMode get themeMode => _themeMode;
  bool get isDarkMode => _themeMode == ThemeMode.dark;
  bool get isLoaded => _loaded;

  int get totalLessons => PrepositionData.lessons.length;
  int get completedCount => _completedLessonIds.length;
  int get bookmarkedCount => _bookmarkedLessonIds.length;
  double get masteryProgress => totalLessons == 0 ? 0 : completedCount / totalLessons;

  int get totalQuestionsAnswered => _history.fold(0, (sum, item) => sum + item.total);
  int get totalCorrectAnswers => _history.fold(0, (sum, item) => sum + item.score);
  double get averageAccuracy =>
      totalQuestionsAnswered == 0 ? 0 : totalCorrectAnswers / totalQuestionsAnswered;

  int get dailyStreak {
    if (_history.isEmpty) return 0;
    final uniqueDays = _history
        .map((r) => DateTime(r.completedAt.year, r.completedAt.month, r.completedAt.day))
        .toSet()
        .toList()
      ..sort((a, b) => b.compareTo(a));
    final today = DateTime.now();
    var cursor = DateTime(today.year, today.month, today.day);
    if (!uniqueDays.contains(cursor)) {
      cursor = cursor.subtract(const Duration(days: 1));
    }
    var streak = 0;
    while (uniqueDays.contains(cursor)) {
      streak++;
      cursor = cursor.subtract(const Duration(days: 1));
    }
    return streak;
  }

  PrepositionLesson get lessonOfTheDay {
    final index = DateTime.now().day % PrepositionData.lessons.length;
    return PrepositionData.lessons[index];
  }

  bool isLessonCompleted(String lessonId) => _completedLessonIds.contains(lessonId);
  bool isLessonBookmarked(String lessonId) => _bookmarkedLessonIds.contains(lessonId);

  double progressForCategory(PrepositionCategory category) {
    final items = PrepositionData.lessonsForCategory(category);
    if (items.isEmpty) return 0;
    final done = items.where((l) => _completedLessonIds.contains(l.id)).length;
    return done / items.length;
  }

  int completedInCategory(PrepositionCategory category) {
    return PrepositionData.lessonsForCategory(category)
        .where((l) => _completedLessonIds.contains(l.id))
        .length;
  }

  Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      _completedLessonIds
        ..clear()
        ..addAll(prefs.getStringList(_completedKey) ?? const <String>[]);
      _bookmarkedLessonIds
        ..clear()
        ..addAll(prefs.getStringList(_bookmarkedKey) ?? const <String>[]);
      final rawHistory = prefs.getStringList(_historyKey) ?? const <String>[];
      _history
        ..clear()
        ..addAll(
          rawHistory
              .map((entry) => QuizSessionRecord.fromJson(jsonDecode(entry) as Map<String, dynamic>))
              .toList(),
        );
      final dark = prefs.getBool(_darkModeKey);
      if (dark != null) {
        _themeMode = dark ? ThemeMode.dark : ThemeMode.light;
      }
    } catch (_) {
      // Gracefully keep in-memory defaults when storage is unavailable (e.g., tests).
    }
    _loaded = true;
    notifyListeners();
  }

  Future<void> toggleTheme() async {
    _themeMode = _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_darkModeKey, _themeMode == ThemeMode.dark);
    } catch (_) {}
  }

  Future<void> toggleCompleted(String lessonId) async {
    if (!_completedLessonIds.add(lessonId)) {
      _completedLessonIds.remove(lessonId);
    }
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList(_completedKey, _completedLessonIds.toList());
    } catch (_) {}
  }

  Future<void> toggleBookmark(String lessonId) async {
    if (!_bookmarkedLessonIds.add(lessonId)) {
      _bookmarkedLessonIds.remove(lessonId);
    }
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList(_bookmarkedKey, _bookmarkedLessonIds.toList());
    } catch (_) {}
  }

  Future<void> recordQuizSession({
    required String categoryLabel,
    required int score,
    required int total,
  }) async {
    final record = QuizSessionRecord(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      categoryLabel: categoryLabel,
      score: score,
      total: total,
      completedAt: DateTime.now(),
    );
    _history.insert(0, record);
    if (_history.length > 30) {
      _history.removeRange(30, _history.length);
    }
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList(
        _historyKey,
        _history.map((item) => jsonEncode(item.toJson())).toList(),
      );
    } catch (_) {}
  }

  Future<void> resetProgress() async {
    _completedLessonIds.clear();
    _bookmarkedLessonIds.clear();
    _history.clear();
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_completedKey);
      await prefs.remove(_bookmarkedKey);
      await prefs.remove(_historyKey);
    } catch (_) {}
  }
}
