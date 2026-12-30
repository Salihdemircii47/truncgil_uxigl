import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:truncgil_uxigl/truncgil_uxigl.dart';

class _RoundPreset extends UxiDefaultThemePreset {
  const _RoundPreset();

  @override
  UxiRadiusTokens get radius => const UxiRadiusTokens(md: 20);
}

void main() {
  testWidgets('context.uxi temadaki token\'ları okur', (tester) async {
    late UxiThemeData uxi;
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(
          extensions: [UxiThemeData.fromPreset(const _RoundPreset())],
        ),
        home: Builder(
          builder: (context) {
            uxi = context.uxi;
            return const SizedBox();
          },
        ),
      ),
    );

    expect(uxi.radius.md, 20);
  });

  testWidgets('tema eklenmemişse varsayılan token\'lar döner', (tester) async {
    late UxiThemeData uxi;
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) {
            uxi = context.uxi;
            return const SizedBox();
          },
        ),
      ),
    );

    expect(uxi, const UxiThemeData());
  });

  testWidgets('mod değişince widget yeniden çizilir', (tester) async {
    final controller = UxiThemeController(
      storage: InMemoryUxiThemeStorage(),
      registry: UxiThemePresetRegistry(
        fallback: const UxiDefaultThemePreset(),
      ),
    );
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      UxiThemeProvider(
        controller: controller,
        child: Builder(
          builder: (context) => Text(
            UxiThemeProvider.of(context).settings.mode.name,
            textDirection: TextDirection.ltr,
          ),
        ),
      ),
    );
    expect(find.text('system'), findsOneWidget);

    await controller.setMode(UxiThemeMode.dark);
    await tester.pump();

    expect(find.text('dark'), findsOneWidget);
  });

  testWidgets('provider yoksa açıklayıcı hata verir', (tester) async {
    await tester.pumpWidget(
      Builder(
        builder: (context) {
          UxiThemeProvider.of(context);
          return const SizedBox();
        },
      ),
    );

    expect(tester.takeException(), isFlutterError);
  });

  test('modlar Material karşılığına çevrilir', () {
    expect(UxiThemeMode.light.material, ThemeMode.light);
    expect(UxiThemeMode.dark.material, ThemeMode.dark);
    expect(UxiThemeMode.system.material, ThemeMode.system);
  });

  test('copyWith yalnızca verilen alanı değiştirir', () {
    const data = UxiThemeData();
    final copy = data.copyWith(performanceTier: UxiPerformanceTier.reduced);

    expect(copy.performanceTier, UxiPerformanceTier.reduced);
    expect(copy.spacing, data.spacing);
  });
}
