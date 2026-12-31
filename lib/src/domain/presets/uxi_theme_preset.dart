import '../palettes/uxi_palette.dart';
import '../palettes/uxi_palettes.dart';
import '../tokens/uxi_glass_tokens.dart';
import '../tokens/uxi_motion_tokens.dart';
import '../tokens/uxi_radius_tokens.dart';
import '../tokens/uxi_spacing_tokens.dart';

/// Bir ürün temasının sözleşmesi. Yeni tema bu sınıf genişletilerek eklenir.
abstract class UxiThemePreset {
  /// Alt sınıflar için `const` kurucu.
  const UxiThemePreset();

  /// Benzersiz kimlik, ör. `osgl`.
  String get id;

  /// Kullanıcıya gösterilen ad.
  String get displayName;

  /// Tema seçilince kullanılan palet.
  UxiPalette get defaultPalette;

  /// Kullanıcının seçebileceği paletler.
  List<UxiPalette> get palettes => UxiPalettes.all;

  /// Paleti bulur; yoksa `null` döner.
  UxiPalette? findPalette(String id) {
    if (id == defaultPalette.id) return defaultPalette;
    for (final palette in palettes) {
      if (palette.id == id) return palette;
    }
    return null;
  }

  /// Boşluk token'ları.
  UxiSpacingTokens get spacing => const UxiSpacingTokens();

  /// Köşe token'ları.
  UxiRadiusTokens get radius => const UxiRadiusTokens();

  /// Cam token'ları.
  UxiGlassTokens get glass => const UxiGlassTokens();

  /// Animasyon token'ları.
  UxiMotionTokens get motion => const UxiMotionTokens();
}
