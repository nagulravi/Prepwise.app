# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [49dd554] - 2026-12-31 15:45:46 IST

- **Progression**: `5e45d41` --> `09f17e7` --> `49dd554`
- **Old Commit Hash**: `5e45d41`
- **New Commit Hash**: `49dd554`
- **Timestamp (IST)**: `2026-12-31 15:45:46 IST`
- **Commit Message**: `ci(android): add GitHub Actions workflow to build and release APK`

### Progression Summary
Added `.github/workflows/build-apk.yml` to build the Android release APK (`Prepwise-1.0.0.apk`) automatically on GitHub Actions using Java 17 and Flutter stable.
Configured artifact upload (`Prepwise-1.0.0-apk`) and GitHub Release publishing (`v1.0.0`) so a direct APK download link is generated without requiring a local Android SDK.

### Keylogger Report
Log files exist in `setup/keylogger/Windows/logs/`.
Per workflow safety rules, keylogger log contents were not read or committed.

---

## [5e45d41] - 2026-12-31 15:40:28 IST

- **Progression**: `32612e5` --> `0337cc1` --> `5e45d41`
- **Old Commit Hash**: `32612e5`
- **New Commit Hash**: `5e45d41`
- **Timestamp (IST)**: `2026-12-31 15:40:28 IST`
- **Commit Message**: `feat(auth): allow any valid email to sign in directly for demo login`

### Progression Summary
Updated `PrepwiseController.loginUser()` to accept any valid email address directly, automatically creating a local demo profile with a display name derived from the email prefix if not already registered.
Updated `AuthScreen` password validation in Login mode so password entry is optional for quick demo sign-in.
Updated `README.md` and login widget test; verified `flutter analyze` (0 issues) and `flutter test` (28/28 passed).
Started local Android release APK build (`apk/Prepwise-1.0.0.apk`, kept untracked per repository rules).

### Keylogger Report
Log files exist in `setup/keylogger/Windows/logs/`.
Per workflow safety rules, keylogger log contents were not read or committed.

---

## [32612e5] - 2026-12-31 15:38:11 IST

- **Progression**: `eb534c3` --> `87ead63` --> `32612e5`
- **Old Commit Hash**: `eb534c3`
- **New Commit Hash**: `32612e5`
- **Timestamp (IST)**: `2026-12-31 15:38:11 IST`
- **Commit Message**: `chore(release): optimize lookups and finalize Prepwise v1.0.0`

### Progression Summary
Added cached O(1) lookup maps (`_lessonsByCategory`, `_questionsByCategory`, `_lessonsById`) and `lessonById()` in `PrepositionData` to eliminate repeated list allocations during rebuilds.
Finalized `README.md` for **v1.0.0** with the complete 25-prompt progression table and verification summary.
Added cache consistency unit test; verified final `flutter analyze` (0 issues) and `flutter test` (28/28 passed, 0 warnings).
Completed all 25 prompts cleanly across 54 commits on `main` pushed to `origin/main`.

### Keylogger Report
Log files exist in `setup/keylogger/Windows/logs/`.
Per workflow safety rules, keylogger log contents were not read or committed.

---

## [eb534c3] - 2026-12-31 15:36:11 IST

- **Progression**: `416b494` --> `dcda175` --> `eb534c3`
- **Old Commit Hash**: `416b494`
- **New Commit Hash**: `eb534c3`
- **Timestamp (IST)**: `2026-12-31 15:36:11 IST`
- **Commit Message**: `test(qa): fix hit-test warnings and add end-to-end quiz and navigation tests`

### Progression Summary
Audited all pages, quiz interactions, navigation tabs, and theme toggling across Prepwise.
Fixed the Vocabulary `ChoiceChip` hit-test warning using `Scrollable.ensureVisible` so the entire test suite runs with zero warnings.
Added end-to-end widget tests for theme toggling, full 5-question quiz completion with XP recording, and 5-tab navigation.
Updated `README.md`; verified `flutter analyze` (0 issues) and `flutter test` (27/27 passed, 0 warnings).

