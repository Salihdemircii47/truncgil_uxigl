import 'package:flutter/foundation.dart';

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
  })  : _storage = storage,
        _registry = registry,
        _settings = UxiThemeSettings(
          presetId: registry.fallback.id,
          seedPalette: registry.fallback.defaultSeed,
        );

  final UxiThemeStorage _storage;
  final UxiThemePresetRegistry _registry;
  UxiThemeSettings _settings;

  /// Geçerli tercihler.
  UxiThemeSettings get settings => _settings;

  /// Geçerli tema.
  UxiThemePreset get preset => _registry.resolve(_settings.presetId);

  /// Kayıtlı tercihleri yükler. Tema artık yoksa varsayılana döner.
  Future<void> load() async {
    final stored = await _storage.load();
    if (stored == null) return;
    final presetId = _registry.resolve(stored.presetId).id;
    _apply(stored.copyWith(presetId: presetId));
  }

  /// Açık/koyu/sistem tercihini değiştirir.
  Future<void> setMode(UxiThemeMode mode) =>
      _update(_settings.copyWith(mode: mode));

  /// Ana rengi değiştirir (ARGB).
  Future<void> setSeedPalette(int seedPalette) =>
      _update(_settings.copyWith(seedPalette: seedPalette));

  /// Performans seviyesini değiştirir.
  Future<void> setPerformanceTier(UxiPerformanceTier tier) =>
      _update(_settings.copyWith(performanceTier: tier));

  /// Temayı ve ana rengi [id] kimlikli temaya geçirir.
  Future<void> selectPreset(String id) async {
    if (!_registry.contains(id)) {
      throw ArgumentError.value(id, 'id', 'Kayıtlı tema yok');
    }
    final seed = _registry.resolve(id).defaultSeed;
    await _update(_settings.copyWith(presetId: id, seedPalette: seed));
  }

  Future<void> _update(UxiThemeSettings next) async {
    if (_apply(next)) await _storage.save(next);
  }

  bool _apply(UxiThemeSettings next) {
    if (next == _settings) return false;
    _settings = next;
    notifyListeners();
    return true;
  }
}
