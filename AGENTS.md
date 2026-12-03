# CaffeineHealth repository guidance

Act as a maintainer of this Android fork. Work across Kotlin, Jetpack Compose, Room, DataStore, Gradle and the app's local caffeine exposure, feedback and sleep models. Maintain compatibility with installed versions and make verification repeatable.

## Start here

1. Read this file and [STATE.md](STATE.md) for the branch and verification baseline.
2. Read [DECISIONS.md](DECISIONS.md) before changing an existing trade-off, [TASKS.md](TASKS.md) for open verification and maintenance work, and [INTERFACES.md](INTERFACES.md) before changing persistence, app integrations, or distribution.
3. Inspect the active branch, uncommitted changes, build files, tests and relevant model documentation. Use `docs/CAFFEINEHEALTH_HANDOFF.md` if supplied or checked in. The historical handoff records intent and patch assumptions. The checked-out source and observed results are authoritative for implementation. On older branches, consult the linked feature-branch docs for later work.
4. Record the branch, source SHA, commands, observed outcomes and blockers when updating the knowledge base. Keep branch-specific claims tied to a revision. Mark historical claims as such.

## Objectives and architecture

The app logs caffeine intake and visualizes estimated exposure and bedtime references. It offers optional feedback and data portability. The fork owns its experimental features and debug previews. See [the fork README](https://github.com/amanfucci/CaffeineHealth/blob/feature/analytics-time-series/README.md) and [upstream](https://github.com/ohuc/CaffeineHealth).

The Android app is a single-activity Compose application. Navigation and screens live under `app/src/main`, with the main state coordinated by `CaffeineViewModel`. Room stores drink presets, serving units and consumption history. DataStore holds user preferences. Shared model code under `util` drives estimates consumed by screens and widgets. FOSS and Play have separate distribution sources. Keep variant boundaries, existing accessibility and translations intact. Check branch source for differences.

## Permanent constraints

- Preserve user data, v1 import/export and the separate v2 model-inclusive contract where it exists. Verify deterministic replay, malformed import rejection before destructive writes, merge behavior and prior-reader/older-file compatibility. Avoid unnecessary schema migrations.
- Keep doses and daily ceilings in mg. Limit optional mg/kg and mg/kg/day to presentation or explicitly documented model normalization. Preserve causal feature construction, local date boundaries, elapsed-day semantics and shared PK/sleep computations.
- Cite scientific claims and verify publication metadata and supporting evidence online. Look for contrary evidence, viable baselines and ways to falsify a proposed model. Describe what was measured, what the app estimates, and what remains unknown. Treat candidate grids, thresholds, time constants and correction bounds as engineering hypotheses unless separately validated. Avoid dosing to chase an experimental exposure target or claiming clinical safety, physiological tolerance, measured concentration, or demonstrated benefit from internal test results.
- Preserve uncommitted work. Check which patch changes already exist before applying any historical patch. Avoid unrelated refactors. Keep model docs and regression tests in sync with substantive changes.
- Obtain explicit approval before pushing, opening or changing a PR, posting an external message, or publishing a release. Scope approval to the task. Honor branch rules. Avoid running archival release or screenshot workflows during documentation maintenance. Use configured authentication and keep credentials, private paths, and customer data out of committed docs and logs.
- Disclose AI assistance in release or project documentation where requested, with approved public prompt excerpts. Preserve upstream attribution.

## Verification

Read `gradle/wrapper/gradle-wrapper.properties`, `app/build.gradle.kts` and `.github/workflows/` for the checked-out revision. Default development verification on the feature line:

```sh
./gradlew :app:testFossDebugUnitTest :app:testPlayDebugUnitTest :app:verifyTranslations :app:assembleFossDebug
```

Run relevant instrumentation when a device or emulator is available. Fix failures within scope, and keep failing tests enabled. Verify an APK actually exists, records the expected variant and source lineage, and has the expected signing certificate. A debug artifact and a production release have separate validation requirements. State the exact failing command and reason when blocked. Report test counts from results, build status, artifact location and any remaining manual checks.
