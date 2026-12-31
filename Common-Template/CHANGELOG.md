# Changelog

---








## [4e0ef60] - 2026-12-31 14:15:38 IST

- **Progression**: `45519ca` --> `cd543b5` --> `4e0ef60`
- **Old Commit Hash**: `45519ca`
- **New Commit Hash**: `4e0ef60`
- **Timestamp (IST)**: `2026-12-31 14:15:38 IST`
- **Commit Message**: `build(android): produce branded release APK and capture preview`

### Progression Summary
Installed Temurin JDK 17 and Android SDK 36 (command-line tools, build-tools 36.0.0, platform-tools, NDK 28.2.13676358) under `D:\devtools` and set `ANDROID_HOME`, `ANDROID_SDK_ROOT`, `JAVA_HOME`, `GRADLE_USER_HOME` for the user.
Built the release APK with `flutter build apk --release` (43.7 MB) and copied it to `Common-Template/apk/platecraft-1.0.0.apk` (SHA-256 `6064F948244BB6B3A0AC0FCCE0862196C078B9C75A644F9488045D2ECE863A0B`); signed with Flutter's debug config per `apk/README.md`.
Screenshot: `Common-Template/Source-Code/assets/screenshots/03-apk-built.png`, captured from focused/maximized Chrome running `flutter run -d chrome --web-port=8080` (1280x720, HTTP 200).

### Keylogger Report
Keylogger comparison was skipped by explicit user instruction as unrelated to this task.
A log file remains in `setup/keylogger/Windows/logs/`; it was not read, generated, or staged.
No keylogger artifacts are included in this commit.

---

## [45519ca] - 2026-12-31 13:36:10 IST

- **Progression**: `9da458b` --> `d14be77` --> `45519ca`
- **Old Commit Hash**: `9da458b`
- **New Commit Hash**: `45519ca`
- **Timestamp (IST)**: `2026-12-31 13:36:10 IST`
- **Commit Message**: `feat(brand): add web support, apply logo, and verify with tests`

### Progression Summary
Installed Flutter 3.50.4 / Dart 3.14.4 and added web support (`web/index.html`, `web/manifest.json`, icons, favicon) so `flutter run -d chrome --web-port=8080` serves the app at http://localhost:8080.
Applied the supplied `Common-Template/assets/logo.jpg` to the splash screen and Build Plate header, plus Android launcher mipmaps, web icons/favicon, and branded web metadata.
Fixed `Icons.pie_chart_outline` in `app_shell.dart` and made `widget_test.dart` scroll to off-screen controls; `flutter analyze` reported no issues and `flutter test` passed 2/2.
Screenshot: `Common-Template/Source-Code/assets/screenshots/01-plate-builder.png` (pre-logo preview) and `Common-Template/Source-Code/assets/screenshots/02-plate-builder-logo.png` (with logo), captured from focused/maximized Chrome at 1280x720.
APK build remains blocked: no Android SDK or JDK 17 installed on this machine (`No Android SDK found. Try setting the ANDROID_HOME environment variable.`).

### Keylogger Report
Keylogger comparison was skipped by explicit user instruction as unrelated to this task.
A log file remains in `setup/keylogger/Windows/logs/`; it was not read, generated, or staged.
No keylogger artifacts are included in this commit.

---

## [9da458b] - 2026-12-31 12:48:45 IST

- **Progression**: `2700c24` --> `d5560c3` --> `9da458b`
- **Old Commit Hash**: `2700c24`
- **New Commit Hash**: `9da458b`
- **Timestamp (IST)**: `2026-12-31 12:48:45 IST`
- **Commit Message**: `feat(daily): add daily meal slots and balance rollup`

### Progression Summary
Added a fourth "Daily Balance" tab with Breakfast/Lunch/Dinner slots, meal progress, average food-group percentages against a 50/25/25 balanced-day guide, and a balance score.
Added "Add to today" on the plate screen and `averageOf`/`balanceScore` helpers in `PlateService`.
`AppShell` now holds in-memory daily meal assignments (clearly labeled session-only), and widget tests cover navigation and the daily flow.
Screenshot: screenshot not captured (Flutter/Dart not installed on this machine, so Chrome could not be run).

