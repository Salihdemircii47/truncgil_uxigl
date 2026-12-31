import 'package:flutter/material.dart';

import '../domain/palettes/uxi_palettes.dart';
import '../domain/presets/uxi_theme_preset.dart';
import '../domain/theme/uxi_performance_tier.dart';
import '../domain/tokens/uxi_color_tokens.dart';
import '../domain/tokens/uxi_glass_tokens.dart';
import '../domain/tokens/uxi_motion_tokens.dart';
import '../domain/tokens/uxi_radius_tokens.dart';
import '../domain/tokens/uxi_spacing_tokens.dart';

/// uxiGL token'larını Flutter'ın `ThemeData` yapısına taşır.
class UxiThemeData extends ThemeExtension<UxiThemeData> {
  /// Token'ları doğrudan vererek oluşturur.
  UxiThemeData({
    UxiColorTokens? colors,
    this.spacing = const UxiSpacingTokens(),
    this.radius = const UxiRadiusTokens(),
    this.glass = const UxiGlassTokens(),
    this.motion = const UxiMotionTokens(),
    this.performanceTier = UxiPerformanceTier.balanced,
  }) : colors = colors ?? UxiPalettes.graphiteMono.light;

  /// Token'ları bir temadan alır. [colors] verilmezse açık renkler kullanılır.
  UxiThemeData.fromPreset(
    UxiThemePreset preset, {
    UxiColorTokens? colors,
    this.performanceTier = UxiPerformanceTier.balanced,
  })  : colors = colors ?? preset.defaultPalette.light,
        spacing = preset.spacing,
        radius = preset.radius,
        glass = preset.glass,
        motion = preset.motion;

  /// Renk token'ları.
  final UxiColorTokens colors;

  /// Boşluk token'ları.
  final UxiSpacingTokens spacing;

  /// Köşe token'ları.
  final UxiRadiusTokens radius;

  /// Cam token'ları.
  final UxiGlassTokens glass;

  /// Animasyon token'ları.
  final UxiMotionTokens motion;

  /// Cam efekti performans seviyesi.
  final UxiPerformanceTier performanceTier;

  @override
  UxiThemeData copyWith({
    UxiColorTokens? colors,
    UxiSpacingTokens? spacing,
    UxiRadiusTokens? radius,
    UxiGlassTokens? glass,
    UxiMotionTokens? motion,
    UxiPerformanceTier? performanceTier,
  }) {
    return UxiThemeData(
      colors: colors ?? this.colors,
      spacing: spacing ?? this.spacing,
      radius: radius ?? this.radius,
      glass: glass ?? this.glass,
      motion: motion ?? this.motion,
      performanceTier: performanceTier ?? this.performanceTier,
    );
  }

  /// Token'lar ara değer almaz; geçişin ortasında yeni temaya atlar.
  @override
  UxiThemeData lerp(covariant UxiThemeData? other, double t) =>
      other == null || t < 0.5 ? this : other;

  @override
  bool operator ==(Object other) =>
      other is UxiThemeData &&
      other.colors == colors &&
      other.spacing == spacing &&
      other.radius == radius &&
      other.glass == glass &&
      other.motion == motion &&
      other.performanceTier == performanceTier;

  @override
  int get hashCode =>
      Object.hash(colors, spacing, radius, glass, motion, performanceTier);
}

/// Widget'ların token'lara kısa yoldan ulaşmasını sağlar.
extension UxiThemeContext on BuildContext {
  /// Geçerli uxiGL token'ları. Tema eklenmemişse varsayılanlar döner.
  UxiThemeData get uxi =>
      Theme.of(this).extension<UxiThemeData>() ?? UxiThemeData();
}
