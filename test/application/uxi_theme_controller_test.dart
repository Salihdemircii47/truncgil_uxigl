import 'package:flutter_test/flutter_test.dart';
import 'package:truncgil_uxigl/truncgil_uxigl.dart';

class _TestPreset extends UxiThemePreset {
  const _TestPreset();

  @override
  String get id => 'test';

  @override
  String get displayName => 'Test';

  @override
  UxiPalette get defaultPalette => UxiPalettes.sunsetCoral;
}

class _FailingStorage implements UxiThemeStorage {
  @override
  Future<UxiThemeSettings?> load() async => null;

  @override
  Future<void> save(UxiThemeSettings settings) async =>
      throw StateError('disk dolu');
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

  test('performans seviyesi değişir', () async {
    await controller.setPerformanceTier(UxiPerformanceTier.reduced);

    expect(controller.settings.performanceTier, UxiPerformanceTier.reduced);
  });

  test('yeni tema controller değişmeden seçilebilir', () async {
    await controller.selectPreset('test');

    expect(controller.preset, isA<_TestPreset>());
    expect(controller.palette, UxiPalettes.sunsetCoral);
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
      const UxiThemeSettings(
        presetId: 'silinmis',
        paletteId: 'eski',
        customSeed: 0xFF000000,
      ),
    );

    await controller.load();

    expect(controller.preset.id, 'default');
    expect(controller.settings.presetId, 'default');
    expect(controller.settings.paletteId, 'graphite-mono');
    expect(controller.settings.customSeed, isNull);
  });

  test('hazır palet seçilir', () async {
    await controller.selectPalette('emerald-mint');

    expect(controller.palette, UxiPalettes.emeraldMint);
  });

  test('olmayan palet seçilemez', () async {
    await expectLater(controller.selectPalette('yok'), throwsArgumentError);
  });

  test('özel renk palet üretir, hazır palet seçilince kalkar', () async {
    await controller.setCustomSeed(0xFF7C3AED);
    expect(controller.palette.id, UxiTonalPaletteGenerator.customId);

    await controller.selectPalette('graphite-mono');
    expect(controller.settings.customSeed, isNull);
    expect(controller.palette, UxiPalettes.graphiteMono);
  });

  test('kayıt başarısız olursa eski tercihe döner', () async {
    final failing = create(_FailingStorage());
    addTearDown(failing.dispose);

    await expectLater(failing.setMode(UxiThemeMode.dark), throwsStateError);

    expect(failing.settings.mode, UxiThemeMode.system);
  });
}
