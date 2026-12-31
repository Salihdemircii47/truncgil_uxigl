import 'dart:math' as math;

/// Rengi ton, doygunluk ve açıklık olarak tutar.
class UxiHsl {
  /// [hue] 0-360, diğerleri 0-1 aralığındadır.
  const UxiHsl(this.hue, this.saturation, this.lightness);

  /// ARGB değerinden üretir. Saydamlık yok sayılır.
  factory UxiHsl.fromArgb(int argb) {
    final r = ((argb >> 16) & 0xFF) / 255;
    final g = ((argb >> 8) & 0xFF) / 255;
    final b = (argb & 0xFF) / 255;
    final max = math.max(r, math.max(g, b));
    final min = math.min(r, math.min(g, b));
    final delta = max - min;
    final lightness = (max + min) / 2;
    if (delta == 0) return UxiHsl(0, 0, lightness);

    final double sector;
    if (max == r) {
      sector = ((g - b) / delta) % 6;
    } else if (max == g) {
      sector = (b - r) / delta + 2;
    } else {
      sector = (r - g) / delta + 4;
    }
    final saturation = delta / (1 - (2 * lightness - 1).abs());
    return UxiHsl(sector * 60, saturation, lightness);
  }

  /// Renk tonu (0-360).
  final double hue;

  /// Doygunluk (0-1).
  final double saturation;

  /// Açıklık (0-1).
  final double lightness;

  /// ARGB değerine çevirir.
  int toArgb({double alpha = 1}) {
    final chroma = (1 - (2 * lightness - 1).abs()) * saturation;
    final x = chroma * (1 - ((hue / 60) % 2 - 1).abs());
    final m = lightness - chroma / 2;
    final (r, g, b) = switch ((hue % 360) ~/ 60) {
      0 => (chroma, x, 0.0),
      1 => (x, chroma, 0.0),
      2 => (0.0, chroma, x),
      3 => (0.0, x, chroma),
      4 => (x, 0.0, chroma),
      _ => (chroma, 0.0, x),
    };
    int channel(double value) => ((value + m) * 255).round().clamp(0, 255);
    return (alpha * 255).round() << 24 |
        channel(r) << 16 |
        channel(g) << 8 |
        channel(b);
  }
}
