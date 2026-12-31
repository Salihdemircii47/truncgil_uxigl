import '../palettes/uxi_palette.dart';
import '../palettes/uxi_palettes.dart';
import 'uxi_theme_preset.dart';

/// Paketin varsayılan uxiGL teması.
class UxiDefaultThemePreset extends UxiThemePreset {
  /// Varsayılan temayı oluşturur.
  const UxiDefaultThemePreset();

  @override
  String get id => 'default';

  @override
  String get displayName => 'uxiGL';

  @override
  UxiPalette get defaultPalette => UxiPalettes.graphiteMono;
}