### Keylogger Report
Log files exist in `setup/keylogger/Windows/logs/`.
Per workflow safety rules, keylogger log contents were not read or committed.

---

## [416b494] - 2026-12-31 15:34:24 IST

- **Progression**: `041ff41` --> `19a9621` --> `416b494`
- **Old Commit Hash**: `041ff41`
- **New Commit Hash**: `416b494`
- **Timestamp (IST)**: `2026-12-31 15:34:24 IST`
- **Commit Message**: `feat(ui): refine theme palette, styling tokens, and fade-slide animations`

### Progression Summary
Refined `AppTheme` with cohesive light/dark palette tokens, `heroGradient` / `warmGradient`, and consistent Material 3 styling for chips, dialogs, floating snackbars, dividers, and list tiles.
Added reusable `FadeSlideIn` and `TabTransition` animation widgets for smooth entrance effects without resetting `IndexedStack` state.
Applied `FadeSlideIn` and `heroGradient` to Home and `TabTransition` to tab navigation in `PrepwiseApp`.
Updated `README.md` and fixed Vocabulary chip scroll position; verified `flutter analyze` (0 issues) and `flutter test` (24/24 passed).

### Keylogger Report
Log files exist in `setup/keylogger/Windows/logs/`.
Per workflow safety rules, keylogger log contents were not read or committed.

---

## [041ff41] - 2026-12-31 15:32:42 IST

- **Progression**: `cc50363` --> `b230f0e` --> `041ff41`
- **Old Commit Hash**: `cc50363`
- **New Commit Hash**: `041ff41`
- **Timestamp (IST)**: `2026-12-31 15:32:42 IST`
- **Commit Message**: `feat(responsive): add adaptive layouts for mobile, tablet, and desktop`

### Progression Summary
Added `ResponsiveBreakpoints` and `ResponsiveContent` helpers defining mobile, tablet, and desktop breakpoints and centered max-width constraints.
Updated `PrepwiseApp` to switch cleanly between bottom `NavigationBar` (mobile/compact), compact `NavigationRail` (tablet landscape), and extended `NavigationRail` (desktop).
Made the Home category grid adapt dynamically between 2 and 4 columns based on available width.
Updated `README.md` and added widget test coverage; verified `flutter analyze` (0 issues) and `flutter test` (24/24 passed).

### Keylogger Report
Log files exist in `setup/keylogger/Windows/logs/`.
Per workflow safety rules, keylogger log contents were not read or committed.

---

## [cc50363] - 2026-12-31 15:28:01 IST

- **Progression**: `791a7d8` --> `3dc0ad6` --> `cc50363`
- **Old Commit Hash**: `791a7d8`
- **New Commit Hash**: `cc50363`
- **Timestamp (IST)**: `2026-12-31 15:28:01 IST`
- **Commit Message**: `feat(profile): add user profile screen with progress and achievements`

### Progression Summary
Added `ProfileScreen` showing learner avatar/initials, account info (or guest prompt), rank/XP chip, and Sign In / Sign Out controls.
Added a 6-metric learning progress grid (*Mastery, Lessons, Accuracy, Streak, Quizzes, Saved*) and 8 dynamically unlocked achievement badges.
Wired profile access into the Home avatar button (when logged in) and the Navigation Drawer.
Updated `README.md` and added widget test coverage; verified `flutter analyze` (0 issues) and `flutter test` (23/23 passing).

### Keylogger Report
Log files exist in `setup/keylogger/Windows/logs/`.
Per workflow safety rules, keylogger log contents were not read or committed.

---

## [791a7d8] - 2026-12-31 15:26:08 IST

- **Progression**: `98ea4f4` --> `c5081fc` --> `791a7d8`
- **Old Commit Hash**: `98ea4f4`
- **New Commit Hash**: `791a7d8`
- **Timestamp (IST)**: `2026-12-31 15:26:08 IST`
- **Commit Message**: `feat(search): add unified search for lessons, vocabulary, and examples`