### Keylogger Report
Keylogger comparison was skipped by explicit user instruction as unrelated to this task.
A log file remains in `setup/keylogger/Windows/logs/`; it was not read, generated, or staged.
No keylogger artifacts are included in this commit.

---

## [2700c24] - 2026-12-31 12:45:12 IST

- **Progression**: `eafba96` --> `10622b8` --> `2700c24`
- **Old Commit Hash**: `eafba96`
- **New Commit Hash**: `2700c24`
- **Timestamp (IST)**: `2026-12-31 12:45:12 IST`
- **Commit Message**: `feat(plate): add interactive portions, food selection, and saved plates`

### Progression Summary
Added vegetable/protein sliders (grains fill the remainder), a reset-to-goal action, live +/- variance from the dietary goal, and tailored balance feedback in `PlateScreen`.
Added `SavedPlate` plus tappable food suggestions per group, an "On your plate" preview, and a "Save this plate" action.
Updated `AppShell` and `SavedPlansScreen` to store, load, and delete custom plates alongside the four goal presets, with a new widget test.
Screenshot: screenshot not captured (Flutter/Dart not installed on this machine, so Chrome could not be run).

### Keylogger Report
Keylogger comparison was skipped by explicit user instruction as unrelated to this task.
A log file remains in `setup/keylogger/Windows/logs/`; it was not read, generated, or staged.
No keylogger artifacts are included in this commit.

---

## [eafba96] - 2026-12-31 12:41:04 IST

- **Progression**: `7c6d956` --> `ca7f443` --> `eafba96`
- **Old Commit Hash**: `7c6d956`
- **New Commit Hash**: `eafba96`
- **Timestamp (IST)**: `2026-12-31 12:41:04 IST`
- **Commit Message**: `refactor: remove DogParksNear template leftovers and rename Android package`

### Progression Summary
Removed 10 unused DogParksNear Dart files (models, service, widgets, and old screens) to leave a clean PlateCraft codebase.
Updated `android/app/build.gradle.kts` namespace and applicationId to `com.platecraft.app` and moved `MainActivity.kt` accordingly.
Confirmed no remaining `DogParksNear` or `dog_park` references under `Common-Template/Source-Code/`.
Screenshot: screenshot not captured (Flutter/Dart not installed on this machine).

### Keylogger Report
Keylogger comparison was skipped by explicit user instruction as unrelated to this task.
A log file remains in `setup/keylogger/Windows/logs/`; it was not read, generated, or staged.
No keylogger artifacts are included in this commit.

---

## [7c6d956] - 2026-12-31 12:39:05 IST

- **Progression**: `41be2e2` --> `0908497` --> `7c6d956`
- **Old Commit Hash**: `41be2e2`
- **New Commit Hash**: `7c6d956`
- **Timestamp (IST)**: `2026-12-31 12:39:05 IST`
- **Commit Message**: `feat(ui): scaffold PlateCraft virtual plate and balance review`

### Progression Summary
Rebranded the Flutter template to PlateCraft with `platecraft` package naming, a food-group color theme, and a 3-tab shell (Build Plate, Saved Plans, Tips).
Added `DietaryGoal`, `MealTime`, `PortionSize`, `FoodGroup`, `PortionTarget`, and `PlateService` to drive goal-based plate proportions and food ideas.
Built an interactive virtual plate with goal/meal/portion controls, percentage balance review, mindful tips, and Saved Plans presets.
Screenshot: screenshot not captured (Flutter/Dart not installed on this machine, so Chrome could not be run).

### Keylogger Report
Keylogger comparison was skipped by explicit user instruction as unrelated to this task.
A log file remains in `setup/keylogger/Windows/logs/`; it was not read, generated, or staged.
No keylogger artifacts are included in this commit.

---

## [41be2e2] - 2026-12-31 11:58:20 IST

- **Progression**: `(root)` --> `41be2e2`
- **Old Commit Hash**: `(root)`
- **New Commit Hash**: `41be2e2`
- **Timestamp (IST)**: `2026-12-31 11:58:20 IST`
- **Commit Message**: `chore: add Common-Template baseline`

### Progression Summary
Imported the existing Common-Template project into the Food-Nutrition repository as a clean baseline.
Established the starting Flutter/web template structure under `Common-Template/` for subsequent PlateCraft work.
Excluded unrelated keylogger log files from staging per user instruction.

