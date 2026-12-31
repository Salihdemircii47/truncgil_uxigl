import 'package:example/main.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Kapalı seçilince cam efekti kalkar', (tester) async {
    await tester.pumpWidget(const ExampleApp());
    // Kart ve cam buton.
    expect(find.byType(BackdropFilter), findsNWidgets(2));

    await tester.ensureVisible(find.text('Kapalı'));
    await tester.tap(find.text('Kapalı'));
    await tester.pumpAndSettle();

    expect(find.byType(BackdropFilter), findsNothing);
  });
}