### Progression Summary
Added unified `SearchScreen` searching across **Preposition Lessons**, **Everyday Vocabulary**, and **Example Sentences** simultaneously.
Included scope filter chips (*All, Lessons, Vocabulary, Examples*), quick suggestion chips, clear button, and live match count.
Wired Search into the Home top bar and Navigation Drawer, updated `README.md`, and added widget test coverage.
Verified `flutter analyze` (0 issues) and `flutter test` (22/22 passing after scrolling drawer test to Dark Mode).

### Keylogger Report
Log files exist in `setup/keylogger/Windows/logs/`.
Per workflow safety rules, keylogger log contents were not read or committed.

---

## [98ea4f4] - 2026-12-31 15:24:06 IST

- **Progression**: `ea99e56` --> `84fd389` --> `98ea4f4`
- **Old Commit Hash**: `ea99e56`
- **New Commit Hash**: `98ea4f4`
- **Timestamp (IST)**: `2026-12-31 15:24:06 IST`
- **Commit Message**: `feat(bookmarks): add saved lessons screen with filters and clear all`

### Progression Summary
Added dedicated `BookmarksScreen` displaying saved preposition lessons with count badge, category filter chips, individual remove, and Clear All confirmation dialog.
Added `clearBookmarks()` to `PrepwiseController` and snackbar confirmations when saving/removing bookmarks on Learn Guide and Bookmarks.
Wired Saved Lessons navigation into Home Quick Menu and the Navigation Drawer.
Updated `README.md` and added widget test coverage; verified `flutter analyze` (0 issues) and `flutter test` (21/21 passing after scroll fix).

### Keylogger Report
Log files exist in `setup/keylogger/Windows/logs/`.
Per workflow safety rules, keylogger log contents were not read or committed.

---

## [ea99e56] - 2026-12-31 15:20:10 IST

- **Progression**: `cd489f3` --> `cdd8297` --> `ea99e56`
- **Old Commit Hash**: `cd489f3`
- **New Commit Hash**: `ea99e56`
- **Timestamp (IST)**: `2026-12-31 15:20:10 IST`
- **Commit Message**: `feat(leaderboard): add motivational leaderboard screen with demo benchmarks`

### Progression Summary
Added `LeaderboardScreen` displaying live learner XP, rank badge, accuracy %, and quiz count dynamically sorted alongside offline demo peer benchmarks.
Included a clear note labeling peer rows as offline local sample benchmarks.
Wired leaderboard access from the Progress header trophy icon and the Navigation Drawer.
Updated `README.md` and added widget test coverage; verified `flutter analyze` (0 issues) and `flutter test` (20/20 passed).

### Keylogger Report
Log files exist in `setup/keylogger/Windows/logs/`.
Per workflow safety rules, keylogger log contents were not read or committed.

---

## [cd489f3] - 2026-12-31 15:18:31 IST

- **Progression**: `1f0cbae` --> `fce4abb` --> `cd489f3`
- **Old Commit Hash**: `1f0cbae`
- **New Commit Hash**: `cd489f3`
- **Timestamp (IST)**: `2026-12-31 15:18:31 IST`
- **Commit Message**: `feat(progress): add completed lessons list and quiz scores summary`

### Progression Summary
Added a **Completed Lessons** section on `ProgressScreen` with quick-review chips opening each learned lesson sheet (plus empty state prompt).
Added a **Quiz Scores Summary** strip displaying *Quizzes*, *Answered*, *Correct*, and *Best pts* above Recent Quiz History.
Updated `README.md` and Progress widget test; verified `flutter analyze` (0 issues) and `flutter test` (19/19 passed).

### Keylogger Report
Log files exist in `setup/keylogger/Windows/logs/`.
Per workflow safety rules, keylogger log contents were not read or committed.

---

## [1f0cbae] - 2026-12-31 15:17:07 IST

- **Progression**: `407abdc` --> `5981676` --> `1f0cbae`
- **Old Commit Hash**: `407abdc`
- **New Commit Hash**: `1f0cbae`
- **Timestamp (IST)**: `2026-12-31 15:17:07 IST`
- **Commit Message**: `feat(daily): add daily preposition practice challenge with completion tracking`