### Keylogger Report
A keylogger log file exists in `setup/keylogger/Windows/logs/` but was not read, not generated, and not staged.
The keylogger comparison step was skipped by explicit user instruction because it is unrelated to this task.
No keylogger artifacts were included in this commit.

---

## [0dfb5dc] - 2026-12-30 15:43:35 IST

- **Progression**: `bb13bda` --> `7ae153b` --> `0dfb5dc`
- **Old Commit Hash**: `bb13bda`
- **New Commit Hash**: `0dfb5dc`
- **Timestamp (IST)**: `2026-12-30 15:43:35 IST`
- **Commit Message**: `Add water access information.`

### Progression Summary
Added `WaterAccessStatus` (`available`, `limited`, `unavailable`, `unknown`) and `waterFacility` fields across `DogPark`, `DogCafe`, and `DogTrail`.
Updated `ParkCard`, `ParkDetailScreen`, and `HomeScreen` cafe/trail cards to display clear drinking water availability icons and labels.
Verified with `flutter analyze` (no issues found) and `flutter test` (all tests passed).

### Keylogger Report
Log files are present in `setup/keylogger/Windows/logs/`.
Per repository rules, keylogger log contents were not read or displayed.
All changes in this commit were applied directly to `Source-Code/`.

---

## [bb13bda] - 2026-12-30 15:41:00 IST

- **Progression**: `ebe2e47` --> `62cff2c` --> `bb13bda`
- **Old Commit Hash**: `ebe2e47`
- **New Commit Hash**: `bb13bda`
- **Timestamp (IST)**: `2026-12-30 15:41:00 IST`
- **Commit Message**: `Add fencing information.`

### Progression Summary
Added `FencingStatus` (`fenced`, `partiallyFenced`, `notFenced`, `unknown`) with explicit labels and descriptions in `dog_park.dart`.
Assigned `fencingStatus` to all parks, cafes, and trails in `ParkService`, defaulting unavailable info to `Unknown` instead of guessing.
Displayed fencing status badges and descriptions in `ParkCard` and `ParkDetailScreen`, and verified with `flutter analyze` and `flutter test` (all passing).

### Keylogger Report
Log files are present in `setup/keylogger/Windows/logs/`.
Per repository rules, keylogger log contents were not read or displayed.
All changes in this commit were applied directly to `Source-Code/`.

---

## [ebe2e47] - 2026-12-30 15:36:35 IST

- **Progression**: `51dfd2d` --> `e9bc53d` --> `ebe2e47`
- **Old Commit Hash**: `51dfd2d`
- **New Commit Hash**: `ebe2e47`
- **Timestamp (IST)**: `2026-12-30 15:36:35 IST`
- **Commit Message**: `Add location details.`

### Progression Summary
Upgraded `ParkDetailScreen` into a comprehensive location details page with a swipeable photos carousel and indicator dots.
Added sections for address, distance, opening hours, available facilities, fenced area details, water access, and dog rules.
Added a bottom `Get Directions` action button displaying park coordinates, and verified with `flutter analyze` and `flutter test` (all passing).

### Keylogger Report
Log files are present in `setup/keylogger/Windows/logs/`.
Per repository rules, keylogger log contents were not read or displayed.
All changes in this commit were applied directly to `Source-Code/`.

---

## [51dfd2d] - 2026-12-30 15:34:05 IST

- **Progression**: `208853f` --> `673f4e1` --> `51dfd2d`
- **Old Commit Hash**: `208853f`
- **New Commit Hash**: `51dfd2d`
- **Timestamp (IST)**: `2026-12-30 15:34:05 IST`
- **Commit Message**: `Add location filters.`

### Progression Summary
Extended `ParkService` with `maxDistanceKm` filtering for parks, cafes, and trails plus `offLeashOnly` filtering for trails.
Added a `Filters` button and modal bottom sheet in `HomeScreen` supporting categories (`Parks`, `Cafes`, `Trails`), amenities (`Fenced Areas`, `Water Access`, `Small Dogs`, `Open Now`), dog-friendly rules (`Off-leash Rules`), and max distance (`Any`, `1 km`, `2.5 km`, `5 km`).
Added `Apply Filters` and `Clear All` controls along with an inline `Clear Filters` chip and active filter count badge; verified with `flutter analyze` and `flutter test` (all passing).

