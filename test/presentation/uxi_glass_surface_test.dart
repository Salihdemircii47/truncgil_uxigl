import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:truncgil_uxigl/truncgil_uxigl.dart';

void main() {
  Future<void> pumpSurface(
    WidgetTester tester, {
    required UxiPerformanceTier tier,
    bool highContrast = false,
  }) {
    return tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(extensions: [UxiThemeData(performanceTier: tier)]),
        home: MediaQuery(
          data: MediaQueryData(highContrast: highContrast),
          child: const UxiGlassSurface(child: Text('içerik')),
        ),
      ),
    );
  }

  final blur = find.descendant(
    of: find.byType(UxiGlassSurface),
    matching: find.byType(BackdropFilter),
  );

  testWidgets('high ve balanced blur çizer', (tester) async {
    for (final tier in [UxiPerformanceTier.high, UxiPerformanceTier.balanced]) {
      await pumpSurface(tester, tier: tier);
      await tester.pumpAndSettle();

      expect(blur, findsOneWidget);
      expect(find.text('içerik'), findsOneWidget);
    }
  });

  testWidgets('reduced blur çizmez', (tester) async {
    await pumpSurface(tester, tier: UxiPerformanceTier.reduced);

    expect(blur, findsNothing);
    expect(find.text('içerik'), findsOneWidget);
  });

  testWidgets('yüksek kontrast açıksa blur çizmez', (tester) async {
    await pumpSurface(
      tester,
      tier: UxiPerformanceTier.high,
      highContrast: true,
    );

    expect(blur, findsNothing);
  });
}
