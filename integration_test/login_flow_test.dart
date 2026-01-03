import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:login_dashboard/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Login Flow', () {
    testWidgets('should show error message on failed login',
        (WidgetTester tester) async {
      app.main();
      await tester.pumpAndSettle();
      await Future.delayed(const Duration(seconds: 1));

      // Enter invalid credentials
      await tester.enterText(find.byType(TextFormField).at(0), 'invalid');
      await Future.delayed(const Duration(seconds: 1));
      await tester.enterText(find.byType(TextFormField).at(1), 'invalid');
      await Future.delayed(const Duration(seconds: 1));
      await tester.pumpAndSettle();

      // Tap the login button
      await tester.tap(find.byType(ElevatedButton));
      await tester.pumpAndSettle();
      await Future.delayed(const Duration(seconds: 1));


      // Verify that an error message is shown
      expect(find.text('Invalid username or password'), findsOneWidget);
      await Future.delayed(const Duration(seconds: 2));

    });

    testWidgets('should navigate to transaction history on account tap',
        (WidgetTester tester) async {
      app.main();
      await tester.pumpAndSettle();
      await Future.delayed(const Duration(seconds: 1));


      // Enter valid credentials
      await tester.enterText(find.byType(TextFormField).at(0), 'test');
      await Future.delayed(const Duration(seconds: 1));
      await tester.enterText(find.byType(TextFormField).at(1), 'test');
      await Future.delayed(const Duration(seconds: 1));
      await tester.pumpAndSettle();

      // Tap the login button
      await tester.tap(find.byType(ElevatedButton));
      await tester.pumpAndSettle();
      await Future.delayed(const Duration(seconds: 1));


      // Verify that the app navigates to the AccountOverviewScreen
      expect(find.text('Account Overview'), findsOneWidget);
      await Future.delayed(const Duration(seconds: 2));


      // Tap the first account
      await tester.tap(find.byType(ListTile).first);
      await tester.pumpAndSettle();
      await Future.delayed(const Duration(seconds: 1));


      // Verify that the app navigates to the TransactionHistoryScreen
      expect(find.text('Transaction History'), findsOneWidget);
      await Future.delayed(const Duration(seconds: 2));

    });
  });
}