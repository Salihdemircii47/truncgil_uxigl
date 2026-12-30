import 'package:flutter_test/flutter_test.dart';
import 'package:truncgil_uxigl/truncgil_uxigl.dart';

class _TestPreset extends UxiThemePreset {
  const _TestPreset();

  @override
  String get id => 'test';

  @override
  String get displayName => 'Test';

  @override
  int get defaultSeed => 0xFFFF0000;
}

void main() {
  late InMemoryUxiThemeStorage storage;
  late UxiThemeController controller;

  UxiThemeController create(UxiThemeStorage storage) => UxiThemeController(
        storage: storage,
        registry: UxiThemePresetRegistry(
          fallback: const UxiDefaultThemePreset(),
          presets: const [_TestPreset()],
        ),
      );

  setUp(() {
    storage = InMemoryUxiThemeStorage();
    controller = create(storage);
  });

  tearDown(() => controller.dispose());

  test('varsayılan tema ile başlar', () {
    expect(controller.preset.id, 'default');
    expect(controller.settings.mode, UxiThemeMode.system);
  });

  test('mod değişince haber verir ve kaydeder', () async {
    var count = 0;
    controller.addListener(() => count++);

    await controller.setMode(UxiThemeMode.dark);

    expect(count, 1);
    expect((await storage.load())?.mode, UxiThemeMode.dark);
  });

  test('aynı değer tekrar verilirse haber vermez', () async {
    var count = 0;
    controller.addListener(() => count++);

    await controller.setMode(UxiThemeMode.system);

    expect(count, 0);
  });

  test('ana renk ve performans seviyesi değişir', () async {
    await controller.setSeedPalette(0xFF00FF00);
    await controller.setPerformanceTier(UxiPerformanceTier.reduced);

    expect(controller.settings.seedPalette, 0xFF00FF00);
    expect(controller.settings.performanceTier, UxiPerformanceTier.reduced);
  });

  test('yeni tema controller değişmeden seçilebilir', () async {
    await controller.selectPreset('test');

    expect(controller.preset, isA<_TestPreset>());
    expect(controller.settings.seedPalette, 0xFFFF0000);
  });

  test('kayıtlı olmayan tema seçilemez', () async {
    await expectLater(controller.selectPreset('yok'), throwsArgumentError);
  });

  test('kayıtlı tercihleri yükler', () async {
    await controller.selectPreset('test');
    final second = create(storage);
    addTearDown(second.dispose);

    await second.load();

    expect(second.settings, controller.settings);
  });

  test('kayıttaki tema silinmişse varsayılana döner', () async {
    await storage.save(
      const UxiThemeSettings(presetId: 'silinmis', seedPalette: 0xFF000000),
    );

    await controller.load();

    expect(controller.preset.id, 'default');
    expect(controller.settings.presetId, 'default');
  });
}
