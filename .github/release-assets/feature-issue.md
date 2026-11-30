# Summary

This fork update integrates the recurrent feedback, health-profile onboarding, automatic PK and model-backup patches on top of the analytics feature branch. The APK build is pinned to [`d0570ea`](https://github.com/amanfucci/CaffeineHealth/commit/d0570ea675e4e9ba5b8b79d5f86134d0975716ef). The [comparison with the previous release](https://github.com/amanfucci/CaffeineHealth/compare/2.6.0-29-nov-1...d0570ea675e4e9ba5b8b79d5f86134d0975716ef) shows the new changes.

## Features added in this update

### Repeated feedback and local learning

- Home accepts multiple timestamped questionnaires per day and shows the number saved that day. The old 256-observation limit is removed. The questionnaire can record perceived effect, alertness, headache, mood, jitteriness, sleep onset, sleep quality, latency, duration, recent alcohol, and medication changes. Optional fields can stay empty. An authorized, matching Health Connect sleep record can fill missing duration when feedback is saved.
- A local recurrent model uses separate readouts for subjective effect and sleep. It evaluates predictions chronologically, keeps the exposure-adaptation adjustment bounded, and falls back when it has insufficient evidence. Sleep learning groups reports by night and filters explicitly confounded nights. [Feedback and sleep model](https://github.com/amanfucci/CaffeineHealth/blob/d0570ea/docs/recurrent-feedback-and-sleep.md) · [Repeated feedback behavior](https://github.com/amanfucci/CaffeineHealth/blob/d0570ea/docs/model-backups.md)

### Health profile, onboarding and units

- Onboarding records weight, habitual intake, optional genetic and health context, and the opt-in for adaptive modelling. Settings exposes the estimated half-life and sleep reference as read-only values. The Coach daily ceiling remains in mg.
- The optional mg/kg presentation applies to the Home and Overview exposure charts, with mg/kg/day for intake averages. Doses remain stored in mg. Repeating onboarding preserves existing feedback. [Onboarding design](https://github.com/amanfucci/CaffeineHealth/blob/d0570ea/docs/health-profile-onboarding.md) · [Current model and unit handling](https://github.com/amanfucci/CaffeineHealth/blob/d0570ea/docs/automatic-pk-model.md)

### Automatic pharmacokinetic selection and sleep reference

- Exposure estimates start from a five-hour half-life. The selector considers three- to seven-hour candidates after at least 24 distinct dates with eligible effect ratings. A candidate must beat the five-hour estimate and simple baselines on later validation dates before it is adopted. Age and genetic metadata do not supply clearance multipliers. In specified health contexts the app retains the population starting estimate and suppresses Coach dose plans.
- The automatic sleep reference starts from a weight-scaled anchor and can tighten with eligible sleep feedback. The Home chart and bedtime card, Add forecasts, bedtime analytics, widgets and Coach use the shared reference. The estimates describe logged exposure and predicted subjective response. Clinical safety, measured clearance, and physiological tolerance have not been established for this model. [Automatic PK and sleep reference](https://github.com/amanfucci/CaffeineHealth/blob/d0570ea/docs/automatic-pk-model.md) · [Caffeine PK literature](https://doi.org/10.3389/fphar.2021.752826) · [Sleep meta-analysis](https://doi.org/10.1016/j.smrv.2023.101764) · [Repeated-use sleep study](https://doi.org/10.1038/s41598-021-84088-x)

### Legacy and model-inclusive backups

- **My Data** offers separate legacy v1 JSON and model-inclusive v2 import/export. Cloud backup continues to use v1. A v2 file stores the versioned checkpoint, selected prediction parameter and both trained readouts. The importer replays the history to verify the checkpoint before replacing records and retrains from the combined history on merge.
- Backup records are parsed before replacement and Room changes run in a transaction. Settings are written separately. The 10 MiB input limit remains. Backups are plaintext, and older clients may truncate extended feedback. [Backup format and restore semantics](https://github.com/amanfucci/CaffeineHealth/blob/d0570ea/docs/model-backups.md) · [Importer](https://github.com/amanfucci/CaffeineHealth/blob/d0570ea/app/src/main/java/com/uc/caffeine/data/BackupManager.kt)

## Features carried over from the analytics branch

- Daily, weekly and monthly intake charts with breakdowns by source. Unlogged dates count as zero for elapsed-calendar averages, and the average per logged day remains available.
- A shared Overview chart viewport and selection for intake, time above the experimental adaptation reference, and mean exposure. Home shows active exposure, adaptation and the sleep reference together, with elapsed-day statistics.
- Custom drink image changes propagate to historical entries by preset ID while retaining the recorded consumption details.
- The adaptive Coach forecasts exposure from logged intake and compares it with the daily ceiling and bedtime reference. The 12-hour comparison is descriptive. [Analytics branch changes](https://github.com/amanfucci/CaffeineHealth/compare/74d00b4...5bcff8c) · [Exposure adaptation](https://github.com/amanfucci/CaffeineHealth/blob/d0570ea/docs/exposure-tolerance.md) · [Coach forecast](https://github.com/amanfucci/CaffeineHealth/blob/d0570ea/docs/adaptive-exposure.md)

## Verification and AI usage

- Local Gradle run passed 341 FOSS and 401 Play unit tests, including deterministic checkpoint replay. GitHub Actions ran the FOSS unit tests and built the FOSS debug APK. On-device installation and backup restoration were not exercised. [Build APK run](https://github.com/amanfucci/CaffeineHealth/actions/runs/46322236083)
- ChatGPT assisted the earlier design and patch drafting. OpenAI Codex audited the checkout, applied the supplied patches, ran Android builds and tests, and prepared these notes. The prompts attached to the prerelease document the available project instructions and identify omissions.
