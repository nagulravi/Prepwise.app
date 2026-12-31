# Prepwise

> **Platform:** Android & Web (Flutter)  
> **Package ID:** `com.example.prepwise`  
> **Version:** `v1.0.0` (Final Release — Prompt 25)  
> **Status:** Completed — All 25 prompts delivered, verified & pushed

---

## Description

**Prepwise** is a modern, offline-first Flutter application designed to help learners master English prepositions through visual rules, clear examples, and instant-feedback quizzes.

- **Who it's for:** Students, English learners, and exam candidates looking to stop guessing between tricky prepositions like *in / on / at*, *between / among*, *since / for*, and *through / across*.
- **Core workflows:** Browse categorized lessons, search rules and examples, bookmark tough prepositions, take focused or mixed fill-in-the-blank quizzes with instant explanations, and track mastery locally.
- **Offline-first persistence:** All lessons, quiz questions, completed markers, bookmarks, theme preferences, and quiz session history are stored locally using `shared_preferences`.
- **Modern UI/UX:** Built with Material 3 supporting both light and dark themes, responsive cards, progress indicators, and bottom navigation across **Home**, **Learn**, **Practice**, and **Progress**.

---

## Technology Used

| Category | Technology / Tool |
|---|---|
| **Framework & Language** | Flutter, Dart (`^3.14.3`) |
| **UI & Design** | Material 3 (`material_ui`, light/dark theme toggle) |
| **State Management** | `ChangeNotifier` (`PrepwiseController`) |
| **Local Storage** | `shared_preferences` (offline-first persistence) |
| **Testing & Quality** | `flutter_test`, `flutter analyze` |
| **Version Control** | Git, GitHub (`commit-progression-changelog-builder` two-commit workflow) |

---

## Key Features

