import 'package:flutter_test/flutter_test.dart';
import 'package:truncgil_uxigl/src/domain/color/uxi_contrast.dart';
import 'package:truncgil_uxigl/src/domain/color/uxi_hsl.dart';
import 'package:truncgil_uxigl/truncgil_uxigl.dart';

void main() {
  const generator = UxiTonalPaletteGenerator();

  test('6 hazır palet vardır ve kimlikleri farklıdır', () {
    expect(UxiPalettes.all.map((p) => p.id).toSet(), hasLength(6));
  });

  test('hazır palet renkleri web ile aynıdır', () {
    expect(UxiPalettes.graphiteMono.light.primary, 0xFF18181B);
    expect(UxiPalettes.graphiteMono.dark.primary, 0xFFF4F4F5);
    expect(UxiPalettes.graphiteMono.dark.surfaceGlass, 0xC2141418);
    expect(UxiPalettes.cupertinoBlue.light.primary, 0xFF0066CC);
    expect(UxiPalettes.cupertinoBlue.dark.primary, 0xFF2997FF);
  });

  test('hazır paletlerde buton yazısı WCAG AA sağlar', () {
    for (final palette in UxiPalettes.all) {
      for (final c in [palette.light, palette.dark]) {
        expect(
          UxiContrast.ratio(c.onPrimary, c.primary),
          greaterThanOrEqualTo(UxiContrast.aa),
          reason: palette.id,
        );
      }
    }
  });

  test('kontrast oranı WCAG uçlarını verir', () {
    expect(UxiContrast.ratio(0xFF000000, 0xFFFFFFFF), closeTo(21, 0.01));
    expect(UxiContrast.ratio(0xFF777777, 0xFF777777), 1);
  });

  test('HSL dönüşümü rengi korur', () {
    for (final color in [0xFFE11D48, 0xFF34D399, 0xFF2997FF, 0xFF808080]) {
      expect(UxiHsl.fromArgb(color).toArgb(), color);
    }
  });

  const seeds = {
    'mor': 0xFF7C3AED,
    'sarı': 0xFFFFEB3B,
    'kırmızı': 0xFFFF0000,
    'yeşil': 0xFF00FF00,
    'mavi': 0xFF0000FF,
    'siyah': 0xFF000000,
    'beyaz': 0xFFFFFFFF,
    'gri': 0xFF808080,
  };
  for (final MapEntry(key: name, value: seed) in seeds.entries) {
    test('$name renginden üretilen palet WCAG AA sağlar', () {
      final palette = generator.generate(seed);
      for (final c in [palette.light, palette.dark]) {
        final pairs = {
          'ana renk / sayfa': (c.primary, c.bgCanvas),
          'yazı / ana renk': (c.onPrimary, c.primary),
          'ana metin / tonlu': (c.textPrimary, c.surfaceTonalHigh),
          'ikincil metin / tonlu': (c.textSecondary, c.surfaceTonalHigh),
          'soluk metin / tonlu': (c.textMuted, c.surfaceTonalHigh),
        };
        pairs.forEach((label, pair) {
          expect(
            UxiContrast.ratio(pair.$1, pair.$2),
            greaterThanOrEqualTo(UxiContrast.aa),
            reason: label,
          );
        });
      }
    });
  }
}
