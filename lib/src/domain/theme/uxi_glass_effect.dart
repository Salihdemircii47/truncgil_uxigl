import '../tokens/uxi_glass_tokens.dart';
import 'uxi_performance_tier.dart';

/// Bir cam yüzeyin gerçekte nasıl çizileceği.
class UxiGlassEffect {
  const UxiGlassEffect._({
    required this.blurSigma,
    required this.saturation,
    required this.isOpaque,
  });

  /// Performans seviyesine ve erişilebilirlik tercihine göre karar verir.
  factory UxiGlassEffect.resolve({
    required UxiGlassTokens tokens,
    required UxiPerformanceTier tier,
    bool reduceTransparency = false,
  }) {
    if (reduceTransparency) return _opaque;
    return switch (tier) {
      UxiPerformanceTier.high => UxiGlassEffect._(
          blurSigma: tokens.blurSigma,
          saturation: tokens.saturation,
          isOpaque: false,
        ),
      UxiPerformanceTier.balanced => UxiGlassEffect._(
          blurSigma: tokens.blurSigma / 2,
          saturation: 1,
          isOpaque: false,
        ),
      UxiPerformanceTier.reduced => _opaque,
    };
  }

  static const _opaque =
      UxiGlassEffect._(blurSigma: 0, saturation: 1, isOpaque: true);

  /// Uygulanacak blur gücü.
  final double blurSigma;

  /// Uygulanacak renk doygunluğu çarpanı.
  final double saturation;

  /// `true` ise blur yapılmaz, yüzey opak çizilir.
  final bool isOpaque;
}