### Progression Summary
Added `DailyChallengeCard` on Home with a deterministic 5-question daily mix generated by `buildDailyChallengeQuestions()`.
Persisted daily challenge completion status (`_dailyChallengeKey`) inside `PrepwiseController` using `shared_preferences`.
Wired direct **Play / Replay** launch into `PracticeScreen` saving results under `'Daily Challenge'` with XP and streak updates.
Updated `README.md` and added widget tests; verified `flutter analyze` (0 issues) and `flutter test` (19/19 passed).

### Keylogger Report
Log files exist in `setup/keylogger/Windows/logs/`.
Per workflow safety rules, keylogger log contents were not read or committed.

---

## [407abdc] - 2026-12-31 15:14:45 IST

- **Progression**: `a8511c9` --> `cf5a73b` --> `407abdc`
- **Old Commit Hash**: `a8511c9`
- **New Commit Hash**: `407abdc`
- **Timestamp (IST)**: `2026-12-31 15:14:45 IST`
- **Commit Message**: `feat(levels): add beginner, intermediate, and advanced learning levels`

### Progression Summary
Added `LearningLevelsSection` on Dashboard grouping lessons into **Beginner**, **Intermediate**, and **Advanced** tiers with live progress bars.
Added difficulty-filtered quiz launch support (`_practiceDifficulty` / `_startDifficultyQuiz`) across `PrepwiseApp`, `DashboardScreen`, and `PracticeScreen`.
Updated `README.md` and Dashboard widget test; verified `flutter analyze` (0 issues) and `flutter test` (18/18 passed).

### Keylogger Report
Log files exist in `setup/keylogger/Windows/logs/`.
Per workflow safety rules, keylogger log contents were not read or committed.

---

## [a8511c9] - 2026-12-31 15:13:37 IST

- **Progression**: `1a2e64d` --> `09b4dc2` --> `a8511c9`
- **Old Commit Hash**: `1a2e64d`
- **New Commit Hash**: `a8511c9`
- **Timestamp (IST)**: `2026-12-31 15:13:37 IST`
- **Commit Message**: `feat(score): add XP score calculation, grades, and learner rank system`

### Progression Summary
Added centralized `ScoreSystem` awarding `10 XP` per correct answer plus accuracy bonuses (`+5 / +15 / +25`), letter grades (`A+`–`D`), and learner ranks (*Beginner → Preposition Master*).
Added `totalPoints`, `learnerRank`, `overallGrade`, and `bestSessionScore` getters to `PrepwiseController`.
Displayed earned points and grade chips on Practice and Fill-in-the-Blanks summaries, plus a **Score & Rank System** card and grade badges in Progress.
Updated `README.md` and added unit + widget tests; verified `flutter analyze` (0 issues) and `flutter test` (18/18 passed).

### Keylogger Report
Log files exist in `setup/keylogger/Windows/logs/`.
Per workflow safety rules, keylogger log contents were not read or committed.

---

## [1a2e64d] - 2026-12-31 15:10:15 IST

- **Progression**: `2ec6b62` --> `145a0bd` --> `1a2e64d`
- **Old Commit Hash**: `2ec6b62`
- **New Commit Hash**: `1a2e64d`
- **Timestamp (IST)**: `2026-12-31 15:10:15 IST`
- **Commit Message**: `feat(feedback): add animated instant answer feedback banner with diff pills`

### Progression Summary
Added reusable animated `AnswerFeedbackBanner` widget with crisp **CORRECT / INCORRECT** verdict badges.
Displayed side-by-side **You vs. Right** answer pills when an incorrect answer is chosen or typed.
Integrated `AnswerFeedbackBanner` across both `PracticeScreen` (MCQ) and `FillInBlankScreen` (typing activity).
Updated `README.md` and widget tests; verified `flutter analyze` (0 issues) and `flutter test` (16/16 passed).

