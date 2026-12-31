import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/preposition_data.dart';
import '../models/auth_models.dart';
import '../models/preposition_models.dart';
import '../utils/score_system.dart';

class PrepwiseController extends ChangeNotifier {
  static const _completedKey = 'prepwise_completed_lessons';
  static const _bookmarkedKey = 'prepwise_bookmarked_lessons';
  static const _historyKey = 'prepwise_quiz_history';
  static const _darkModeKey = 'prepwise_dark_mode';
  static const _usersKey = 'prepwise_registered_users';
  static const _activeUserKey = 'prepwise_active_user_email';
  static const _dailyChallengeKey = 'prepwise_daily_challenge_date';

  final Set<String> _completedLessonIds = <String>{};
  final Set<String> _bookmarkedLessonIds = <String>{};
  final List<QuizSessionRecord> _history = <QuizSessionRecord>[];
  final List<PrepwiseUser> _users = <PrepwiseUser>[];
  String? _activeUserEmail;
  String? _lastDailyChallengeDate;
  ThemeMode _themeMode = ThemeMode.light;
  bool _loaded = false;

  Set<String> get completedLessonIds => Set.unmodifiable(_completedLessonIds);
  Set<String> get bookmarkedLessonIds => Set.unmodifiable(_bookmarkedLessonIds);
  List<QuizSessionRecord> get history => List.unmodifiable(_history);
  PrepwiseUser? get currentUser {
    if (_activeUserEmail == null) return null;
    for (final user in _users) {
      if (user.email == _activeUserEmail) return user;
    }
    return null;
  }

  bool get isLoggedIn => currentUser != null;
  ThemeMode get themeMode => _themeMode;
  bool get isDarkMode => _themeMode == ThemeMode.dark;
  bool get isLoaded => _loaded;

  int get totalLessons => PrepositionData.lessons.length;
  String get _todayIso {
    final now = DateTime.now();
    return '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
  }

  bool get isDailyChallengeCompletedToday => _lastDailyChallengeDate == _todayIso;
  int get completedCount => _completedLessonIds.length;
  int get bookmarkedCount => _bookmarkedLessonIds.length;
  double get masteryProgress => totalLessons == 0 ? 0 : completedCount / totalLessons;

  int get totalQuestionsAnswered => _history.fold(0, (sum, item) => sum + item.total);
  int get totalCorrectAnswers => _history.fold(0, (sum, item) => sum + item.score);
  double get averageAccuracy =>
      totalQuestionsAnswered == 0 ? 0 : totalCorrectAnswers / totalQuestionsAnswered;
  int get totalPoints => ScoreSystem.totalPointsFromHistory(_history);
  String get learnerRank => ScoreSystem.learnerRank(totalPoints);
  int get overallGradePct => (averageAccuracy * 100).round();
  String get overallGrade =>
      totalQuestionsAnswered == 0 ? '--' : ScoreSystem.gradeForPercentage(overallGradePct);
  int get bestSessionScore => _history.isEmpty
      ? 0
      : _history
          .map((r) => ScoreSystem.calculate(score: r.score, total: r.total).totalPoints)
          .reduce((a, b) => a > b ? a : b);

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
      final rawUsers = prefs.getStringList(_usersKey) ?? const <String>[];
      _users
        ..clear()
        ..addAll(
          rawUsers
              .map((entry) => PrepwiseUser.fromJson(jsonDecode(entry) as Map<String, dynamic>))
              .toList(),
        );
      _activeUserEmail = prefs.getString(_activeUserKey);
      _lastDailyChallengeDate = prefs.getString(_dailyChallengeKey);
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

  Future<void> clearBookmarks() async {
    if (_bookmarkedLessonIds.isEmpty) return;
    _bookmarkedLessonIds.clear();
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_bookmarkedKey);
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
    if (categoryLabel == 'Daily Challenge') {
      _lastDailyChallengeDate = _todayIso;
    }
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList(
        _historyKey,
        _history.map((item) => jsonEncode(item.toJson())).toList(),
      );
      if (categoryLabel == 'Daily Challenge') {
        await prefs.setString(_dailyChallengeKey, _todayIso);
      }
    } catch (_) {}
  }

  // Local demo digest so plaintext passwords are never saved directly.
  // Note: for production multi-user auth, replace with server-side authentication.
  String _digestPassword(String email, String password) {
    final input = 'prepwise::${email.trim().toLowerCase()}::$password';
    var hash = 0x811c9dc5;
    for (final unit in input.codeUnits) {
      hash ^= unit;
      hash = (hash * 0x01000193) & 0xffffffff;
    }
    return hash.toRadixString(16).padLeft(8, '0');
  }

  Future<AuthResult> registerUser({
    required String name,
    required String email,
    required String password,
  }) async {
    final normalizedEmail = email.trim().toLowerCase();
    final exists = _users.any((u) => u.email == normalizedEmail);
    if (exists) {
      return const AuthResult.failure('An account with this email already exists.');
    }

    final user = PrepwiseUser(
      name: name.trim(),
      email: normalizedEmail,
      passwordDigest: _digestPassword(normalizedEmail, password),
      createdAt: DateTime.now(),
    );
    _users.add(user);
    _activeUserEmail = normalizedEmail;
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList(
        _usersKey,
        _users.map((u) => jsonEncode(u.toJson())).toList(),
      );
      await prefs.setString(_activeUserKey, normalizedEmail);
    } catch (_) {}
    return const AuthResult.ok();
  }

  String _nameFromEmail(String email) {
    final local = email.split('@').first;
    final parts = local
        .split(RegExp(r'[._\-]+'))
        .where((part) => part.isNotEmpty)
        .map((part) => '${part[0].toUpperCase()}${part.length > 1 ? part.substring(1) : ''}')
        .toList();
    return parts.isEmpty ? 'Learner' : parts.join(' ');
  }

  Future<AuthResult> loginUser({
    required String email,
    required String password,
  }) async {
    final normalizedEmail = email.trim().toLowerCase();
    if (normalizedEmail.isEmpty) {
      return const AuthResult.failure('Please enter your email address.');
    }
    final existingIndex = _users.indexWhere((user) => user.email == normalizedEmail);
    if (existingIndex == -1) {
      final user = PrepwiseUser(
        name: _nameFromEmail(normalizedEmail),
        email: normalizedEmail,
        passwordDigest: _digestPassword(normalizedEmail, password),
        createdAt: DateTime.now(),
      );
      _users.add(user);
    }
    _activeUserEmail = normalizedEmail;
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList(
        _usersKey,
        _users.map((u) => jsonEncode(u.toJson())).toList(),
      );
      await prefs.setString(_activeUserKey, normalizedEmail);
    } catch (_) {}
    return const AuthResult.ok();
  }

  Future<void> logoutUser() async {
    _activeUserEmail = null;
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_activeUserKey);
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
