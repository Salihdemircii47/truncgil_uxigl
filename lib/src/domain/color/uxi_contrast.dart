import 'dart:math' as math;

import 'uxi_hsl.dart';

/// WCAG kontrast hesapları.
abstract final class UxiContrast {
  /// WCAG AA'nın normal metin için istediği en düşük oran.
  static const double aa = 4.5;

  /// İki opak rengin kontrast oranı (1-21).
  static double ratio(int first, int second) {
    final a = _luminance(first);
    final b = _luminance(second);
    return (math.max(a, b) + 0.05) / (math.min(a, b) + 0.05);
  }

  /// [color]'ı [background] üzerinde AA oranına ulaşana kadar koyulaştırır
  /// veya [lighten] `true` ise açar.
  static int ensure(UxiHsl color, int background, {required bool lighten}) {
    final step = lighten ? 0.01 : -0.01;
    var lightness = color.lightness;
    while (true) {
      final argb = UxiHsl(color.hue, color.saturation, lightness).toArgb();
      final atLimit = lighten ? lightness >= 1 : lightness <= 0;
      if (atLimit || ratio(argb, background) >= aa) return argb;
      lightness = (lightness + step).clamp(0.0, 1.0);
    }
  }

  static double _luminance(int argb) {
    double channel(int shift) {
      final value = ((argb >> shift) & 0xFF) / 255;
      return value <= 0.03928
          ? value / 12.92
          : math.pow((value + 0.055) / 1.055, 2.4).toDouble();
    }

    return 0.2126 * channel(16) + 0.7152 * channel(8) + 0.0722 * channel(0);
  }
}
