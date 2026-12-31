import 'dart:ui';

import 'package:flutter/material.dart';

import '../../application/uxi_theme_data.dart';
import '../../domain/theme/uxi_glass_effect.dart';

/// Arkasını bulanık gösteren cam yüzey.
///
/// Performans seviyesi `reduced` ise veya cihazda yüksek kontrast açıksa
/// blur yapmaz, opak bir yüzey çizer.
class UxiGlassSurface extends StatelessWidget {
  /// Cam yüzey oluşturur.
  const UxiGlassSurface({
    super.key,
    required this.child,
    this.padding,
    this.radius,
    this.tint,
  });

  /// Yüzeyin içeriği.
  final Widget child;

  /// İç boşluk. Verilmezse `space4` kullanılır.
  final EdgeInsetsGeometry? padding;

  /// Köşe yuvarlaklığı. Verilmezse `radius.lg` kullanılır.
  final double? radius;

  /// Camın rengi. Verilmezse temanın yüzey rengi kullanılır.
  final Color? tint;

  static const _glassAlpha = 194; // yaklaşık %76
  static const _borderAlpha = 36; // yaklaşık %14

  @override
  Widget build(BuildContext context) {
    final uxi = context.uxi;
    final colors = Theme.of(context).colorScheme;
    final effect = UxiGlassEffect.resolve(
      tokens: uxi.glass,
      tier: uxi.performanceTier,
      reduceTransparency: MediaQuery.maybeHighContrastOf(context) ?? false,
    );
    final borderRadius = BorderRadius.circular(radius ?? uxi.radius.lg);
    final color = tint ?? colors.surface;

    final surface = DecoratedBox(
      decoration: BoxDecoration(
        color: color.withAlpha(effect.isOpaque ? 255 : _glassAlpha),
        borderRadius: borderRadius,
        border: Border.all(color: colors.onSurface.withAlpha(_borderAlpha)),
      ),
      child: Padding(
        padding: padding ?? EdgeInsets.all(uxi.spacing.space4),
        child: child,
      ),
    );
    if (effect.isOpaque) return surface;

    return ClipRRect(
      borderRadius: borderRadius,
      child: BackdropFilter(filter: _filter(effect), child: surface),
    );
  }

  static ImageFilter _filter(UxiGlassEffect effect) {
    final blur = ImageFilter.blur(
      sigmaX: effect.blurSigma,
      sigmaY: effect.blurSigma,
    );
    if (effect.saturation == 1) return blur;
    return ImageFilter.compose(
      outer: ColorFilter.matrix(_saturationMatrix(effect.saturation)),
      inner: blur,
    );
  }

  /// CSS `saturate()` ile aynı renk matrisi.
  static List<double> _saturationMatrix(double s) {
    final r = 0.213 * (1 - s);
    final g = 0.715 * (1 - s);
    final b = 0.072 * (1 - s);
    return [
      ...[r + s, g, b, 0, 0],
      ...[r, g + s, b, 0, 0],
      ...[r, g, b + s, 0, 0],
      ...[0, 0, 0, 1, 0],
    ];
  }
}
