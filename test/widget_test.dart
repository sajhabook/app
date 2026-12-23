import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:app/providers/providers.dart';
import 'package:app/widgets/sajhabook_app.dart';

void main() {
  testWidgets('App redirects to sign-in when unauthenticated', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      ProviderScope(
        overrides: <Override>[
          sharedPreferencesProvider.overrideWithValue(prefs),
        ],
        child: const SajhaBookApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('SajhaBook'), findsOneWidget);
    expect(find.text('Sign in'), findsOneWidget);
  });
}
