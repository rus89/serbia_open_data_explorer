// ABOUTME: Reaches About through the real navigation and verifies government disclosure.
// ABOUTME: Pins the official catalog source and exercises its external launch action.

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:serbia_open_data_explorer/main.dart';
import 'package:serbia_open_data_explorer/src/data/api/data_gov_rs_api_client.dart';
import 'package:serbia_open_data_explorer/src/data/models/dataset.dart';
import 'package:serbia_open_data_explorer/src/data/models/filter_options.dart';
import 'package:serbia_open_data_explorer/src/data/models/resource.dart';
import 'package:serbia_open_data_explorer/src/data/providers/dataset_providers.dart';

const String _flowTestId = 'flow-test-dataset-id';
const String _flowTestTitle = 'Flow test dataset title';

final Dataset _flowTestDataset = Dataset(
  id: _flowTestId,
  title: _flowTestTitle,
  description: 'Description for flow test.',
  organization: DatasetOrganization(id: 'org-1', name: 'Test org'),
  frequency: 'godišnje',
  resources: [
    DatasetResource(
      id: 'res-1',
      title: 'Preuzmi CSV',
      url: 'https://data.gov.rs/resource/1.csv',
      format: 'CSV',
    ),
  ],
);

final DatasetListResponse _flowTestListResponse = DatasetListResponse(
  data: [_flowTestDataset],
  page: 1,
  pageSize: 20,
  total: 1,
);

class _FakeDataGovRsApiClient implements DataGovRsApiClient {
  _FakeDataGovRsApiClient({required this.baseUrl});

  @override
  final String baseUrl;

  @override
  Future<DatasetListResponse> searchDatasets({
    String? query,
    String? organization,
    String? license,
    String? frequency,
    String? format,
    int? page,
    int? limit,
  }) async => _flowTestListResponse;

  @override
  Future<Dataset> getDatasetById(String id) async {
    if (id == _flowTestId) return _flowTestDataset;
    throw Exception('Not found: $id');
  }

  @override
  Future<List<LicenseOption>> getLicenses() async => [];

  @override
  Future<List<FrequencyOption>> getFrequencies() async => [];

  @override
  Future<List<OrganizationOption>> getOrganizations({
    int pageSize = 200,
  }) async => [];
}

void main() {
  testWidgets(
    'About navigation shows bundled disclaimer and opens catalog source',
    (tester) async {
      const expectedDisclaimer =
          'Ova aplikacija ne predstavlja nijedan državni organ.';
      const expectedUrl = 'https://data.gov.rs/sr/datasets/';
      const expectedLabel =
          'Kancelarija za informacione tehnologije i elektronsku upravu — katalog Portala otvorenih podataka';
      final calls = <MethodCall>[];
      const channel = MethodChannel('plugins.flutter.io/url_launcher');
      final messenger =
          TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
      messenger.setMockMethodCallHandler(channel, (call) async {
        calls.add(call);
        return true;
      });
      addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            dataGovRsApiClientProvider.overrideWithValue(
              _FakeDataGovRsApiClient(baseUrl: 'https://data.gov.rs/api/1/'),
            ),
          ],
          child: const SerbiaOpenDataExplorerApp(),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('O Aplikaciji'));
      await tester.pumpAndSettle();
      final disclaimer = find.text(expectedDisclaimer);
      await tester.ensureVisible(disclaimer);
      expect(disclaimer, findsOneWidget);
      final link = find.text(expectedLabel);
      await tester.ensureVisible(link);
      await tester.tap(link);
      await tester.pumpAndSettle();
      expect(
        calls.any(
          (call) =>
              (call.arguments as Map<dynamic, dynamic>)['url'] == expectedUrl,
        ),
        isTrue,
      );
      expect(tester.takeException(), isNull);
    },
  );
}
