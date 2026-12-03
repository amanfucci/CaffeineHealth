# Repository state

## Integration baseline

- The default branch integrates [analytics-time-series](https://github.com/amanfucci/CaffeineHealth/commit/30799a8227186a583806cf17b423a9e5fba0f2cf) and [model-backup-integration](https://github.com/amanfucci/CaffeineHealth/commit/b4421005ab1bcc8f0cba3ee49c69dddcc45a450e), preserving the analytics branch’s later app and backup implementation. The release tag at [0b39db0](https://github.com/amanfucci/CaffeineHealth/commit/0b39db0de3f6862f10ee1f8ec7a49aec48d6a04d) established the historical preview baseline.
- GitHub Actions screenshot and release-upload branches contain historical helper workflows. They are kept separate from the app integration. Check the current commit with `git rev-parse HEAD`. Historical tests below apply to the named snapshots.

## How to interpret this snapshot

**Verified** means backed by the named source, GitHub metadata, test/build record, or screenshot. **Implemented** means present in source. **Unverified** means the relevant behavior still needs execution or evidence. **Hypothesis** marks a model assumption or suspected defect that warrants a distinguishing test. Scope all statements to their specified revision.

## Repository and milestones

- The associated repository is [amanfucci/CaffeineHealth](https://github.com/amanfucci/CaffeineHealth), a divergent fork of [ohuc/CaffeineHealth](https://github.com/ohuc/CaffeineHealth). `master` is the default branch. The feature branches record development history. [Upstream comparison](https://github.com/ohuc/CaffeineHealth/compare/master...amanfucci:feature/analytics-time-series)
- `bf3046f`, `4b0bd2e`, `18b1491` and `5bcff8c` introduced time series, history image updates, and experimental exposure/adaptation UI. `d0570ea` integrated recurrent feedback, automatic PK, profile controls and model-inclusive backup. `5faf836` added rotating daily backups and portable images. `eff8f26` kept daily-backup opt-in out of device transfer. `0b39db0` separated v1/v2 sections and added a local folder picker. `78e446e` revised the fork README with emulator screenshots. `77c2380` added the fork pointer to default `master`. [Feature-line history](https://github.com/amanfucci/CaffeineHealth/commits/feature/analytics-time-series/)
- Upstream [PR #69](https://github.com/ohuc/CaffeineHealth/pull/69) closed without merging. [Issue #70](https://github.com/ohuc/CaffeineHealth/issues/70) and [issue #71](https://github.com/ohuc/CaffeineHealth/issues/71) were open at inventory time and contain implementation updates. The fork release and issue history do not establish upstream adoption.

## Implemented on the feature line at 78e446e

- Day, week and month intake charts, source breakdowns, calendar and logged-day averages, and optional exposure/adaptation analytics. Home compares estimated active caffeine, adaptation and the bedtime reference.
- Stable preset IDs update matching history images while preserving logged consumption details. Optional timestamped feedback supports multiple observations per day. Separate local effect and sleep readouts share the exposure estimate. Automatic PK selection uses chronological validation and a fallback. Profile supports weight, habitual intake and optional chart normalization.
- Legacy v1 JSON remains available through the legacy actions and Play cloud backup. V2 stores a verifiable model checkpoint and available app-owned custom drink images. The active v2 backup destination is device-local, opt-in and selectable, with seven completed automatic copies retained by the app. [Feature and evidence index](https://github.com/amanfucci/CaffeineHealth/blob/78e446e/README.md)

## Verification and limits

- **Verified for `0b39db0`:** the historical local Gradle invocation ran `:app:test :app:assembleFossDebug :app:verifyTranslations`. 348 FOSS and 408 Play unit tests passed with no failures or skips. [FOSS CI for the preview](https://github.com/amanfucci/CaffeineHealth/actions/runs/46377344042) and [FOSS CI after the README update](https://github.com/amanfucci/CaffeineHealth/actions/runs/47119031928) passed. These results belong to the named commits.
- **Verified preview:** [backup folders prerelease](https://github.com/amanfucci/CaffeineHealth/releases/tag/2.6.0-30-nov-backup-folders) is tagged at `0b39db0`. The public FOSS debug APK matched the CI artifact. SHA-256 `284cf338835626bc3201a4b12647269d3d705e470b432ecc6f7496cd7c9483c7`. Its certificate differs from the preceding daily-backup preview. [Production verifier](https://github.com/amanfucci/CaffeineHealth/actions/runs/46378036265) failed at the expected production asset `app-release.apk`.
- **Verified UI on an Android 12 emulator running that APK:** Home, populated intake analytics, feedback dialog, My Data sections, and launch of the Android folder picker. Screenshots use example data. The gallery does not establish a successful folder grant, a scheduled backup, retention on storage, or a full restore. [Capture run](https://github.com/amanfucci/CaffeineHealth/actions/runs/47068735539) · [Home and feedback recapture](https://github.com/amanfucci/CaffeineHealth/actions/runs/47118399290).
- **Known instrumentation blocker on the preview source:** `:app:compileFossDebugAndroidTestKotlin` failed at stale `dynamicColor` named arguments, missing onboarding `progress` parameters, and a non-exhaustive onboarding destination `when`. The same failures were reproduced on the earlier `d0570ea` baseline. [Instrumented backup tests](https://github.com/amanfucci/CaffeineHealth/blob/78e446e/app/src/androidTest/java/com/uc/caffeine/data/TrainedModelBackupTest.kt) cover legacy/model round trips, checkpoint tampering and image restoration in source. A passing device run is unverified.
- **Unverified:** on-device folder grants, periodic writes across process restart, and full v1/v2 backup/restore with image and model parity. No independent prospective or clinical validation of the experimental models is established.