### Keylogger Report
Log files are present in `setup/keylogger/Windows/logs/`.
Per repository rules, keylogger log contents were not read or displayed.
All changes in this commit were applied directly to `Source-Code/`.

---

## [208853f] - 2026-12-30 15:32:00 IST

- **Progression**: `51bb1d1` --> `fcb1cb5` --> `208853f`
- **Old Commit Hash**: `51bb1d1`
- **New Commit Hash**: `208853f`
- **Timestamp (IST)**: `2026-12-30 15:32:00 IST`
- **Commit Message**: `Add search functionality.`

### Progression Summary
Extended `ParkService` to filter dog parks, recommended cafes, and popular trails by name, location/address, amenities, tags, and category (`park`, `cafe`, `trail`).
Updated `HomeScreen` to apply search across all three sections, display a combined result count summary, and show a clear empty-results state with a `Clear search` button.
Verified with `flutter analyze` (no issues found) and `flutter test` (all tests passed).

### Keylogger Report
Log files are present in `setup/keylogger/Windows/logs/`.
Per repository rules, keylogger log contents were not read or displayed.
All changes in this commit were applied directly to `Source-Code/`.

---

## [51bb1d1] - 2026-12-30 15:30:20 IST

- **Progression**: `1480d97` --> `3366a88` --> `51bb1d1`
- **Old Commit Hash**: `1480d97`
- **New Commit Hash**: `51bb1d1`
- **Timestamp (IST)**: `2026-12-30 15:30:20 IST`
- **Commit Message**: `Add interactive map.`

### Progression Summary
Upgraded `ExploreMapScreen` into an interactive pan/zoom map using `InteractiveViewer` and a custom styled park map canvas.
Added category-colored location markers for dog parks, dog-friendly cafes, and trails with filter chips (`All`, `Parks`, `Cafes`, `Trails`) and a selectable bottom details sheet.
Added location permission state handling with retry banner and recenter button, and verified `flutter test` passes.

### Keylogger Report
Log files are present in `setup/keylogger/Windows/logs/`.
Per repository rules, keylogger log contents were not read or displayed.
All changes in this commit were applied directly to `Source-Code/`.

---

## [1480d97] - 2026-12-30 15:26:40 IST

- **Progression**: `476ed2b` --> `96c65df` --> `1480d97`
- **Old Commit Hash**: `476ed2b`
- **New Commit Hash**: `1480d97`
- **Timestamp (IST)**: `2026-12-30 15:26:40 IST`
- **Commit Message**: `Add bottom navigation.`

### Progression Summary
Added `ExploreMapScreen`, `ReportsScreen`, and `ProfileScreen` inside `Source-Code/lib/screens/`.
Updated `AppShell` to provide functional 5-tab bottom navigation (`Home`, `Explore Map`, `Favorites`, `Reports`, `Profile`) using `IndexedStack`.
Updated `widget_test.dart` to verify all five navigation tabs and confirmed `flutter analyze` and `flutter test` pass.

### Keylogger Report
Log files are present in `setup/keylogger/Windows/logs/`.
Per repository rules, keylogger log contents were not read or displayed.
All changes in this commit were applied directly to `Source-Code/`.

---

## [476ed2b] - 2026-12-30 15:24:30 IST

- **Progression**: `9a9c3ca` --> `4259f37` --> `476ed2b`
- **Old Commit Hash**: `9a9c3ca`
- **New Commit Hash**: `476ed2b`
- **Timestamp (IST)**: `2026-12-30 15:24:30 IST`
- **Commit Message**: `Build home screen.`

### Progression Summary
Built a responsive `DogParksNear` home screen with a branded forest-green header, search bar, and quick navigation tiles (`Parks`, `Cafes`, `Trails`, `Saved`).
Added sample `DogCafe` and `DogTrail` models/data in `ParkService` and displayed recommended cafes and popular trails alongside the filterable nearby dog parks list.
Wired quick navigation to scroll to sections or switch to the Saved tab, updated `widget_test.dart`, and verified with `flutter analyze` and `flutter test` (all passing).

