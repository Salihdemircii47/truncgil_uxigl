import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:truncgil_uxigl/truncgil_uxigl.dart';

void main() {
  Future<void> pumpButton(WidgetTester tester, Widget button) {
    return tester.pumpWidget(
      MaterialApp(home: Scaffold(body: Center(child: button))),
    );
  }

  Color? backgroundOf(WidgetTester tester) {
    final container = tester.widget<AnimatedContainer>(
      find.descendant(
        of: find.byType(UxiButton),
        matching: find.byType(AnimatedContainer),
      ),
    );
    return (container.decoration! as BoxDecoration).color;
  }

  bool ringVisible(WidgetTester tester) =>
      tester.widget<UxiFocusRing>(find.byType(UxiFocusRing)).visible;

  testWidgets('basılınca onPressed çalışır', (tester) async {
    var count = 0;
    await pumpButton(
      tester,
      UxiButton(label: 'Kaydet', onPressed: () => count++),
    );

    await tester.tap(find.byType(UxiButton));
    await tester.pumpAndSettle();

    expect(count, 1);
  });

  testWidgets('her görünüm ve boyut doğru yükseklikte çizilir', (tester) async {
    for (final variant in UxiButtonVariant.values) {
      for (final size in UxiButtonSize.values) {
        await pumpButton(
          tester,
          UxiButton(
            key: ValueKey((variant, size)),
            label: 'Kaydet',
            icon: Icons.save,
            variant: variant,
            size: size,
            onPressed: () {},
          ),
        );

        expect(tester.getSize(find.byType(UxiButton)).height, size.height);
      }
    }
  });

  testWidgets('klavyeyle odaklanır, Enter ve Space ile basılır',
      (tester) async {
    var count = 0;
    await pumpButton(
      tester,
      UxiButton(label: 'Kaydet', onPressed: () => count++),
    );
    expect(ringVisible(tester), isFalse);

    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();
    expect(ringVisible(tester), isTrue);

    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.sendKeyEvent(LogicalKeyboardKey.space);
    expect(count, 2);
  });

  testWidgets('devre dışıyken odaklanmaz ve soluk görünür', (tester) async {
    await pumpButton(tester, const UxiButton(label: 'Sil', onPressed: null));

    await tester.tap(find.byType(UxiButton));
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();

    expect(ringVisible(tester), isFalse);
    final opacity = find.descendant(
      of: find.byType(UxiButton),
      matching: find.byType(Opacity),
    );
    expect(tester.widget<Opacity>(opacity).opacity, 0.48);
  });

  testWidgets('üzerine gelince rengi değişir', (tester) async {
    final colors = UxiThemeData().colors;
    await pumpButton(tester, UxiButton(label: 'Kaydet', onPressed: () {}));
    expect(backgroundOf(tester), Color(colors.primary));

    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    addTearDown(mouse.removePointer);
    await mouse.addPointer(location: Offset.zero);
    await mouse.moveTo(tester.getCenter(find.byType(UxiButton)));
    await tester.pumpAndSettle();

    expect(backgroundOf(tester), Color(colors.primaryHover));
  });

  testWidgets('ekran okuyucu için buton olarak tanımlanır', (tester) async {
    final handle = tester.ensureSemantics();
    await pumpButton(
      tester,
      UxiButton(
        label: 'Kaydet',
        semanticLabel: 'Profili kaydet',
        onPressed: () {},
      ),
    );

    expect(find.bySemanticsLabel('Profili kaydet'), findsOneWidget);
    expect(find.bySemanticsLabel('Kaydet'), findsNothing);
    final semantics = find.byWidgetPredicate(
      (widget) =>
          widget is Semantics &&
          widget.properties.button == true &&
          widget.properties.enabled == true,
    );
    expect(semantics, findsOneWidget);
    handle.dispose();
  });

  testWidgets('expand genişliği doldurur, uzun yazı taşmaz', (tester) async {
    await pumpButton(
      tester,
      SizedBox(
        width: 160,
        child: UxiButton(
          label: 'Çok uzun bir buton yazısı buraya sığmaz',
          expand: true,
          onPressed: () {},
        ),
      ),
    );

    expect(tester.getSize(find.byType(UxiButton)).width, 160);
    expect(tester.takeException(), isNull);
  });
}
