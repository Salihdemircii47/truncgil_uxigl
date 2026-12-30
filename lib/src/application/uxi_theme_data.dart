import 'package:flutter/material.dart';

import '../domain/presets/uxi_theme_preset.dart';
import '../domain/theme/uxi_performance_tier.dart';
import '../domain/tokens/uxi_glass_tokens.dart';
import '../domain/tokens/uxi_motion_tokens.dart';
import '../domain/tokens/uxi_radius_tokens.dart';
import '../domain/tokens/uxi_spacing_tokens.dart';

/// uxiGL token'larını Flutter'ın `ThemeData` yapısına taşır.
class UxiThemeData extends ThemeExtension<UxiThemeData> {
  /// Token'ları doğrudan vererek oluşturur.
  const UxiThemeData({
    this.spacing = const UxiSpacingTokens(),
    this.radius = const UxiRadiusTokens(),
    this.glass = const UxiGlassTokens(),
    this.motion = const UxiMotionTokens(),
    this.performanceTier = UxiPerformanceTier.balanced,
  });

  /// Token'ları bir temadan alır.
  UxiThemeData.fromPreset(
    UxiThemePreset preset, {
    this.performanceTier = UxiPerformanceTier.balanced,
  })  : spacing = preset.spacing,
        radius = preset.radius,
        glass = preset.glass,
        motion = preset.motion;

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
    UxiSpacingTokens? spacing,
    UxiRadiusTokens? radius,
    UxiGlassTokens? glass,
    UxiMotionTokens? motion,
    UxiPerformanceTier? performanceTier,
  }) {
    return UxiThemeData(
      spacing: spacing ?? this.spacing,
      radius: radius ?? this.radius,
      glass: glass ?? this.glass,
      motion: motion ?? this.motion,
      performanceTier: performanceTier ?? this.performanceTier,
    );
  }

  /// Ölçüler ara değer almaz; geçişin ortasında yeni temaya atlar.
  @override
  UxiThemeData lerp(covariant UxiThemeData? other, double t) =>
      other == null || t < 0.5 ? this : other;

  @override
  bool operator ==(Object other) =>
      other is UxiThemeData &&
      other.spacing == spacing &&
      other.radius == radius &&
      other.glass == glass &&
      other.motion == motion &&
      other.performanceTier == performanceTier;

  @override
  int get hashCode =>
      Object.hash(spacing, radius, glass, motion, performanceTier);
}

/// Widget'ların token'lara kısa yoldan ulaşmasını sağlar.
extension UxiThemeContext on BuildContext {
  /// Geçerli uxiGL token'ları. Tema eklenmemişse varsayılanlar döner.
  UxiThemeData get uxi =>
      Theme.of(this).extension<UxiThemeData>() ?? const UxiThemeData();
}