- **Home Dashboard & Welcome Experience:** Branded **Prepwise** header with hamburger menu button, dynamic time-of-day welcome message, decorated hero banner with mastery progress bar, **Start Quick Quiz** / **Browse Lessons** CTAs, **Quick Menu** shortcuts (*Learn*, *Practice*, *Saved*, *Progress*), daily streak / learned count / accuracy stat cards, category mastery grid, light/dark mode toggle, and **Preposition of the Day**.
- **Learning Categories Dashboard:** Dedicated `DashboardScreen` tab displaying all 4 preposition categories (**Place**, **Time**, **Direction**, **Cause & Agent**) with summary KPIs, status filters (*All*, *In Progress*, *Not Started*, *Mastered*), word previews, mastery bars, and direct **Study** / **Practice** launchers.
- **User Registration & Login (Offline Demo Auth):** Full Material 3 `AuthScreen` with Login/Register switcher, real-time field validation (full name, email format, password length/complexity & strength bar, confirm password match, duplicate email check), show/hide password toggles, inline error feedback, local salted digest storage via `shared_preferences`, personalized greeting by first name, and Sign Out in the Navigation Drawer. *(Note: local offline demo accounts only — no cloud backend.)*
- **Navigation Menu & Drawer:** Responsive Material 3 bottom `NavigationBar` paired with a slide-out `NavigationDrawer` containing app branding, mastered lessons count, destinations, Dark Mode toggle, and Account controls.
- **Visual Illustrated Examples:** Custom-painted `PrepositionVisualDiagram` diagrams explaining spatial, movement, and timeline prepositions (*in, on, under, behind, beside, between, among, into, out of, through, across, before, after, since, for, until*) in both a collapsible **Visual Examples** gallery and every lesson detail sheet.
- **Everyday Vocabulary:** Collapsible `VocabularySection` in **Learn Guide** featuring 10 useful everyday word + preposition pairs (*good at, interested in, proud of, afraid of, depend on, listen to, wait for, apply for, belong to, similar to*) with group filters (*Skills*, *Feelings*, *Actions*, *Daily Use*), plain meanings, and example sentences.
- **Basic Prepositions Made Simple:** Collapsible quick-start section in **Learn Guide** with a plain-English definition (*"What is a preposition?"*), visual **AT / ON / IN** cheat pills, and swipeable starter cards (`in`, `on`, `at`, `to`, `from`, `of`, `with`, `for`) linked directly to full lesson sheets.
- **Learn Guide:** 28 curated offline lessons across **Place** (*in, on, at, between, among, under, behind, beside*), **Time** (*at, on, in, since, for, until, before, after*), **Direction** (*to, into, through, across, from, toward, out of*), and **Cause & Agent**, with live search, category filter chips, saved/bookmark filter, and rich bottom-sheet detail views showing rules, memory tips, examples, and *Incorrect vs. Correct* comparisons.
- **Polished UI Theme & Animations:** Unified Material 3 palette (`AppTheme.heroGradient`, `warmGradient`, styled chips/dialogs/floating snackbars) paired with reusable `FadeSlideIn` entrance and tab-transition animations.
- **Responsive Mobile / Tablet / Desktop Layout:** Adaptive `ResponsiveBreakpoints` & `ResponsiveContent` shell switching between bottom `NavigationBar` (mobile), compact `NavigationRail` (tablet landscape), and extended `NavigationRail` (desktop), plus 2/4-column responsive category grid.
- **User Profile & Achievements:** Dedicated `ProfileScreen` showing learner avatar/initials, account controls, 6-metric learning progress grid, and 8 dynamically unlocked achievement badges (*First Step, Quiz Starter, High Flyer, XP Collector, Bookmark Pro, Daily Champion, Dedicated Scholar, Preposition Master*).
- **Unified Search:** Dedicated `SearchScreen` finding **Preposition Lessons**, **Everyday Vocabulary**, and **Example Sentences** simultaneously with scope filter chips (*All, Lessons, Vocabulary, Examples*) and quick search suggestion tags.
- **Saved Lessons / Bookmarks:** Dedicated `BookmarksScreen` for saving and revising difficult preposition lessons with category filters, bookmark toggle snackbar confirmations, individual remove, and clear-all dialog (accessible from Home Quick Menu & Navigation Drawer).
- **Motivational Leaderboard:** Offline demo `LeaderboardScreen` accessible from Progress and the Navigation Drawer, ranking the learner's live XP against sample peer benchmarks with rank badges (`#1`–`#6`).
- **Daily Preposition Challenge:** Deterministic `DailyChallengeCard` on Home serving 5 fresh daily practice questions, persisted completion badge (`DONE`), replay option, and automatic history/XP tracking.
- **Learning Levels (Beginner / Intermediate / Advanced):** Structured `LearningLevelsSection` on Dashboard grouping lessons into 3 mastery tiers with live progress bars and direct difficulty-filtered quiz launchers.
- **Score Calculation System:** Centralized `ScoreSystem` awarding `10 XP` per correct answer plus accuracy bonuses (`+5 / +15 / +25`), letter grades (`A+`–`D`), best session score, and learner ranks (*Beginner → Preposition Master*) displayed on Progress and quiz summary screens.
- **Instant Answer Checking & Feedback:** Reusable animated `AnswerFeedbackBanner` across both MCQ and Fill-in-the-Blanks with **CORRECT / INCORRECT** badges, side-by-side *You vs. Right* answer diff on mistakes, and grammar explanations.
- **Fill-in-the-Blanks Typing Activity:** Dedicated `FillInBlankScreen` where learners type the missing preposition themselves, with **Hint**, **Show Answer**, instant explanations, live score, and quiz history saving.
- **Practice Studio (Interactive MCQs):** 22 fill-in-the-blank multiple-choice questions with **Mixed Challenge**, **Quick 5-Q** shuffled sprint, **Hard Challenge** (Medium & Hard), and per-category drills, featuring **A–D letter badges**, instant green/red feedback, grammar explanations, live score tracking, and a **Retry Missed** button.
- **Progress Tracker:** Overall mastery ring, Score & Rank card, per-category progress bars, **Completed Lessons** review chips, **Quiz Scores Summary** (*Quizzes, Answered, Correct, Best pts*), bookmarked lesson chips, recent quiz session history, and local progress reset confirmation.