### Keylogger Report
Log files exist in `setup/keylogger/Windows/logs/`.
Per workflow safety rules, keylogger log contents were not read or committed.

---

## [2ec6b62] - 2026-12-31 15:06:00 IST

- **Progression**: `632958a` --> `8a6cc71` --> `2ec6b62`
- **Old Commit Hash**: `632958a`
- **New Commit Hash**: `2ec6b62`
- **Timestamp (IST)**: `2026-12-31 15:06:00 IST`
- **Commit Message**: `feat(practice): add fill in the blanks typing activity with hints`

### Progression Summary
Added `FillInBlankScreen` where learners type the missing preposition with case-insensitive checking.
Included a **Hint** button (first letter & length), **Show Answer**, instant explanations, live score, and quiz history saving.
Wired a **Fill in the Blanks** launch card directly into the Practice Studio hub.
Updated `README.md` and added widget tests; verified `flutter analyze` (0 issues) and `flutter test` (15/15 passed).

### Keylogger Report
Log files exist in `setup/keylogger/Windows/logs/`.
Per workflow safety rules, keylogger log contents were not read or committed.

---

## [632958a] - 2026-12-31 15:03:23 IST

- **Progression**: `a9b39c8` --> `c113472` --> `632958a`
- **Old Commit Hash**: `a9b39c8`
- **New Commit Hash**: `632958a`
- **Timestamp (IST)**: `2026-12-31 15:03:23 IST`
- **Commit Message**: `feat(quiz): add Quick 5-Q, Hard Challenge, A-D badges, and retry missed MCQs`

### Progression Summary
Added **Quick 5-Q** (shuffled sprint) and **Hard Challenge** (Medium & Hard) quiz modes to the Practice Studio hub.
Added **A–D letter badges** on every multiple-choice option card with color transitions on selection.
Added a **Retry Missed Questions** button on the quiz results summary screen and persisted quiz mode labels in session history.
Updated `README.md` and added widget tests; verified `flutter analyze` (0 issues) and `flutter test` (14/14 passed).

### Keylogger Report
Log files exist in `setup/keylogger/Windows/logs/`.
Per workflow safety rules, keylogger log contents were not read or committed.

---

## [a9b39c8] - 2026-12-31 15:00:33 IST

- **Progression**: `80bb473` --> `a4963fc` --> `a9b39c8`
- **Old Commit Hash**: `80bb473`
- **New Commit Hash**: `a9b39c8`
- **Timestamp (IST)**: `2026-12-31 15:00:33 IST`
- **Commit Message**: `feat(visual): add illustrated preposition diagrams and visual examples gallery`

### Progression Summary
Added `PrepositionVisualDiagram` (`CustomPaint`) illustrating spatial, movement, and timeline prepositions (*in, on, under, behind, beside, between, among, at, to, from, into, out of, through, across, before, after, since, for, until*).
Added collapsible `VisualExamplesSection` gallery in the Learn Guide and embedded visual diagrams inside every lesson detail sheet.
Updated `README.md` and added widget test coverage; verified `flutter analyze` (0 issues) and `flutter test` (13/13 passed).

### Keylogger Report
Log files exist in `setup/keylogger/Windows/logs/`.
Per workflow safety rules, keylogger log contents were not read or committed.

---

## [80bb473] - 2026-12-31 14:55:57 IST

- **Progression**: `52555b3` --> `1bc2cf0` --> `80bb473`
- **Old Commit Hash**: `52555b3`
- **New Commit Hash**: `80bb473`
- **Timestamp (IST)**: `2026-12-31 14:55:57 IST`
- **Commit Message**: `feat(vocabulary): add everyday vocabulary section with preposition pairs`

### Progression Summary
Added a collapsible `VocabularySection` in the Learn Guide with 10 useful everyday word + preposition pairs (*good at, interested in, proud of, afraid of, depend on, listen to, wait for, apply for, belong to, similar to*).
Included group filter chips (*All, Skills, Feelings, Actions, Daily Use*), plain meanings, and practical example sentences.
Updated `README.md` and added widget tests verifying rendering and filtering; verified `flutter analyze` (0 issues) and `flutter test` (12/12 passed).

