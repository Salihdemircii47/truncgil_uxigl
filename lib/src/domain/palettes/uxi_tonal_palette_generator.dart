import 'dart:math' as math;

import '../color/uxi_contrast.dart';
import '../color/uxi_hsl.dart';
import '../tokens/uxi_color_tokens.dart';
import 'uxi_palette.dart';

/// Tek bir marka renginden açık ve koyu palet üretir.
///
/// Metinler ve ana renk zeminde WCAG AA oranını sağlayacak şekilde ayarlanır.
class UxiTonalPaletteGenerator {
  /// Üretici oluşturur.
  const UxiTonalPaletteGenerator();

  /// Üretilen paletlerin kimliği.
  static const String customId = 'custom';

  static const _white = 0xFFFFFFFF;
  static const _black = 0xFF09090B;

  /// [seed] renginden (ARGB) palet üretir.
  UxiPalette generate(int seed) {
    final base = UxiHsl.fromArgb(seed);
    return UxiPalette(
      id: customId,
      name: 'Özel',
      light: _light(base),
      dark: _dark(base),
    );
  }

  UxiColorTokens _light(UxiHsl base) {
    int tone(double saturation, double lightness, {double alpha = 1}) =>
        UxiHsl(base.hue, base.saturation * saturation, lightness)
            .toArgb(alpha: alpha);
    int text(double saturation, double lightness, int background) =>
        UxiContrast.ensure(
          UxiHsl(base.hue, base.saturation * saturation, lightness),
          background,
          lighten: false,
        );

    final canvas = tone(0.35, 0.97);
    final tonalHigh = tone(0.35, 0.89);
    final primary = UxiContrast.ensure(base, canvas, lighten: false);
    final hover = UxiHsl.fromArgb(primary);

    return UxiColorTokens(
      primary: primary,
      primaryHover: UxiHsl(
        hover.hue,
        hover.saturation,
        math.max(0, hover.lightness - 0.08),
      ).toArgb(),
      onPrimary: _white,
      primaryContainer: tone(0.8, 0.92, alpha: 0.82),
      onPrimaryContainer: tone(0.8, 0.18),
      secondary: UxiContrast.ensure(
        UxiHsl((base.hue + 30) % 360, base.saturation * 0.7, 0.45),
        canvas,
        lighten: false,
      ),
      accentGlow: _withAlpha(primary, 0.28),
      bgCanvas: canvas,
      bgElevated: tone(0.35, 0.99),
      surfaceGlass: tone(0.35, 0.98, alpha: 0.82),
      surfaceGlassHover: tone(0.35, 0.99, alpha: 0.94),
      surfaceTonal: tone(0.35, 0.93),
      surfaceTonalHigh: tonalHigh,
      surfaceElevated: tone(0.35, 0.98),
      borderSubtle: _withAlpha(primary, 0.12),
      borderStrong: _withAlpha(primary, 0.22),
      textPrimary: text(0.5, 0.09, tonalHigh),
      textSecondary: text(0.25, 0.32, tonalHigh),
      textMuted: text(0.2, 0.45, tonalHigh),
    );
  }

  UxiColorTokens _dark(UxiHsl base) {
    int tone(double saturation, double lightness, {double alpha = 1}) =>
        UxiHsl(base.hue, base.saturation * saturation, lightness)
            .toArgb(alpha: alpha);
    int text(double saturation, double lightness, int background) =>
        UxiContrast.ensure(
          UxiHsl(base.hue, base.saturation * saturation, lightness),
          background,
          lighten: true,
        );

    final canvas = tone(0.4, 0.05);
    final tonalHigh = tone(0.4, 0.17);
    final primary = UxiContrast.ensure(
      UxiHsl(base.hue, base.saturation, math.max(base.lightness, 0.65)),
      canvas,
      lighten: true,
    );
    final hover = UxiHsl.fromArgb(primary);
    final useBlack = UxiContrast.ratio(_black, primary) >=
        UxiContrast.ratio(_white, primary);

    return UxiColorTokens(
      primary: primary,
      primaryHover: UxiHsl(
        hover.hue,
        hover.saturation,
        math.min(1, hover.lightness + 0.08),
      ).toArgb(),
      onPrimary: useBlack ? _black : _white,
      primaryContainer: tone(0.7, 0.18, alpha: 0.76),
      onPrimaryContainer: tone(0.8, 0.9),
      secondary: UxiContrast.ensure(
        UxiHsl((base.hue + 30) % 360, base.saturation * 0.7, 0.65),
        canvas,
        lighten: true,
      ),
      accentGlow: _withAlpha(primary, 0.36),
      bgCanvas: canvas,
      bgElevated: tone(0.4, 0.08),
      surfaceGlass: tone(0.4, 0.11, alpha: 0.76),
      surfaceGlassHover: tone(0.4, 0.15, alpha: 0.88),
      surfaceTonal: tone(0.4, 0.12),
      surfaceTonalHigh: tonalHigh,
      surfaceElevated: tone(0.4, 0.1),
      borderSubtle: _withAlpha(primary, 0.14),
      borderStrong: _withAlpha(primary, 0.24),
      textPrimary: text(0.5, 0.97, tonalHigh),
      textSecondary: text(0.25, 0.74, tonalHigh),
      textMuted: text(0.2, 0.55, tonalHigh),
    );
  }

  static int _withAlpha(int argb, double alpha) =>
      (argb & 0x00FFFFFF) | (alpha * 255).round() << 24;
}