---

## Project Structure

```text
.
├── Source-Code/
│   ├── lib/
│   │   ├── data/
│   │   │   └── preposition_data.dart
│   │   ├── models/
│   │   │   └── preposition_models.dart
│   │   ├── providers/
│   │   │   └── prepwise_controller.dart
│   │   ├── screens/
│   │   │   ├── home_screen.dart
│   │   │   ├── learn_screen.dart
│   │   │   ├── practice_screen.dart
│   │   │   └── progress_screen.dart
│   │   ├── theme/
│   │   │   └── app_theme.dart
│   │   ├── widgets/
│   │   │   ├── category_card.dart
│   │   │   ├── lesson_detail_sheet.dart
│   │   │   └── lesson_tile.dart
│   │   ├── app.dart
│   │   └── main.dart
│   ├── test/
│   │   └── widget_test.dart
│   └── pubspec.yaml
├── apk/                # Release build outputs (not committed)
├── assets/             # App screenshots & optional icon
├── .agents/            # Commit progression changelog builder skill
├── setup/              # Agent setup scripts & instructions
├── CHANGELOG.md        # Two-commit progression log
└── README.md           # Project overview & release history
```

---

## Getting Started (How to Run)

```bash
# 1. Clone the repository
git clone https://github.com/nagulravi/Prepwise.app.git
cd Prepwise.app

# 2. Install Flutter dependencies
cd Source-Code
flutter pub get

# 3. Run the app (Web or Android)
flutter run -d chrome --web-port=8080
# or on an Android device/emulator:
flutter run
```

---

## Prompt Progression Log