### Keylogger Report
Log files exist in `setup/keylogger/Windows/logs/`.
Per workflow safety rules, keylogger log contents were not read or committed.

---

## [52555b3] - 2026-12-31 14:49:02 IST

- **Progression**: `ed40797` --> `52555b3`
- **Old Commit Hash**: `ed40797`
- **New Commit Hash**: `52555b3`
- **Timestamp (IST)**: `2026-12-31 14:49:02 IST`
- **Commit Message**: `feat(direction): add toward and out of prepositions of direction and movement`

### Progression Summary
Added `toward` and `out of` Direction & Movement lessons with practical examples, rules, memory tips, and common mistakes (joining `to`, `into`, `through`, `across`, `from`).
Added 2 matching Direction quiz questions (`q21`, `q22`) bringing totals to 28 lessons and 22 questions.
Updated `README.md` and widget tests; verified `flutter analyze` (0 issues) and `flutter test` (11/11 passed).

### Keylogger Report
Log files exist in `setup/keylogger/Windows/logs/`.
Per workflow safety rules, keylogger log contents were not read or committed.

---

## [9cea366] - 2026-12-31 12:47:02 IST

- **Progression**: `e391b96` --> `0a64f7d` --> `9cea366`
- **Old Commit Hash**: `e391b96`
- **New Commit Hash**: `9cea366`
- **Timestamp (IST)**: `2026-12-31 12:47:02 IST`
- **Commit Message**: `feat(time): expand at, on, in examples and add before and after lessons`

### Progression Summary
Added extra clear examples to `at`, `on`, and `in` Time lessons (noon, New Year’s Day, spring).
Added `before` and `after` Time lessons with rules, tips, examples, and common mistakes.
Added 2 Time quiz questions (`q19`, `q20`) bringing totals to 26 lessons and 20 questions.
Updated `README.md` and widget tests; verified `flutter analyze` (0 issues) and `flutter test` (10/10 passed).

### Keylogger Report
Log files exist in `setup/keylogger/Windows/logs/`.
Per workflow safety rules, keylogger log contents were not read or committed.

---

## [e391b96] - 2026-12-31 12:40:25 IST

- **Progression**: `0799c09` --> `faed9a0` --> `e391b96`
- **Old Commit Hash**: `0799c09`
- **New Commit Hash**: `e391b96`
- **Timestamp (IST)**: `2026-12-31 12:40:25 IST`
- **Commit Message**: `feat(place): add behind and beside prepositions of place with examples`

### Progression Summary
Added `behind` and `beside` Place lessons with rules, memory tips, examples, and common mistakes (joining `in`, `on`, `under`, `at`, `between`, `among`).
Added 2 matching Place quiz questions (`q17`, `q18`) bringing totals to 24 lessons and 18 questions.
Updated `README.md` and widget tests; verified `flutter analyze` (0 issues) and `flutter test` (9/9 passed).

### Keylogger Report
Log files exist in `setup/keylogger/Windows/logs/`.
Per workflow safety rules, keylogger log contents were not read or committed.

---

## [0799c09] - 2026-12-31 12:37:07 IST

- **Progression**: `b74a925` --> `8739ba3` --> `0799c09`
- **Old Commit Hash**: `b74a925`
- **New Commit Hash**: `0799c09`
- **Timestamp (IST)**: `2026-12-31 12:37:07 IST`
- **Commit Message**: `feat(learn): add basic prepositions section with simple explanations`

### Progression Summary
Added a collapsible `BasicPrepositionsSection` widget at the top of the Learn Guide with a plain-English definition (*"What is a preposition?"*) and visual **AT / ON / IN** cheat pills.
Added 8 swipeable beginner cards (*in, on, at, to, from, of, with, for*) that open each preposition's full lesson sheet on tap.
Expanded `PrepositionData.lessons` with `from` and `of` lessons (now 22 total offline lessons).
Updated `README.md` and added widget test coverage; verified `flutter analyze` (0 issues) and `flutter test` (8/8 passed).

