import 'package:flutter/foundation.dart';

import '../domain/palettes/uxi_palette.dart';
import '../domain/palettes/uxi_tonal_palette_generator.dart';
import '../domain/presets/uxi_theme_preset.dart';
import '../domain/presets/uxi_theme_preset_registry.dart';
import '../domain/theme/uxi_performance_tier.dart';
import '../domain/theme/uxi_theme_mode.dart';
import '../domain/theme/uxi_theme_settings.dart';
import '../domain/theme/uxi_theme_storage.dart';

/// Seçili temayı yönetir ve değişince dinleyicilere haber verir.
class UxiThemeController extends ChangeNotifier {
  /// [storage] ve [registry] dışarıdan verilir; somut sınıflar bilinmez.
  UxiThemeController({
    required UxiThemeStorage storage,
    required UxiThemePresetRegistry registry,
    UxiTonalPaletteGenerator paletteGenerator =
        const UxiTonalPaletteGenerator(),
  })  : _storage = storage,
        _registry = registry,
        _paletteGenerator = paletteGenerator,
        _palette = registry.fallback.defaultPalette,
        _settings = UxiThemeSettings(
          presetId: registry.fallback.id,
          paletteId: registry.fallback.defaultPalette.id,
        );

  final UxiThemeStorage _storage;
  final UxiThemePresetRegistry _registry;
  final UxiTonalPaletteGenerator _paletteGenerator;
  UxiPalette _palette;
  UxiThemeSettings _settings;

  /// Geçerli tercihler.
  UxiThemeSettings get settings => _settings;

  /// Geçerli tema.
  UxiThemePreset get preset => _registry.resolve(_settings.presetId);

  /// Geçerli palet: özel renk varsa ondan üretilen, yoksa seçili hazır palet.
  UxiPalette get palette => _palette;

  /// Kayıtlı tercihleri yükler. Tema veya palet artık yoksa varsayılana döner.
  Future<void> load() async {
    final stored = await _storage.load();
    if (stored == null) return;
    final preset = _registry.resolve(stored.presetId);
    final isValid = preset.id == stored.presetId &&
        preset.findPalette(stored.paletteId) != null;
    _apply(
      isValid
          ? stored
          : stored.copyWith(
              presetId: preset.id,
              paletteId: preset.defaultPalette.id,
            ),
    );
  }

  /// Açık/koyu/sistem tercihini değiştirir.
  Future<void> setMode(UxiThemeMode mode) =>
      _update(_settings.copyWith(mode: mode));

  /// Hazır bir palet seçer ve özel rengi kaldırır.
  Future<void> selectPalette(String id) async {
    if (preset.findPalette(id) == null) {
      throw ArgumentError.value(id, 'id', 'Bu temada böyle bir palet yok');
    }
    await _update(_settings.copyWith(paletteId: id));
  }

  /// Paleti özel bir marka renginden (ARGB) üretir.
  Future<void> setCustomSeed(int seed) =>
      _update(_settings.copyWith(customSeed: seed));

  /// Performans seviyesini değiştirir.
  Future<void> setPerformanceTier(UxiPerformanceTier tier) =>
      _update(_settings.copyWith(performanceTier: tier));

  /// [id] kimlikli temaya ve onun varsayılan paletine geçer.
  Future<void> selectPreset(String id) async {
    if (!_registry.contains(id)) {
      throw ArgumentError.value(id, 'id', 'Kayıtlı tema yok');
    }
    final paletteId = _registry.resolve(id).defaultPalette.id;
    await _update(_settings.copyWith(presetId: id, paletteId: paletteId));
  }

  /// Değişikliği hemen gösterir, sonra kaydeder. Kayıt başarısız olursa
  /// eski tercihe döner ve hatayı çağırana iletir.
  Future<void> _update(UxiThemeSettings next) async {
    final previous = _settings;
    if (!_apply(next)) return;
    try {
      await _storage.save(next);
    } catch (_) {
      // Bu sırada başka bir tercih seçildiyse ona dokunma.
      if (_settings == next) _apply(previous);
      rethrow;
    }
  }

  bool _apply(UxiThemeSettings next) {
    if (next == _settings) return false;
    _settings = next;
    _palette = _resolvePalette(next);
    notifyListeners();
    return true;
  }

  UxiPalette _resolvePalette(UxiThemeSettings settings) {
    final seed = settings.customSeed;
    if (seed != null) return _paletteGenerator.generate(seed);
    final preset = _registry.resolve(settings.presetId);
    return preset.findPalette(settings.paletteId) ?? preset.defaultPalette;
  }
}
