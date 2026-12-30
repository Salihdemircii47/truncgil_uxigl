/// Cam yüzey ölçüleri.
class UxiGlassTokens {
  /// Cam token'larını oluşturur.
  const UxiGlassTokens({
    this.blurSigma = 16,
    this.opacity = 0.6,
    this.borderOpacity = 0.2,
  });

  /// Blur gücü.
  final double blurSigma;

  /// Yüzey opaklığı (0-1).
  final double opacity;

  /// Kenar parlaklığı opaklığı (0-1).
  final double borderOpacity;
}