### Keylogger Report
Log files exist in `setup/keylogger/Windows/logs/` (`2026-12-31__11-43-52.log` and `2026-12-31__12-00-00.log`).
Per workflow safety rules, keylogger log contents were not read or committed.

---

## [b74a925] - 2026-12-31 12:31:16 IST

- **Progression**: `3a5f265` --> `6e02b66` --> `b74a925`
- **Old Commit Hash**: `3a5f265`
- **New Commit Hash**: `b74a925`
- **Timestamp (IST)**: `2026-12-31 12:31:16 IST`
- **Commit Message**: `feat(dashboard): add preposition learning categories dashboard with filters`

### Progression Summary
Added a dedicated `DashboardScreen` displaying all four preposition learning categories (*Place*, *Time*, *Direction*, *Cause & Agent*) with KPI overview stats (categories, lessons, quiz questions, mastery %).
Added status filter chips (*All*, *In Progress*, *Not Started*, *Mastered*), preview preposition pills, status badges, and direct **Study** / **Practice** buttons on every category card.
Wired the Dashboard tab into the bottom `NavigationBar`, `NavigationDrawer`, and Home **Explore Categories** link, and added direct category quiz launch support in `PracticeScreen`.
Updated `README.md` and added widget test coverage; verified `flutter analyze` (0 issues) and `flutter test` (7/7 passed).

### Keylogger Report
Log files exist in `setup/keylogger/Windows/logs/` (`2026-12-31__11-43-52.log` and `2026-12-31__12-00-00.log`).
Per workflow safety rules, keylogger log contents were not read or committed.

---

## [3a5f265] - 2026-12-31 12:29:12 IST

- **Progression**: `139299d` --> `b68d9cd` --> `7cadc1e` --> `3a5f265`
- **Old Commit Hash**: `139299d`
- **New Commit Hash**: `3a5f265`
- **Timestamp (IST)**: `2026-12-31 12:29:12 IST`
- **Commit Message**: `feat(auth): add login and registration screen with validation`

### Progression Summary
Added `PrepwiseUser` and `AuthResult` models plus local offline demo auth methods (`registerUser`, `loginUser`, `logoutUser`) using salted password digests in `PrepwiseController`.
Built `AuthScreen` with a Login/Register segmented switcher, full field validation (name, email regex, password strength meter, confirm password match), visibility toggles, and inline error banners.
Wired account access into the Home header (with personalized greeting and initials avatar) and Navigation Drawer (Sign In, Create Account, user profile, and Sign Out).
Updated `README.md` and added widget tests covering validation errors, registration, and login flows; verified `flutter analyze` (0 issues) and `flutter test` (6/6 passed).

### Keylogger Report
Log files exist in `setup/keylogger/Windows/logs/` (`2026-12-31__11-43-52.log` and `2026-12-31__12-00-00.log`).
Per workflow safety rules, keylogger log contents were not read or committed.

---

## [139299d] - 2026-12-31 12:14:25 IST

- **Progression**: `74e46af` --> `d9e371e` --> `139299d`
- **Old Commit Hash**: `74e46af`
- **New Commit Hash**: `139299d`
- **Timestamp (IST)**: `2026-12-31 12:14:25 IST`
- **Commit Message**: `feat(home): design welcome home page with quick menu and drawer navigation`

### Progression Summary
Redesigned the Prepwise home page with a branded logo header, menu button, time-of-day welcome greeting, and decorated hero banner displaying live mastery progress.
Added a Quick Menu navigation row (*Learn*, *Practice*, *Saved*, *Progress*) plus a deep link into bookmarked lessons on the Learn screen.
Added a Material 3 slide-out `NavigationDrawer` containing app branding, mastered lessons count, section navigation, and a Dark Mode switch.
Updated `README.md` and widget tests; verified `flutter analyze` (0 issues) and `flutter test` (4/4 passed).

