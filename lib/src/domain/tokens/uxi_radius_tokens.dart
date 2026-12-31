/// Köşe yuvarlaklığı ölçüleri (mantıksal piksel).
class UxiRadiusTokens {
  /// Köşe ölçeğini oluşturur. Varsayılanlar web ile aynıdır.
  const UxiRadiusTokens({
    this.xs = 4,
    this.sm = 8,
    this.md = 12,
    this.lg = 17,
    this.xl = 24,
    this.full = 9999,
  });

  /// Tüm ölçeği tek bir [base] değerinden (0-32) üretir.
  factory UxiRadiusTokens.fromBase(double base) {
    final md = base.clamp(0, 32).toDouble();
    return UxiRadiusTokens(
      sm: (md * 0.65).roundToDouble(),
      md: md,
      lg: (md * 1.45).roundToDouble(),
      xl: (md * 2).roundToDouble(),
    );
  }

  /// Çok küçük köşe.
  final double xs;

  /// Küçük köşe.
  final double sm;

  /// Orta köşe.
  final double md;

  /// Büyük köşe.
  final double lg;

  /// Çok büyük köşe.
  final double xl;

  /// Tam yuvarlak (hap veya daire).
  final double full;

  @override
  bool operator ==(Object other) =>
      other is UxiRadiusTokens &&
      other.xs == xs &&
      other.sm == sm &&
      other.md == md &&
      other.lg == lg &&
      other.xl == xl &&
      other.full == full;

  @override
  int get hashCode => Object.hash(xs, sm, md, lg, xl, full);
}
