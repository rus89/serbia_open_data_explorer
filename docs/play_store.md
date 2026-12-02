# Store listing (Play Console)

Explorer is an unpublished internal app. `aso/sr-full-description.txt` is an
internal Serbian draft, not evidence of a public Play listing. No Play publication
is authorized by source-disclosure work. The pre-edit commit is
`36effb18a32656b086fc0fd6d8cf69a5ae54ae6a`.

The app browses the dynamic catalog at `https://data.gov.rs/api/1/`.
`assets/government_sources.json` therefore points to the official catalog
information page (`https://data.gov.rs/sr/datasets/`), with its operator named in
the label. Individual dataset publishers, portal pages and resource download
links remain on the dataset detail screen. The About disclaimer and source link
come from the manifest. The draft repeats the exact disclaimer sentence in its
first paragraph and puts each manifest source URL on its own line.

## Local checks

Android debug, profile and release prebuild validation is offline: it validates the source
manifest, full description, registered asset and the focused reachable About
widget test. It makes no government or Play network requests.

```sh
flutter test --no-pub test/government_disclosure_test.dart
flutter analyze --no-pub
flutter test --no-pub
```

The full suite includes real data.gov.rs API tests and needs network access;
the focused disclosure test uses local app-flow fixtures and bundled assets.

## Before any future Play submission

From the companion `serbia-open-data-website` checkout:

```sh
./scripts/aso check-sources explorer --app-dir /path/to/app
```

This verifies current source availability, not semantic relevance. Confirm the
catalog operator and the app's dataset provenance separately. Review the exact
full-description copy and sources whenever the app's data access changes.

If the app is later published, add its package/listing configuration to the
shared checker, record a dated Play Console baseline, and run `verify-live` with
`--locale sr --country RS --fields full_description` after an authorized listing
publication. A local pass, pending review or unavailable public readback must
never be reported as published compliance.

The Gradle task `checkGovernmentDisclosure` is attached to `preBuild` and always
runs `test/android_listing_disclosure_test.dart` plus
`test/government_disclosure_test.dart` for debug, profile and release builds.
