/// Cam yüzey ölçüleri.
class UxiGlassTokens {
  /// Cam token'larını oluşturur. Varsayılanlar 82 yoğunluğa karşılık gelir.
  const UxiGlassTokens({this.blurSigma = 26, this.saturation = 1.74});

  /// Ölçüleri web'deki gibi 0-100 arası [intensity] değerinden üretir.
  factory UxiGlassTokens.fromIntensity(double intensity) {
    final ratio = intensity.clamp(0, 100) / 100;
    return UxiGlassTokens(
      blurSigma: (ratio * 32).roundToDouble(),
      saturation: (100 + ratio * 90).round() / 100,
    );
  }

  /// Blur gücü.
  final double blurSigma;

  /// Arka plan renk doygunluğu çarpanı (1 = değişmez).
  final double saturation;

  @override
  bool operator ==(Object other) =>
      other is UxiGlassTokens &&
      other.blurSigma == blurSigma &&
      other.saturation == saturation;

  @override
  int get hashCode => Object.hash(blurSigma, saturation);
}
