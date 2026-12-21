import 'package:flutter_test/flutter_test.dart';
import 'package:expense_tracker/device_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('saves and loads app data from device storage', () async {
    SharedPreferences.setMockInitialValues({});
    final storage = DeviceStorage();

    await storage.saveAppData({
      'expenses': [
        {
          'id': '1',
          'title': 'Lunch',
          'amount': 12.5,
          'category': 'Food',
          'date': '2026-12-21T00:00:00.000',
        },
      ],
      'monthlyBudget': 100,
    });

    final loaded = await storage.loadAppData();

    expect(loaded, isNotNull);
    expect(loaded!['monthlyBudget'], 100);
    expect(loaded['expenses'], isA<List<dynamic>>());
  });

  test('saves and loads theme preference', () async {
    SharedPreferences.setMockInitialValues({});
    final storage = DeviceStorage();

    await storage.saveDarkMode(true);

    expect(await storage.loadDarkMode(), isTrue);
  });
}
