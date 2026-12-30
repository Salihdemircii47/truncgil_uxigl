import 'uxi_performance_tier.dart';
import 'uxi_theme_mode.dart';

/// Kullanıcının tema tercihleri. Değiştirilemez; yenisi [copyWith] ile üretilir.
class UxiThemeSettings {
  /// Yeni bir tercih kümesi oluşturur.
  const UxiThemeSettings({
    required this.presetId,
    required this.seedPalette,
    this.mode = UxiThemeMode.system,
    this.performanceTier = UxiPerformanceTier.balanced,
  });

  /// Seçili temanın kimliği.
  final String presetId;

  /// Paletin üretileceği ana renk (ARGB, ör. `0xFF3B82F6`).
  final int seedPalette;

  /// Açık/koyu/sistem tercihi.
  final UxiThemeMode mode;

  /// Cam efekti performans seviyesi.
  final UxiPerformanceTier performanceTier;

  /// Verilen alanları değiştirilmiş bir kopya döndürür.
  UxiThemeSettings copyWith({
    String? presetId,
    int? seedPalette,
    UxiThemeMode? mode,
    UxiPerformanceTier? performanceTier,
  }) {
    return UxiThemeSettings(
      presetId: presetId ?? this.presetId,
      seedPalette: seedPalette ?? this.seedPalette,
      mode: mode ?? this.mode,
      performanceTier: performanceTier ?? this.performanceTier,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is UxiThemeSettings &&
      other.presetId == presetId &&
      other.seedPalette == seedPalette &&
      other.mode == mode &&
      other.performanceTier == performanceTier;

  @override
  int get hashCode => Object.hash(presetId, seedPalette, mode, performanceTier);
}
