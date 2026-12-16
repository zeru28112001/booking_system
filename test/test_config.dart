import 'package:flutter_test/flutter_test.dart';

/// Configuration shared by all test suites.
///
/// Unit tests run offline with `flutter test`.
/// The API/repository/provider tests are integration tests: they expect a
/// running backend with seed data at http://localhost:5001/api/v1.
/// Enable them explicitly with:
///
///   flutter test --dart-define=INTEGRATION_TESTS=true
const bool runIntegrationTests = bool.fromEnvironment(
  'INTEGRATION_TESTS',
  defaultValue: false,
);

const String integrationTestSkipReason =
    'Requires a running backend with seed data. '
    'Run with: flutter test --dart-define=INTEGRATION_TESTS=true';

/// Use this instead of [test] for tests that need the live API.
void integrationTest(String description, dynamic Function() body) {
  test(
    description,
    body,
    skip: runIntegrationTests ? false : integrationTestSkipReason,
  );
}
