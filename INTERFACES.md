# Interfaces and compatibility

These specifications refer to the current feature line unless otherwise marked. Check [STATE.md](STATE.md) before relying on them on another branch.

## Repositories, tools and distribution

- [Fork](https://github.com/amanfucci/CaffeineHealth) owns feature development and debug previews. [Upstream](https://github.com/ohuc/CaffeineHealth) owns its release channels and upstream issue/PR threads. It is the Git ancestor, with no runtime dependency on its repository.
- Android application ID `com.uc.caffeine`, min SDK 31, target SDK 36, compile SDK 37 in the audited build. Gradle wrapper 9.6.0 and Java 21 in fork CI. Check the version catalog and plugin configuration when switching branches. App build produces `app/build/outputs/apk/foss/debug/app-foss-debug.apk` and the fork's CI uploads artifact `CaffeineHealth-APK`. [Gradle config](https://github.com/amanfucci/CaffeineHealth/blob/78e446e/app/build.gradle.kts) · [Build workflow](https://github.com/amanfucci/CaffeineHealth/blob/78e446e/.github/workflows/build-apk.yml)
- FOSS and Play share an application ID and support different distribution integrations. Play-specific cloud backup uses Google Drive app data and legacy v1. The production verifier checks a signed `app-release.apk` against a clean FOSS release rebuild. Store distribution and debug previews have different signing/provenance requirements. Android update compatibility depends on identity, signing lineage and version policy. [Android signing](https://developer.android.com/studio/publish/app-signing) · [Production workflow](https://github.com/amanfucci/CaffeineHealth/blob/78e446e/.github/workflows/verify-reproducible-build.yml)
- Compose/Navigation 3, Room, Preferences DataStore, Vico, Coil and WorkManager are wired through Gradle. Health Connect is optional. Its granted sleep data can fill a matching sleep duration when feedback is saved and the user leaves that field blank. Account integrations and device health data require their normal authorization.

## Data and model inputs

- Room stores consumption entries, presets and serving units. `presetItemId` provides the stable history-image linkage. User preferences live in DataStore. Daily-backup state uses a separate device-local store excluded from exported user settings and Android's allowed settings backups.
- Core input is logged caffeine in mg, time, duration and per-entry absorption parameters, plus profile settings and optional timestamped feedback. The model consumes causal history and produces estimated active exposure, adaptation, and a distinct sleep reference. Optional mg/kg and mg/kg/day convert selected charts. Duration quantities remain hours or h/day. A fixed historical checkpoint includes the replay cutoff and zone. [Current model contract](https://github.com/amanfucci/CaffeineHealth/blob/78e446e/docs/automatic-pk-model.md)

## Backup contract

| Surface | Input and output |
| --- | --- |
| Manual backup | UTF-8 JSON with integer `version`, `exportedAt` and ordinary payloads including `consumptionLog`, `settings` and `customDrinks`. The My Data actions enforce format selection. Existing older v1 files supply defaults for missing newer fields. Older binaries may discard fields or truncate feedback when re-exporting. |
| Model-inclusive v2 | V1-style data plus required `trainedModel` checkpoint for algorithm `pk-reservoir-v1` and optional `customDrinkImages` mapping image references to Base64. Includes effect and sleep model state and validation data. Image bytes, model and history share the input size limit of 10 MiB. V2 export also enforces that limit. JSON contains sensitive data in plaintext. |
| Restore | `BackupManager.restoreBackup(json, mode)` accepts `MERGE` or `REPLACE`. V2 validates matching replay inputs, supported algorithm, cutoff, zone and payload before destructive Room writes. Writes in Room are transactional. Preferences are updated separately. Merge learns from combined history and keeps matching local records. Imported images become private local files with rewritten references. |
| Automatic local backup | Opt-in WorkManager work on a periodic 24-hour schedule subject to Android deferral. Default uses MediaStore Downloads under `CaffeineHealth Backups`. A selected writable tree uses `ACTION_OPEN_DOCUMENT_TREE` with persisted URI permissions and requires create, rename and delete operations. Only recognized completed backups for the applicable destination namespace are retained or pruned, up to seven after a successful rotation. Files remain when opting out or switching folders. |

[Backup source](https://github.com/amanfucci/CaffeineHealth/blob/78e446e/app/src/main/java/com/uc/caffeine/data/BackupManager.kt) · [Detailed backup behavior](https://github.com/amanfucci/CaffeineHealth/blob/78e446e/docs/model-backups.md) · [Android document operations](https://developer.android.com/reference/android/provider/DocumentsContract)

## External automation

Enable **Settings → Connections & data → Automation** subject to the edition's feature access. Send explicit broadcast action `com.uc.caffeine.action.LOG_DRINK` to package `com.uc.caffeine`. Supply `drink_id` or `drink_name`, with optional `unit`, `quantity`, `caffeine_mg`, `timestamp` and `duration_minutes`. An unknown catalog drink needs an explicit caffeine amount. Timestamp accepts epoch seconds or milliseconds. Use the parser and tests as the authority for validation, defaults and precedence. [Automation parser](https://github.com/amanfucci/CaffeineHealth/blob/78e446e/app/src/main/java/com/uc/caffeine/automation/LogDrinkRequest.kt) · [README example](https://github.com/amanfucci/CaffeineHealth/blob/78e446e/README.md#-automation-tasker-nfc-tags)
