import 'package:flutter_test/flutter_test.dart';
import 'package:truncgil_uxigl/truncgil_uxigl.dart';

void main() {
  final registry = UxiThemePresetRegistry(
    fallback: const UxiDefaultThemePreset(),
  );

  test('bilinmeyen kimlikte varsayılan temayı döndürür', () {
    expect(registry.resolve('yok').id, 'default');
    expect(registry.contains('yok'), isFalse);
  });

  test('aynı kimlik iki kez kaydedilemez', () {
    expect(
      () => registry.register(const UxiDefaultThemePreset()),
      throwsArgumentError,
    );
    expect(registry.all, hasLength(1));
  });
}