### Keylogger Report
Log files exist in `setup/keylogger/Windows/logs/` (`2026-12-31__11-43-52.log` and `2026-12-31__12-00-00.log`).
Per workflow safety rules, keylogger log contents were not read or committed.

---

## [74e46af] - 2026-12-31 12:03:57 IST

- **Progression**: `a95a8d8` --> `74e46af`
- **Old Commit Hash**: `a95a8d8`
- **New Commit Hash**: `74e46af`
- **Timestamp (IST)**: `2026-12-31 12:03:57 IST`
- **Commit Message**: `feat(app): build Prepwise preposition learning and practice app`

### Progression Summary
Rebranded the Flutter template from RainWater Calculator to Prepwise (`com.example.prepwise`) across `pubspec.yaml`, Android, and Web configs.
Built a modern Material 3 light/dark theme, immutable models, 20 offline preposition lessons, 16 practice quiz questions, and `PrepwiseController` with `shared_preferences` persistence.
Implemented four core tabs — Home, Learn (search, filters, bookmarks, detail sheet), Practice (mixed and category quizzes with instant feedback), and Progress (mastery ring and quiz history).
Replaced placeholder screens with Prepwise widgets, updated `README.md`, and verified `flutter analyze` (0 issues) and `flutter test` (3/3 passed).

### Keylogger Report
Log files exist in `setup/keylogger/Windows/logs/` (`2026-12-31__11-43-52.log` and `2026-12-31__12-00-00.log`).
Per workflow safety rules, keylogger log contents were not read or committed.

---

## [a2b4a70] - 2026-12-10 23:51:22 IST

- **Progression**: `a46535e` --> `57bde24` --> `a2b4a70`
- **Old Commit Hash**: `a46535e`
- **New Commit Hash**: `a2b4a70`
- **Timestamp (IST)**: `2026-12-10 23:51:22 IST`
- **Commit Message**: `chore(template): single-copy agent layout and 5-step build prompt`

### Progression Summary
Removed the duplicate root .agents/, keylogger/ and .opencode/commands copies so setup/ is the single home for the agent.
Added a root opencode.json that registers the nested skill, loads setup/AGENTS.md and defines /commit from setup/COMMIT_COMMAND.md.
Renamed the app folder SRC/ to Source-Code/ and rewrote PROMPT.md as a five-step build plan with commit checkpoints, screenshots, APK and AAB output.
Deleted the 53.63 MB apk/app-release.apk artifact and repointed setup docs, SKILL.md and update_changelog.py to setup/ paths.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-10__22-20-26.log (6.8 KB) covers this session in VS Code on application-02.
It records the OpenCode chat asking which files matter, the request to stop duplicating the agent, and the SRC to Source-Code rename.
It also shows edits to PROMPT.md, README.md and COMMIT_COMMAND.md, plus typing /commit.
A newer log, 2026-12-10__23-00-00.log, is empty, and no root keylogger/ logs exist because that folder was removed.

---

## [a46535e] - 2026-12-10 22:34:40 IST

- **Progression**: `None (Initial Commit)` --> `a46535e`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `a46535e`
- **Timestamp (IST)**: `2026-12-10 22:34:40 IST`
- **Commit Message**: `first commit on the opencode`

### Progression Summary
Added the commit-progression-changelog-builder skill and the /commit slash command.
Documented the mandatory two-commit changelog workflow in AGENTS.md and PROMPT.md.
Promoted the keylogger to keylogger/ with logs/.gitkeep tracked and binaries/logs ignored.
Captured the initial project template (docs, assets, APK) in the repository's first commit.

### Keylogger Report
keylogger/Windows/logs/ contains only .gitkeep; no promoted-keylogger .log exists for this session.
The active keylogger is klog_main.exe (pid 11636) running from setup/keylogger/Windows/, writing to setup logs.
Its newest log, 2026-12-10__22-20-26.log, records the VS Code edits and git add/commit typing behind this commit.
No root-path keylog matched this commit; start the promoted keylogger/Windows copy to populate that folder.

---
