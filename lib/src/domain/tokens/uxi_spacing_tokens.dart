/// Boşluk ölçüleri (mantıksal piksel).
///
/// Adlar web'deki `--uxu-space-*` değişkenleriyle aynıdır.
class UxiSpacingTokens {
  /// Boşluk ölçeğini oluşturur.
  const UxiSpacingTokens({
    this.space1 = 4,
    this.space2 = 8,
    this.space3 = 12,
    this.space4 = 16,
    this.space5 = 20,
    this.space6 = 24,
    this.space8 = 32,
    this.space10 = 40,
    this.space12 = 48,
  });

  /// İkon ile etiket arası gibi en dar boşluk.
  final double space1;

  /// Standart öğe iç boşluğu.
  final double space2;

  /// Girdi alanlarının yatay iç boşluğu.
  final double space3;

  /// Standart kart ve bileşen iç boşluğu.
  final double space4;

  /// Dialog iç boşluğu.
  final double space5;

  /// Sayfa kenar boşluğu.
  final double space6;

  /// Büyük bölümler arası boşluk.
  final double space8;

  /// Çok geniş boşluk.
  final double space10;

  /// En geniş boşluk.
  final double space12;

  @override
  bool operator ==(Object other) =>
      other is UxiSpacingTokens &&
      other.space1 == space1 &&
      other.space2 == space2 &&
      other.space3 == space3 &&
      other.space4 == space4 &&
      other.space5 == space5 &&
      other.space6 == space6 &&
      other.space8 == space8 &&
      other.space10 == space10 &&
      other.space12 == space12;

  @override
  int get hashCode => Object.hash(
        space1,
        space2,
        space3,
        space4,
        space5,
        space6,
        space8,
        space10,
        space12,
      );
}