| Prompt | Milestone | Summary |
|---|---|---|
| Prompt 1 | Core Prepwise App | Built modern Material 3 Home, Learn, Practice, and Progress screens with 20 lessons, 16 quiz questions, dark mode, and offline persistence. |
| Prompt 2 | Home Page & Navigation Menu | Redesigned Home with Prepwise branding, time-of-day welcome message, mastery hero banner, Quick Menu tiles, Saved deep link, and Material 3 slide-out `NavigationDrawer`. |
| Prompt 3 | Registration & Login | Added offline demo `AuthScreen` with Login/Register modes, full form validation, password strength meter, visibility toggles, local salted digest storage, personalized greeting, and drawer Sign Out. |
| Prompt 4 | Categories Dashboard | Added dedicated `DashboardScreen` showing all preposition learning categories with status filters, preview word pills, mastery bars, quiz counts, and direct Study/Practice launch actions. |
| Prompt 5 | Basic Prepositions Section | Added collapsible `BasicPrepositionsSection` in Learn with plain-English explanation, AT/ON/IN cheat pills, 8 starter flashcards, and expanded dataset with `from` and `of` (22 lessons total). |
| Prompt 6 | Prepositions of Place | Added `behind` and `beside` Place lessons (joining `in`, `on`, `under`, `at`, `between`, `among`) with examples, common mistakes, and 2 new quiz questions (24 lessons, 18 questions). |
| Prompt 7 | Prepositions of Time | Expanded `at`, `on`, `in` examples and added `before` and `after` Time lessons plus 2 Time quiz questions (26 lessons, 20 questions). |
| Prompt 8 | Prepositions of Direction | Added `toward` and `out of` Direction & Movement lessons with practical examples and 2 quiz questions (28 lessons, 22 questions). |
| Prompt 9 | Everyday Vocabulary | Added collapsible `VocabularySection` in Learn with 10 everyday word + preposition pairs, group filters, meanings, and examples. |
| Prompt 10 | Visual Illustrated Examples | Added `PrepositionVisualDiagram` (`CustomPaint`) and collapsible `VisualExamplesSection` gallery in Learn plus diagrams inside lesson detail sheets. |
| Prompt 11 | Interactive MCQ Quizzes | Added Quick 5-Q shuffled mode, Hard Challenge mode, A–D option badges, and Retry Missed Questions in Practice Studio. |
| Prompt 12 | Fill-in-the-Blanks Activity | Added `FillInBlankScreen` typing practice with Hint, Show Answer, instant feedback, explanations, and session tracking. |
| Prompt 13 | Instant Answer Feedback | Added animated `AnswerFeedbackBanner` with CORRECT/INCORRECT badges, You vs. Right diff pills, and explanations across MCQ and Fill-in-the-Blanks. |
| Prompt 14 | Score Calculation System | Added `ScoreSystem` (XP points, accuracy bonuses, A+–D grades, learner ranks) across Practice, Fill-in-the-Blanks, and Progress. |
| Prompt 15 | Learning Levels | Added Beginner, Intermediate, and Advanced `LearningLevelsSection` on Dashboard with per-level progress bars and difficulty-filtered quiz launch. |
| Prompt 16 | Daily Practice Challenge | Added `DailyChallengeCard` on Home with deterministic 5-question daily mix, completion tracking in `shared_preferences`, and direct Practice launch. |
| Prompt 17 | Progress Tracking Page | Enhanced `ProgressScreen` with Completed Lessons review chips and a Quiz Scores Summary strip (Quizzes, Answered, Correct, Best pts). |
| Prompt 18 | Motivational Leaderboard | Added offline demo `LeaderboardScreen` ranking live user XP against sample peer benchmarks, linked from Progress and Drawer. |
| Prompt 19 | Bookmarks & Saved Lessons | Added dedicated `BookmarksScreen` with category filters, `clearBookmarks()`, snackbar feedback on save/remove, and Home/Drawer navigation. |
| Prompt 20 | Unified Search | Added `SearchScreen` searching preposition lessons, everyday vocabulary, and example sentences with scope filters and quick search chips. |
| Prompt 21 | User Profile & Achievements | Added `ProfileScreen` showing account info, 6-metric progress grid, and 8 dynamically unlocked achievement badges wired to Home avatar & Drawer. |
| Prompt 22 | Responsive Design | Added `ResponsiveBreakpoints`/`ResponsiveContent` with adaptive `NavigationRail` for tablet/desktop, centered max-width layouts, and 2/4-column Home category grid. |
| Prompt 23 | UI Polish & Animations | Refined `AppTheme` with cohesive gradients and styled chips/dialogs/snackbars, and added `FadeSlideIn` animations across Home and tab switches. |
| Prompt 24 | Full QA & Interaction Tests | Audited all screens, fixed Vocabulary chip hit-test warning, and added end-to-end tests for theme toggling, full 5-Q quiz completion, and 5-tab navigation (27 tests passing). |
| Prompt 25 | Finalize & Optimize | Added O(1) cached category/ID lookup maps in `PrepositionData`, ran final `flutter analyze` (0 issues) and `flutter test` (28/28 passed), and finalized release documentation. |
| Release Update | Open Demo Login & APK | Updated Login so any valid email signs in directly (auto-creating a local demo profile if new) and built local Android release APK (`apk/Prepwise-1.0.0.apk`). |

## Verification Summary

| Check | Result |
|---|---|
| Static Analysis (`flutter analyze`) | **PASS — 0 issues** |
| Automated Tests (`flutter test`) | **PASS — 28/28 tests passed, 0 warnings** |
| Total Content | 28 lessons · 22 quiz questions · 10 everyday vocabulary pairs · 8 achievement badges |
| Repository Commits | **54 commits** on `main` (pushed to `origin/main`) |

Full commit-by-commit progression history is recorded in [CHANGELOG.md](CHANGELOG.md).
