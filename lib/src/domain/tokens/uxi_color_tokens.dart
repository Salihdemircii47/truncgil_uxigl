/// Bir temanın renkleri. Tüm değerler ARGB biçimindedir.
///
/// Adlar web'deki palet alanlarıyla aynıdır.
class UxiColorTokens {
  /// Renk kümesini oluşturur.
  const UxiColorTokens({
    required this.primary,
    required this.primaryHover,
    required this.onPrimary,
    required this.primaryContainer,
    required this.onPrimaryContainer,
    required this.secondary,
    required this.accentGlow,
    required this.bgCanvas,
    required this.bgElevated,
    required this.surfaceGlass,
    required this.surfaceGlassHover,
    required this.surfaceTonal,
    required this.surfaceTonalHigh,
    required this.surfaceElevated,
    required this.borderSubtle,
    required this.borderStrong,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
  });

  /// Ana renk.
  final int primary;

  /// Üzerine gelindiğinde ana renk.
  final int primaryHover;

  /// Ana renk üzerindeki yazı ve ikon.
  final int onPrimary;

  /// Ana rengin yumuşak zemini.
  final int primaryContainer;

  /// Yumuşak zemin üzerindeki yazı.
  final int onPrimaryContainer;

  /// İkincil vurgu rengi.
  final int secondary;

  /// Vurgu parıltısı.
  final int accentGlow;

  /// Sayfa zemini.
  final int bgCanvas;

  /// Sayfadan bir kat yukarıdaki zemin.
  final int bgElevated;

  /// Yarı saydam cam yüzey.
  final int surfaceGlass;

  /// Üzerine gelindiğinde cam yüzey.
  final int surfaceGlassHover;

  /// Tonlu yüzey.
  final int surfaceTonal;

  /// Daha belirgin tonlu yüzey.
  final int surfaceTonalHigh;

  /// Opak kart yüzeyi.
  final int surfaceElevated;

  /// İnce kenarlık.
  final int borderSubtle;

  /// Belirgin kenarlık.
  final int borderStrong;

  /// Ana metin.
  final int textPrimary;

  /// İkincil metin.
  final int textSecondary;

  /// Soluk metin.
  final int textMuted;

  @override
  bool operator ==(Object other) =>
      other is UxiColorTokens &&
      other.primary == primary &&
      other.primaryHover == primaryHover &&
      other.onPrimary == onPrimary &&
      other.primaryContainer == primaryContainer &&
      other.onPrimaryContainer == onPrimaryContainer &&
      other.secondary == secondary &&
      other.accentGlow == accentGlow &&
      other.bgCanvas == bgCanvas &&
      other.bgElevated == bgElevated &&
      other.surfaceGlass == surfaceGlass &&
      other.surfaceGlassHover == surfaceGlassHover &&
      other.surfaceTonal == surfaceTonal &&
      other.surfaceTonalHigh == surfaceTonalHigh &&
      other.surfaceElevated == surfaceElevated &&
      other.borderSubtle == borderSubtle &&
      other.borderStrong == borderStrong &&
      other.textPrimary == textPrimary &&
      other.textSecondary == textSecondary &&
      other.textMuted == textMuted;

  @override
  int get hashCode => Object.hash(
        primary,
        primaryHover,
        onPrimary,
        primaryContainer,
        onPrimaryContainer,
        secondary,
        accentGlow,
        bgCanvas,
        bgElevated,
        surfaceGlass,
        surfaceGlassHover,
        surfaceTonal,
        surfaceTonalHigh,
        surfaceElevated,
        borderSubtle,
        borderStrong,
        textPrimary,
        textSecondary,
        textMuted,
      );
}
