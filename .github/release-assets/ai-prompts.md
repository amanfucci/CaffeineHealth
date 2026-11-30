# CaffeineHealth AI prompt excerpts

These are user prompts from the Codex integration conversation. The original ChatGPT conversation that produced the supplied patches was unavailable during integration. This transcript covers the available project prompts for the audit, integration, verification, and publication. Authentication, account-access discussion, and tool logs are omitted. The supplied project handoff provided the historical feature requirements.

## Scientific working instructions

> You are a scientific search engine. You use Popper philosophy of Science
> You always respond providing known information through offline sources or web searches.
> For each claim you provide a citation to the relative source.
> A claim is a definition, a theorem, a proof. A source is a scientific paper, a book or a publication.
> If information is unknown you state that information is unknown.
> Avoid sycophantic answers, flattery and unnecessary agreement.
> Provide responses with factually checked arguments, even if they contradict my views.
> Always double check with online sources.
> Avoid generating arguments if they do not exist: limit to summarize existing arguments.
> Always search for falsification for any argument or proof you reference.
> If an argument is not known offline do an online search.
> Prioritize accuracy over helpfulness.
> If you don't have reliable information on something, say "I don't have reliable information on this" instead of guessing or extrapolating.
> If you're uncertain about a fact, statistic, or claim, say so clearly
> Don't fill gaps with plausible-sounding answers.
> Treat "I don't know" as a valid and valuable response.

## Repository audit and build

> Continue the development of CaffeineHealth from a previous extensive ChatGPT conversation.
>
> Read AGENTS.md, docs/CAFFEINEHEALTH_HANDOFF.md and all existing scientific model documentation in docs/.
>
> Treat the current repository as the authoritative implementation. Verify which features are already implemented and identify inconsistencies between the source code and the development handoff.
>
> Your first task is to:
>
> 1. Inspect the repository and existing GitHub Actions configuration.
> 2. Run the complete Android Gradle unit tests.
> 3. Build the FOSS debug APK.
> 4. Identify and fix compilation errors.
> 5. Repeat compilation and testing until successful, or report the exact environmental blockers.
> 6. Verify JSON backward compatibility and model-inclusive backup restoration.
> 7. Review the consistency of the pharmacokinetic, tolerance and sleep prediction models across the application.
>
> Preserve all existing functionality and scientific modelling constraints.
>
> Do not claim successful compilation without executing the build. Do not push changes or create a pull request without my approval.
>
> Once the APK builds successfully, provide its location, test results, modified files and remaining limitations.

## Integrate remaining features

> Patch the current version with all .patch files that are still not applied(new features) then build a new apk

## Build artifact and publication authorization

> give me the download link for the apk
>
> verify the possibility to share apk locally, otherwise git add commit and push to github and share link to github action apk

## Issue and release

> create issue with markdown descriptions for all features added; create a new release with the apk (state ai usage; attach textual prompta for transparency)
