import 'package:flutter_test/flutter_test.dart';
import 'package:expense_tracker/device_storage.dart';
import 'package:expense_tracker/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('app restores from device storage', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final now = DateTime.now();
    await DeviceStorage().saveAppData({
      'expenses': [
        {
          'id': '1',
          'title': 'Lunch',
          'amount': 12.5,
          'category': 'Food',
          'date': now.toIso8601String(),
        },
      ],
      'monthlyBudget': 100,
      'isBudgetSet': true,
      'currencySymbol': '৳',
      'currencyCode': 'BDT',
      'categories': [],
      'selectedMonth': now.toIso8601String(),
    });

    await tester.pumpWidget(const SmartExpenseTracker());
    await tester.pumpAndSettle();

    expect(find.text('Expense Tracker'), findsOneWidget);
    expect(find.text('Lunch'), findsOneWidget);
  });
}
