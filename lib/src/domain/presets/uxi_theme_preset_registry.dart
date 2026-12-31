import 'uxi_theme_preset.dart';

/// Kullanılabilir temaların listesi.
class UxiThemePresetRegistry {
  /// [fallback] her zaman kayıtlıdır; bilinmeyen kimliklerde o kullanılır.
  UxiThemePresetRegistry({
    required this.fallback,
    Iterable<UxiThemePreset> presets = const [],
  }) {
    register(fallback);
    presets.forEach(register);
  }

  /// Bilinmeyen kimlikte dönecek tema.
  final UxiThemePreset fallback;

  final Map<String, UxiThemePreset> _presets = {};

  /// Kayıtlı temalar.
  List<UxiThemePreset> get all => List.unmodifiable(_presets.values);

  /// Yeni tema ekler. Aynı kimlik ikinci kez eklenemez.
  void register(UxiThemePreset preset) {
    if (contains(preset.id)) {
      throw ArgumentError.value(preset.id, 'preset.id', 'Zaten kayıtlı');
    }
    _presets[preset.id] = preset;
  }

  /// Bu kimlikte bir tema var mı?
  bool contains(String id) => _presets.containsKey(id);

  /// Temayı bulur; yoksa [fallback] döner.
  UxiThemePreset resolve(String id) => _presets[id] ?? fallback;
}
