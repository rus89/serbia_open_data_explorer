# Serbia Open Data Explorer

## Working with Milan

- Lead with the result or next action. Limit lists to five items, number multi-step work, and report progress during longer tasks. Use concrete time estimates when needed. Distinguish what you verified from what remains uncertain.
- Carry clear requests through their necessary follow-ups. Resolve routine, reversible choices yourself. Ask one focused question when the answer changes the outcome. Discuss major rewrites, breaking changes and new dependencies first. Confirm destructive actions.
- Run `scripts/git-check.sh start` before editing to inspect the branch, worktree and staged changes. Preserve existing work and keep task changes on a task branch. Follow local conventions, investigate the cause of bugs, and make the smallest effective change.
- Run the applicable checks and report what passed. Commit the task changes, run Git hooks normally, merge through the repository’s usual process and run `scripts/git-check.sh finish <commit-id>` to verify the merged commit on freshly fetched `origin/main`.
- Ask delegated agents to read this repository’s `AGENTS.md`. Reuse the existing harness. Superpowers and ECC are opt-in references. Ask Milan before adding hooks, MCP servers or installers.

## Git hooks

From the app root, run `flutter pub get` and enable the tracked hook once per clone with `git config --local core.hooksPath .githooks`. If you already use a custom hooks directory, integrate [.githooks/pre-commit](.githooks/pre-commit) with it before switching. Run `git hook run pre-commit` to verify setup.

Every commit checks staged Dart formatting without changing the index or working files, then runs `flutter analyze --no-pub` and `flutter test --no-pub` on the working tree. Run `flutter pub get` again after dependency changes. Claude’s project hooks use Node.js and jq. They check Git hook setup at startup, format edited Dart files, and run an individual matching unit or widget test when present. Submitting a prompt starts no Flutter commands. Keep machine-specific Claude hooks and permissions in `.claude/settings.local.json`. Run `./scripts/test-hooks.sh` when changing hook behavior.

## Dart and Flutter MCP

Use the project’s `dart` MCP server in a trusted checkout. Put the Dart executable from your Flutter SDK on the agent’s PATH and open a new agent session after checkout. To inspect a running debug app, use `flutter --print-dtd run -d <device-id>` or `flutter --print-dtd attach -d <device-id> --app-id <package-id>`. Connect MCP to the Dart Tooling Daemon URI printed by Flutter. Use the MCP tools for live widget trees and runtime errors.

### Google Developer Knowledge pilot

For official Flutter and Android documentation, set `GOOGLE_DEVELOPER_KNOWLEDGE_API_KEY` locally using a key restricted to the Developer Knowledge API. Start a trusted Explorer session with `codex -c 'mcp_servers.google-developer-knowledge.enabled=true'`. The pilot is opt-in per session.

## Agent skills

- After each app change, follow [Android emulator review](.agents/skills/android-emulator-review/SKILL.md) to rebuild, open the changed screen on a visible emulator, verify it is in the foreground and leave it running for Milan. Use a separate emulator per changed app when available.
- When reviewing supplied findings, use [Review findings](.agents/skills/review-findings/SKILL.md) to check each claim against the code and report the evidence.

## App and feature workflow

The app searches the public dataset catalog at `https://data.gov.rs/api/1/`. Show user-facing text in Serbian Latin. Use Riverpod for state management and GoRouter for navigation. See the [README](README.md) for setup, API endpoints and the app structure.

Before implementing a feature, read the [implementation plan](.cursor/plans/serbia_open_data_explorer_implementation_483c036c.plan.md) for the current phase and tasks. Follow the [Flutter conventions](.cursor/skills/flutter-developer/SKILL.md). Plan the feature, implement the API and models first, integrate the Flutter UI and navigation, and have QA cover both layers before merging. When delegating, use the backend, frontend and QA roles for those responsibilities.

## Project development conventions

- Start features and bug fixes with a failing test, implement the smallest passing change, then refactor with tests green. Exercise real behavior and capture expected error output in tests. Keep failing tests in place while investigating them.
- Use domain names and the surrounding code style. Begin handwritten code files with two `ABOUTME:` comment lines explaining their purpose. Preserve accurate comments and use the formatter for whitespace changes. Get Milan’s approval before adding backward-compatibility behavior.
- Read [JOURNAL.md](JOURNAL.md) for relevant decisions at the start of work. Append durable findings and their rationale. Use the agent’s task list to track open work and confirm with Milan before dropping a task.

## Running and testing

Run `flutter pub get` to set up and `flutter run` to launch. Run `flutter analyze` and `flutter test` to verify. Merge after the tests pass.

- End-to-end coverage uses the real data.gov.rs API, without fakes or provider overrides. The API client tests need network access.
- App flow tests may use a fake API client. Tag those tests `integration`. Use `flutter test --tags=integration` to select that group. `flutter test --exclude-tags=integration` skips the tagged group and still includes real API tests.
- Widget and unit tests may use provider overrides or fixed data to assert actual UI or logic behavior.

## Government source disclosures

`assets/government_sources.json` is the single source for the exact Serbian
independence disclaimer and official source labels/links shown in About.
Register the asset in `pubspec.yaml` and keep `aso/sr-full-description.txt` aligned:
the exact sentence must appear in the first paragraph and each source URL must
occupy its own line. Keep publishers identifiable and preserve dataset/resource
links. Run `flutter test --no-pub test/government_disclosure_test.dart` to exercise
the reachable About screen and its link action; the expected source is pinned in
the test independently of the manifest.

Android debug, profile and release prebuild checks validate these bundled files and the
focused widget test locally, without source availability or Play network requests.
Do not remove a government source without reviewing the data used by the app.
Before Play submission, use the companion website checkout's `scripts/aso
check-sources` against the actual app worktree. See the store listing workflow in
`docs/play_store.md` for the command and public readback requirements.

The Gradle task `checkGovernmentDisclosure` is attached to `preBuild` and always
runs `test/android_listing_disclosure_test.dart` plus
`test/government_disclosure_test.dart` for debug, profile and release builds.
