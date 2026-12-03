<p align="center">
  <img src="docs/assets/pulse_cup_animated.svg" width="110" alt="Caffeine Health logo — a coffee cup with a beating heartbeat line" />
</p>

<h1 align="center">Caffeine Health</h1>

> This branch records the analytics and selectable backup folder feature line. The implementation is integrated into the fork’s default branch. The linked backup folders APK below is the historical build for this line.
> [Default branch](https://github.com/amanfucci/CaffeineHealth/tree/master) · [Fork previews](https://github.com/amanfucci/CaffeineHealth/releases)

## About this fork

**amanfucci/CaffeineHealth is a divergent fork of [ohuc/CaffeineHealth](https://github.com/ohuc/CaffeineHealth).** The independent development branch, [`feature/analytics-time-series`](https://github.com/amanfucci/CaffeineHealth/tree/feature/analytics-time-series), contains experimental analytics, caffeine and sleep models, and model-inclusive backups. [Compare the two branches](https://github.com/ohuc/CaffeineHealth/compare/master...amanfucci:feature/analytics-time-series)

- **Try the fork:** [Download the FOSS debug preview](https://github.com/amanfucci/CaffeineHealth/releases/tag/2.6.0-30-nov-backup-folders).
- **Get upstream Caffeine Health:** [GitHub](https://github.com/ohuc/CaffeineHealth/releases/latest) · [F-Droid](https://f-droid.org/packages/com.uc.caffeine/) · [IzzyOnDroid](https://apt.izzysoft.de/packages/com.uc.caffeine).
- **Development history:** [Upstream PR #69](https://github.com/ohuc/CaffeineHealth/pull/69) was closed without merging. [Fork issues](https://github.com/amanfucci/CaffeineHealth/issues) · [Build workflow](.github/workflows/build-apk.yml).

### AI disclosure

OpenAI ChatGPT and Codex assisted with feature design, Kotlin implementation, documentation, tests, and preparing debug releases. The releases include selected textual prompts that describe the work. The app's predictive model runs locally on logged data and optional feedback. [Integration prompts](https://github.com/amanfucci/CaffeineHealth/releases/download/2.6.0-30-nov-model-backup/ai-prompts.md) · [Daily backup and image prompt](https://github.com/amanfucci/CaffeineHealth/releases/download/2.6.0-30-nov-daily-backup/ai-prompts.md) · [Folder-picker prompt](https://github.com/amanfucci/CaffeineHealth/releases/download/2.6.0-30-nov-backup-folders/ai-prompts.md)

## What changed in the fork

| Area | Changes |
| --- | --- |
| **Analytics** | Day, week, and month time series for logged intake. See source breakdowns, averages over elapsed calendar days or logged days, and optional estimates of active exposure, adaptation, and time above the adaptation reference. [Exposure and chart semantics](docs/exposure-tolerance.md) |
| **Home and history** | The Home chart can show active caffeine, an experimental exposure-adaptation reference, and the bedtime reference. Editing a custom drink image updates how matching history entries display while retaining their recorded consumption details. [Implementation history](https://github.com/ohuc/CaffeineHealth/pull/69) |
| **Automatic exposure model** | The app starts from a five-hour half-life. A candidate can replace that prior after comparison against the prior and simple baselines on later dates. The selected parameter also feeds forecasts, analytics, and widgets. [Selection rules](docs/automatic-pk-model.md) |
| **Optional profile and feedback** | Set body weight, habitual intake, and mg/kg chart display. From Home, log multiple optional questionnaires per day about perceived effect, symptoms, and sleep. When permitted, a matching Health Connect session can fill in sleep duration at save time. [Current profile and feedback inputs](docs/automatic-pk-model.md#feedback-and-profile) |
| **Adaptation and sleep estimates** | Separate local recurrent readouts learn from earlier effect and sleep reports. Their bounded corrections are gated by comparisons with baseline predictions. [Automatic model and limitations](docs/automatic-pk-model.md) |
| **Model-inclusive JSON** | **Settings → Connections & data → My Data** separates **Legacy backups (v1)** and **Model backups (v2)**. V2 stores a verifiable trained-model checkpoint and available custom drink images. A v2 merge combines histories and retrains. The JSON is plaintext, and the 10 MiB size cap includes embedded images. [Formats and restoration](docs/model-backups.md) |
| **Daily local backups** | Under **Model backups (v2)**, enable **Daily local backups** and use **Backup folder** to choose a writable local folder. The default is **Downloads/CaffeineHealth Backups**. Rotation keeps the seven newest completed automatic copies from the app in the active destination. Folder changes leave existing files in place. Android can defer scheduled work. [Scheduling, folder access, and retention](docs/model-backups.md#automatic-daily-backups) |

## Model interpretation

The charts estimate active caffeine from logged intake. The adaptation curve summarizes past exposure, and the sleep curve uses an experimental comparison level. Physiological tolerance, measured concentration, and clinical safety require different evidence. The internal prediction gates check historical errors, and independent prospective validation remains outstanding. [Model assumptions and falsification criteria](docs/automatic-pk-model.md) · [Reported variation in caffeine pharmacokinetics](https://pmc.ncbi.nlm.nih.gov/articles/PMC8914174/) · [Caffeine and subsequent sleep systematic review](https://doi.org/10.1016/j.smrv.2023.101764)

## Fork screenshots

Captured on an Android 12 emulator running the published FOSS debug preview, with example drink entries. Tap an image to open it at full size. [Analytics and backups capture](https://github.com/amanfucci/CaffeineHealth/actions/runs/47068735539) · [Home and feedback capture](https://github.com/amanfucci/CaffeineHealth/actions/runs/47118399290)

<table>
  <tr>
    <td align="center"><a href="screenshots/fork/home.png"><img src="screenshots/fork/home.png" width="220" alt="Home chart with active caffeine, adaptation and sleep references" /></a><br><b>Home exposure chart</b></td>
    <td align="center"><a href="screenshots/fork/analytics.png"><img src="screenshots/fork/analytics.png" width="220" alt="Analytics intake chart with day, week, month and source controls" /></a><br><b>Intake analytics</b></td>
  </tr>
  <tr>
    <td align="center"><a href="screenshots/fork/feedback.png"><img src="screenshots/fork/feedback.png" width="220" alt="Optional caffeine and sleep feedback questionnaire" /></a><br><b>Repeated feedback</b></td>
    <td align="center"><a href="screenshots/fork/backups.png"><img src="screenshots/fork/backups.png" width="220" alt="My Data with legacy v1, model v2, daily backups and backup folder controls" /></a><br><b>Model and daily backups</b></td>
  </tr>
</table>

## Upstream screenshots

These captures show the upstream app and its original navigation.

<table align="center">
  <tr>
    <td align="center"><img src="screenshots/Welcome.png" width="220" alt="Set your baseline" /><br><sub>Welcome</sub></td>
    <td align="center"><img src="screenshots/Onboarding.png" width="220" alt="Profile Ready" /><br><sub>Onboarding</sub></td>
    <td align="center"><img src="screenshots/home.png" width="220" alt="Home Dashboard" /><br><sub>Dashboard</sub></td>
    <td align="center"><img src="screenshots/caffeine_sources.png" width="220" alt="Caffeine by Source" /><br><sub>Source Analytics</sub></td>
  </tr>
</table>

---

## Core app features

### 🏠 Dashboard
- **Live caffeine curve:** a smooth 24-hour chart showing your active caffeine level, updated in real time
- **Emoji markers:** each logged drink appears on the chart with its emoji for quick visual reference
- **Sleep forecast:** compare the estimated active caffeine at bedtime with the bedtime reference
- **Today's total:** at-a-glance milligram count for everything consumed today
- **Drink detail sheet:** tap any logged drink to see its contribution curve, peak level, current level, and total impact over time
- **Quick actions:** edit, duplicate, or delete entries directly from the detail sheet

### ☕ Drink Catalog
- **Curated drink database:** browse drinks across categories like coffee, tea, energy drinks, soda, and more
- **Search & filter:** Material 3 search bar with expressive category filter chips
- **One-tap logging:** log a drink with a single tap and get snackbar confirmation
- **Custom serving sizes:** adjust caffeine amount and timing before logging
- **Recent servings:** your latest servings as one-tap shortcuts (choose how many in Settings → Look & feel → Appearance)

### ⚙️ Settings
- **Half-life tuning:** fine-tune your caffeine metabolism rate
- **Bedtime configuration:** set the time used for bedtime forecasts
- **Sleep threshold:** define the milligram level you consider safe before bed
- **Appearance:** theme and display preferences
- **Date & time format:** 12-hour / 24-hour clock, date format customization
- **Automation:** opt-in broadcast intent so Tasker, MacroDroid or an NFC tag can log drinks for you

### 🤖 Automation (Tasker, NFC tags)
Enable **Settings → Connections & data → Automation**, then send a broadcast:

| Field | Value |
|---|---|
| Action | `com.uc.caffeine.action.LOG_DRINK` |
| Package | `com.uc.caffeine` |
| Target | Broadcast receiver |

Extras (strings or numbers): `drink_name` (as shown in the app) or `drink_id`, plus optional `unit` (`shot`, `can`, `cup (large)`…), `quantity` (default 1), `caffeine_mg` (overrides the catalog amount; required for drinks not in the catalog), `timestamp` (epoch ms or s, default now) and `duration_minutes` (defaults to your *Time to finish* setting for that drink).

```sh
adb shell am broadcast -a com.uc.caffeine.action.LOG_DRINK -p com.uc.caffeine \
  --es drink_name Espresso --es quantity 2
```

---

## 🏗️ Architecture

```
com.uc.caffeine
├── MainActivity.kt          # Root scaffold, bottom nav, Navigation 3
├── MainNavigation.kt        # Navigation destinations
├── data/
│   ├── model/               # Room entities (DrinkPreset, ConsumptionEntry, DrinkUnit)
│   ├── dao/                 # Room DAOs
│   ├── CaffeineDatabase.kt  # Room database with JSON preset seeding
│   ├── SettingsRepository.kt # DataStore-backed user preferences
│   └── UserSettings.kt      # Settings data class
├── ui/
│   ├── screens/
│   │   ├── HomeScreen.kt     # Dashboard with chart, sleep forecast, log
│   │   ├── AddScreen.kt      # Drink catalog with search & filter
│   │   └── settings/         # Settings sub-screens (appearance, profile, etc.)
│   ├── components/           # Reusable UI: chart, scaffold, haptics, shimmer
│   ├── onboarding/           # Multi-step profiling flow
│   ├── theme/                # Material 3 color scheme, Montserrat typography
│   └── viewmodel/            # Shared CaffeineViewModel (MVVM)
└── util/
    ├── CaffeineCalculator.kt # One-compartment pharmacokinetic model
    ├── ChartDataGenerator.kt # 24-hour curve + contribution chart data
    └── CategoryUtils.kt     # Drink category helpers & icons
```

The app follows a **single-activity MVVM** pattern:

| Layer | Responsibility |
|---|---|
| **View** | Jetpack Compose screens + reusable components |
| **ViewModel** | `CaffeineViewModel` - shared state, actions, caffeine math orchestration |
| **Data** | Room database for drinks & entries, DataStore for user settings |
| **Util** | Pure calculation logic (pharmacokinetics, chart data generation) |

---

## 🧪 Tech Stack

| Component | Technology |
|---|---|
| Language | Kotlin |
| UI Framework | Jetpack Compose |
| Design System | Material 3 with Expressive motion |
| Navigation | Navigation 3 |
| Local Database | Room |
| Preferences | DataStore |
| Charts | Vico (Compose + M3 theming) |
| Image Loading | Coil 3 |
| Typography | Montserrat (Google Fonts) |
| Min SDK | 31 (Android 12) |
| Target SDK | 36 |

---

## Build and test the fork

Use JDK 21, the Android SDK with compile platform 37, and the checked-in Gradle wrapper. The app runs on Android 12 (API 31) or later and targets API 36. [Gradle configuration](app/build.gradle.kts) · [CI configuration](.github/workflows/build-apk.yml)

```bash
git clone --branch feature/analytics-time-series https://github.com/amanfucci/CaffeineHealth.git
cd CaffeineHealth
./gradlew :app:testFossDebugUnitTest :app:testPlayDebugUnitTest :app:verifyTranslations :app:assembleFossDebug
```

The APK is written to `app/build/outputs/apk/foss/debug/app-foss-debug.apk`. Run `./gradlew :app:installFossDebug` to install it on a connected Android device or emulator. The source also has a `play` flavor with optional Play services.

The published preview passed 348 FOSS and 408 Play unit tests locally. The FOSS CI job also ran its unit tests and built the attached APK. The production reproducibility workflow expects `app-release.apk`, and the preview was published with a debug APK. See the release for instrumentation limits and signing details. Android requires compatible signing certificates for in-place updates. Export a backup before uninstalling an existing build to change signing keys. [Preview release and verification](https://github.com/amanfucci/CaffeineHealth/releases/tag/2.6.0-30-nov-backup-folders) · [Android app signing](https://developer.android.com/studio/publish/app-signing)

### Project Structure

```
CaffeineHealth/
├── app/                    # Main application module
│   ├── src/main/
│   │   ├── assets/         # Drink preset JSON database
│   │   ├── java/           # Kotlin source code
│   │   └── res/            # Resources (drawables, fonts, values)
│   ├── src/foss/           # Free local-feature implementation, no billing SDK
│   ├── src/play/           # Plus UI, billing adapter and launcher aliases
│   ├── src/playDebug/      # Hidden developer controls for owner testing
│   ├── src/playRelease/    # Release counterpart without developer controls
│   └── build.gradle.kts    # App-level dependencies
├── build.gradle.kts        # Project-level config
├── settings.gradle.kts     # Module includes
└── gradle/                 # Gradle wrapper & version catalog
```

---

## 🎨 Design

Caffeine Health is built with **Material 3 Expressive** principles:

- **Dynamic Color:** adapts to your device wallpaper on Android 12+ with a curated espresso-toned fallback palette
- **Expressive Motion:** `MotionScheme.expressive()` for fluid, personality-rich transitions
- **Montserrat typography:** clean, modern font family throughout the entire app
- **Haptic feedback:** tactile responses on key interactions across dashboard, catalog, and settings
- **Dark mode:** full dark theme support with carefully tuned surface/container colors
- **Animated splash screen:** the Pulse Cup heartbeat traces itself in on cold start, then dissolves into the app — matching light or dark from the first frame
- **Themed icon:** dedicated monochrome launcher layer, so Android 13+ Material You tints the icon to your wallpaper

---

## 🤝 Contributing

Contributions are welcome! Here's how to get started:

1. **Fork** the repository
2. **Create** a feature branch: `git checkout -b feature/amazing-feature`
3. **Commit** your changes: `git commit -m 'Add amazing feature'`
4. **Push** to the branch: `git push origin feature/amazing-feature`
5. **Open** a Pull Request

### Guidelines

- Follow existing code style and architecture patterns
- Keep the shared ViewModel pattern - avoid per-screen ViewModels unless there's a strong reason
- Use Material 3 components and the app's existing design tokens
- Compile and run JVM unit tests for both flavors; device/UI validation belongs to the owner

---

## 🌍 Translation

This project is available on [Hosted Weblate](https://hosted.weblate.org/engage/caffeine-health/) for translation.

You can contribute to this project even if you are not a developer by helping in translating this project into languages you know.

<a href="https://hosted.weblate.org/engage/caffeine-health/"><img src="https://hosted.weblate.org/widget/caffeine-health/strings/287x66-grey.png" alt="Translation status"></a>

---

## 💖 Support upstream development

Caffeine Health is free, open source and has no ads. If it helps you, you can support the upstream project's development through [GitHub Sponsors](https://github.com/sponsors/ohuc), monthly or as a one-time amount. Sponsorship is entirely voluntary and never unlocks app features: the app works the same whether you sponsor or not.

<a href="https://github.com/sponsors/ohuc">
  <img src="https://img.shields.io/badge/Sponsor%20on%20GitHub-ea4aaa?style=for-the-badge&logo=githubsponsors&logoColor=white" alt="Sponsor ohuc on GitHub" />
</a>

| Tier | Monthly | One-time |
|------|---------|----------|
| ☕ Espresso shot · $1 | Sponsor badge, name in release notes | Sponsor badge, name in the next release notes |
| ☕ Cappuccino · $5 | + avatar in release notes, prioritise 1 feature request | Name and avatar in the next release notes |
| ☕ Cold brew · $10 | + name and avatar in this README, prioritise 2 feature requests | + name in this README |
| ☕ Whole pot · $15 | + prioritise 4 feature requests | + name and avatar in this README |

You can also choose any custom amount.

### Sponsors

Thank you to everyone supporting Caffeine Health! Sponsors at the Cold brew tier and above are listed here.

<!-- sponsors --><!-- sponsors -->

Starring the repo, reporting bugs and [translating](https://hosted.weblate.org/engage/caffeine-health/) help just as much.

---

## ⭐ Upstream star history

<a href="https://star-history.com/#ohuc/CaffeineHealth&Date">
 <picture>
   <source media="(prefers-color-scheme: dark)" srcset="https://api.star-history.com/svg?repos=ohuc/CaffeineHealth&type=Date&theme=dark" />
   <source media="(prefers-color-scheme: light)" srcset="https://api.star-history.com/svg?repos=ohuc/CaffeineHealth&type=Date" />
   <img alt="Star History Chart" src="https://api.star-history.com/svg?repos=ohuc/CaffeineHealth&type=Date" />
 </picture>
</a>

---

## 📄 License

This project is licensed under the GNU General Public License v3.0 - see the [LICENSE](LICENSE) file for details.

---

## 🙏 Acknowledgments

Caffeine Health originated with [ohuc and upstream contributors](https://github.com/ohuc/CaffeineHealth/graphs/contributors).

- [Vico](https://github.com/patrykandpatrick/vico) - beautiful charting library for Compose
- [Coil](https://coil-kt.github.io/coil/) - fast image loading for Kotlin
- [Material 3](https://m3.material.io/) - Google's latest design system
- [Montserrat](https://fonts.google.com/specimen/Montserrat) - typeface by Julieta Ulanovsky

---

<p align="center">
  Made with ☕ and Kotlin
</p>
