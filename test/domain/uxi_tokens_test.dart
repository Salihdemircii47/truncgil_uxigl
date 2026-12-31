import 'package:flutter_test/flutter_test.dart';
import 'package:truncgil_uxigl/truncgil_uxigl.dart';

void main() {
  test('köşe: 12 tabanı varsayılan ölçeği üretir', () {
    const expected = UxiRadiusTokens();
    final actual = UxiRadiusTokens.fromBase(12);

    expect(
      [actual.xs, actual.sm, actual.md, actual.lg, actual.xl, actual.full],
      [
        expected.xs,
        expected.sm,
        expected.md,
        expected.lg,
        expected.xl,
        expected.full,
      ],
    );
  });

  test('köşe: taban 0-32 aralığında tutulur', () {
    expect(UxiRadiusTokens.fromBase(-5).md, 0);
    expect(UxiRadiusTokens.fromBase(100).md, 32);
  });

  test('cam: 82 yoğunluk varsayılan değerleri üretir', () {
    const expected = UxiGlassTokens();
    final actual = UxiGlassTokens.fromIntensity(82);

    expect(actual.blurSigma, expected.blurSigma);
    expect(actual.saturation, expected.saturation);
  });

  test('cam: yoğunluk 0-100 aralığında tutulur', () {
    expect(UxiGlassTokens.fromIntensity(-1).blurSigma, 0);
    expect(UxiGlassTokens.fromIntensity(0).saturation, 1);
    expect(UxiGlassTokens.fromIntensity(500).blurSigma, 32);
  });

  test('aynı değerli token\'lar eşittir', () {
    // Değerler çalışırken üretilir; böylece const nesne paylaşılmaz.
    final four = double.parse('4');
    final fast = Duration(milliseconds: int.parse('160'));

    expect(UxiSpacingTokens(space1: four), const UxiSpacingTokens());
    expect(UxiRadiusTokens.fromBase(12), const UxiRadiusTokens());
    expect(UxiGlassTokens.fromIntensity(82), const UxiGlassTokens());
    expect(UxiMotionTokens(fast: fast), const UxiMotionTokens());
    expect(
      UxiRadiusTokens.fromBase(12).hashCode,
      const UxiRadiusTokens().hashCode,
    );
  });

  test('farklı değerli token\'lar eşit değildir', () {
    expect(
      const UxiSpacingTokens(space12: 50),
      isNot(const UxiSpacingTokens()),
    );
    expect(const UxiRadiusTokens(full: 1), isNot(const UxiRadiusTokens()));
    expect(
      const UxiGlassTokens(saturation: 1),
      isNot(const UxiGlassTokens()),
    );
    expect(
      const UxiMotionTokens(normal: Duration.zero),
      isNot(const UxiMotionTokens()),
    );
  });

  test('aynı değerli UxiThemeData nesneleri eşittir', () {
    final data = UxiThemeData(
      radius: UxiRadiusTokens.fromBase(12),
      glass: UxiGlassTokens.fromIntensity(82),
    );

    expect(data, const UxiThemeData());
  });
}
