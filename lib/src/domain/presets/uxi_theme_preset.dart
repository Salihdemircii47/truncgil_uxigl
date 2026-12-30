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

  /// Varsayılan ana renk (ARGB).
  int get defaultSeed;

  /// Boşluk token'ları.
  UxiSpacingTokens get spacing => const UxiSpacingTokens();

  /// Köşe token'ları.
  UxiRadiusTokens get radius => const UxiRadiusTokens();

  /// Cam token'ları.
  UxiGlassTokens get glass => const UxiGlassTokens();

  /// Animasyon token'ları.
  UxiMotionTokens get motion => const UxiMotionTokens();
}
