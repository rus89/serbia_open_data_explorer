---
name: Journal for AI agents
description: They use it to remember the most important elements about the project, so they can recall it later.
---

# Agent Journal

- Each entry: `## YYYY-MM-DD — [Agent/session note]` followed by freeform notes.
- Read this at session start. Append entries; never delete existing ones.
- keep elements organized.

## 2026-02-23 — Website analysis (data.gov.rs/sr/datasets)

- Analysed https://data.gov.rs/sr/, /sr/datasets/, /sr/reuses/, and a dataset detail page to align app with portal and find useful additions.
- Findings: portal offers sort (reuses, followers, last modified, created), topic filter/themes, reuses section (72 items), „Otvoriti na portalu” (dataset.page), metrics (reuses, followers), posts/vesti, CSV export. API supports sort, topic filter, and has reuses + posts endpoints.
- Added doc/WEBSITE_ANALYSIS.md with concrete suggestions: add sort and optional topic filter in Phase 4; add „Otvoriti na portalu” link and reuses count on detail in Phase 5; optional later: reuses screen, posts, tags. Plan file was not edited per user request.
- Extended API_DISCOVERY.md with reuses and posts endpoints for future use.

## 2026-02-23 — Phase 6 data layer tests

- Confirmed data layer tests cover search (API: list+pagination, query, filters; providers: load, refetch on params, filters, page), getById (API: found + not-found throws; providers: exists + throws), and error handling.
- Added API client test: `searchDatasets throws when server returns non-200` using real API (baseUrl with nonexistent path yields 404). Error handling now covers both getDatasetById (non-existent id) and searchDatasets (HTTP error).
- All tests use real API; no mocks. `flutter test test/src/data/` and `flutter analyze` pass.

## 2026-02-24 — Home screen extraction and plan sync

- Refactored routing: home UI (search, filters, list, tiles) moved from `app_router.dart` into `lib/src/presentation/home_screen.dart`. Router file now only configures GoRouter and ShellRoute; `HomeScreen` is the public widget used for the home route. Behavior unchanged; `flutter analyze` and full test suite pass.
- Updated implementation plan: “Current state” reflects actual codebase (Phases 1–6 done, real deps), “Suggested directory layout” renamed to “as-built” and updated (presentation/home_screen.dart, theme, filter_options, resource). Dependencies section aligned with pubspec (no riverpod_annotation/riverpod_generator). Marked todo “Analyze this initial plan with the execution and implementation” as completed.

## 2026-12-01 — Shared agent tools

The Git task checker and both shared skills travel with the app so a standalone checkout can use them. Each skill has one source under `.agents/skills/` and a local Claude discovery link.


## 2026-12-02 — Government source disclosure

- About loads its exact independence disclaimer and official source action from
  `assets/government_sources.json`; `aso/sr-full-description.txt` repeats the
  disclaimer in the first paragraph and puts each official source URL on its own
  line. Existing information and support/dataset resource destinations remain.
- The reachable navigation regression pins expected copy and URL independently
  of the manifest so deleting both the manifest source and listing source cannot
  silently remove the disclosure.
- Android debug/release validation runs locally; government availability checks
  belong before Play submission via the companion `scripts/aso check-sources`.
  Public full-description readback is required after an authorized publication.
- Existing Flutter harness and hooks are sufficient; no dependency, hook, MCP
  server or reference bundle was added. No Play publication was requested.
- Explorer remains unpublished: its Serbian description is an internal draft.
  The portal operator is confirmed by the official IT/eGovernment Office page
  https://www.ite.gov.rs/tekst/10272/portal-otvorenih-podataka.php . The catalog
  source is intentionally stable while each dataset retains its own publisher,
  portal and resource links.
- Verification: `flutter analyze --no-pub` is clean and `flutter test --no-pub`
  passes 23 tests, including `test/government_disclosure_test.dart`. Live
  `aso check-sources` passed on 2026-12-02. Listing publication is unverified.
- Android debug APK rebuilt through `checkGovernmentDisclosure` (both offline
  tests passed) and replace-installed on emulator-5560. Actual About shows the
  exact disclaimer and official catalog action; resumed activity is
  `com.serbiaOpenData.openDataExplorer/.MainActivity`. App left open for review.
- The existing transitive lockfile was preserved after required dependency setup;
  this disclosure change adds no package dependency.

## 2026-12-02 — Project Dart and Flutter MCP

The repository registers the SDK’s Dart MCP server for supported agents so a
trusted clone can use live Flutter inspection. The Explorer pilot attached to
a running Android debug app and the server returned the visible widget tree
and a controlled Flutter runtime error.

Explorer also has an opt-in Codex configuration for Google Developer
Knowledge. Its dedicated Cloud project returned official Flutter references
for a documentation search through the remote MCP server. Credentials live
in local secret storage and project configuration reads the key from the
agent’s environment.

## 2026-12-02 — Remove unused agent integration

Removed the requested unused agent configuration from the repository.
The existing harness and normal Git checks remain sufficient for this
configuration-only removal; app code and dependencies are unchanged.
