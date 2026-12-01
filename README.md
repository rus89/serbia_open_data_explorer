# Serbia Open Data Explorer

**Otvoreni podaci Srbije** is a Flutter app for searching Serbia’s open data catalog from a phone. Journalists, students and developers can find a dataset, see who published it and open the original files. The interface is in Serbian Latin script. [Browse the source catalog](https://data.gov.rs/sr/datasets/).

## Find a dataset you can use

Looking for price lists you can open in a spreadsheet? Search for `cenovnik` (price list), open **Filteri** and choose **CSV** under **Format**. Open a result to see its publisher, last update and available files. Tap a file to open it with your device’s browser or another compatible app.

You can also filter by organization, license or update frequency. The app reads catalog records from the portal as you browse, so an internet connection is required. Each publisher supplies its own files and update schedule.

## Run locally

Use a Flutter SDK that includes Dart 3.11 or a compatible later 3.x version. With an emulator running or a device connected, run these commands from the repository root.

```sh
flutter pub get
flutter run
```

## Explore the code

The [API client](lib/src/data/api/data_gov_rs_api_client.dart) reads datasets and filter options from the [data.gov.rs API](https://data.gov.rs/api/1/). [Riverpod providers](lib/src/data/providers/dataset_providers.dart) manage search and pagination. [GoRouter](lib/src/routing/app_router.dart) connects the [catalog and detail screens](lib/src/presentation/).

Run `flutter analyze` and `flutter test` to check a change. The API tests contact the live portal. See the [development guide](AGENTS.md) for Git hook setup or [open an issue](https://github.com/rus89/serbia_open_data_explorer/issues) to report a problem.
