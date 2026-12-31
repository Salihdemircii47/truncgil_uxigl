import 'uxi_performance_tier.dart';
import 'uxi_theme_mode.dart';

/// Kullanıcının tema tercihleri. Değiştirilemez; yenisi [copyWith] ile üretilir.
class UxiThemeSettings {
  /// Yeni bir tercih kümesi oluşturur.
  const UxiThemeSettings({
    required this.presetId,
    required this.paletteId,
    this.customSeed,
    this.mode = UxiThemeMode.system,
    this.performanceTier = UxiPerformanceTier.balanced,
  });

  /// Seçili temanın kimliği.
  final String presetId;

  /// Seçili hazır paletin kimliği.
  final String paletteId;

  /// Özel marka rengi (ARGB). `null` ise [paletteId] kullanılır.
  final int? customSeed;

  /// Açık/koyu/sistem tercihi.
  final UxiThemeMode mode;

  /// Cam efekti performans seviyesi.
  final UxiPerformanceTier performanceTier;

  /// Verilen alanları değiştirilmiş bir kopya döndürür.
  ///
  /// [paletteId] verilirse özel renk kaldırılır.
  UxiThemeSettings copyWith({
    String? presetId,
    String? paletteId,
    int? customSeed,
    UxiThemeMode? mode,
    UxiPerformanceTier? performanceTier,
  }) {
    return UxiThemeSettings(
      presetId: presetId ?? this.presetId,
      paletteId: paletteId ?? this.paletteId,
      customSeed: customSeed ?? (paletteId == null ? this.customSeed : null),
      mode: mode ?? this.mode,
      performanceTier: performanceTier ?? this.performanceTier,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is UxiThemeSettings &&
      other.presetId == presetId &&
      other.paletteId == paletteId &&
      other.customSeed == customSeed &&
      other.mode == mode &&
      other.performanceTier == performanceTier;

  @override
  int get hashCode =>
      Object.hash(presetId, paletteId, customSeed, mode, performanceTier);
}
