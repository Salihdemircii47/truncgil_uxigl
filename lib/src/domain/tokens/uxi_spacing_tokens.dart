/// Boşluk ölçüleri (mantıksal piksel).
class UxiSpacingTokens {
  /// Boşluk ölçeğini oluşturur.
  const UxiSpacingTokens({
    this.xs = 4,
    this.sm = 8,
    this.md = 16,
    this.lg = 24,
    this.xl = 32,
  });

  /// Çok küçük boşluk.
  final double xs;

  /// Küçük boşluk.
  final double sm;

  /// Orta boşluk.
  final double md;

  /// Büyük boşluk.
  final double lg;

  /// Çok büyük boşluk.
  final double xl;
}
