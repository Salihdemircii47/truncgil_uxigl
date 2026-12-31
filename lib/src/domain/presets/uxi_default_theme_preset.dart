import 'uxi_theme_preset.dart';

/// Paketin varsayılan uxiGL teması.
class UxiDefaultThemePreset extends UxiThemePreset {
  /// Varsayılan temayı oluşturur.
  const UxiDefaultThemePreset();

  @override
  String get id => 'default';

  @override
  String get displayName => 'uxiGL';

  // uxiGL web varsayılanı: graphite-mono paletinin açık mod ana rengi.
  @override
  int get defaultSeed => 0xFF18181B;
}