### Keylogger Report
Log files are present in `setup/keylogger/Windows/logs/`.
Per repository rules, keylogger log contents were not read or displayed.
All changes in this commit were applied directly to `Source-Code/`.

---

## [9a9c3ca] - 2026-12-30 15:11:20 IST

- **Progression**: `83b27ff` --> `a07545a` --> `9a9c3ca`
- **Old Commit Hash**: `83b27ff`
- **New Commit Hash**: `9a9c3ca`
- **Timestamp (IST)**: `2026-12-30 15:11:20 IST`
- **Commit Message**: `Add app icon and splash screen.`

### Progression Summary
Added dog and green park themed `app_icon.png` and `splash_logo.png` assets under `Source-Code/assets/`.
Generated resized Android launcher icons across all `mipmap-*` densities and configured the warm cream Android launch background.
Added the Flutter `SplashScreen` widget, wired it as the initial route in `main.dart`, and verified with `flutter analyze` and `flutter test` (all passing).

### Keylogger Report
Log files are present in `setup/keylogger/Windows/logs/`.
Per repository rules, keylogger log contents were not read or displayed.
All changes in this commit were applied directly to `Source-Code/`.

---

## [83b27ff] - 2026-12-30 15:07:10 IST

- **Progression**: `dc02976` --> `620c28b` --> `83b27ff`
- **Old Commit Hash**: `dc02976`
- **New Commit Hash**: `83b27ff`
- **Timestamp (IST)**: `2026-12-30 15:07:10 IST`
- **Commit Message**: `Add application theme.`

### Progression Summary
Added the `DogParksNear` design system in `Source-Code/lib/theme/app_theme.dart` using green, white, and natural earthy colors.
Defined consistent color, spacing, radius, and typography tokens along with styled cards, buttons, inputs, chips, app bar, icons, and navigation bar themes.
Applied `AppTheme.lightTheme` in `Source-Code/lib/main.dart` and verified with `flutter analyze` and `flutter test` (all passing).

### Keylogger Report
Log files are present in `setup/keylogger/Windows/logs/`.
Per repository rules, keylogger log contents were not read or displayed.
All changes in this commit were applied directly to `Source-Code/`.

---

## [dc02976] - 2026-12-30 15:05:30 IST

- **Progression**: `4138a5b` --> `8b5fb1e` --> `dc02976`
- **Old Commit Hash**: `4138a5b`
- **New Commit Hash**: `dc02976`
- **Timestamp (IST)**: `2026-12-30 15:05:30 IST`
- **Commit Message**: `Create application structure.`

### Progression Summary
Created the `DogParksNear` application architecture inside `Source-Code/` with `models/`, `services/`, `widgets/`, `screens/`, and `assets/` folders.
Added the `DogPark` model, in-memory `ParkService`, reusable `ParkCard` and `AmenityChip` widgets, and `AppShell`, `HomeScreen`, `ParkDetailScreen`, and `FavoritesScreen` screens.
Registered `assets/images/` and `assets/icons/` in `pubspec.yaml` and verified with `flutter analyze` and `flutter test` (all passing).

### Keylogger Report
Log files are present in `setup/keylogger/Windows/logs/`.
Per repository rules, keylogger log contents were not read or displayed.
All changes in this commit were applied directly to `Source-Code/`.

---

## [4138a5b] - 2026-12-30 15:03:00 IST

- **Progression**: `485c0e4` --> `4138a5b`
- **Old Commit Hash**: `485c0e4`
- **New Commit Hash**: `4138a5b`
- **Timestamp (IST)**: `2026-12-30 15:03:00 IST`
- **Commit Message**: `Setup DogParksNear project.`

### Progression Summary
Scaffolded the Flutter project for DogParksNear inside `Source-Code/` while preserving all existing `Common-Template` files and configurations.
Configured the Android `namespace`, `applicationId`, and `MainActivity.kt` package to `com.dogparksnear.app` and set the app display name to `DogParksNear`.
Verified the project with `flutter analyze` (no issues found) and `flutter test` (all tests passed).

### Keylogger Report
Log files are present in `setup/keylogger/Windows/logs/`.
Per repository rules, keylogger log contents were not read or displayed.
All changes in this commit were applied directly to `Source-Code/`.

---







