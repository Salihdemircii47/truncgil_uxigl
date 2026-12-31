import 'package:flutter_test/flutter_test.dart';
import 'package:truncgil_uxigl/truncgil_uxigl.dart';

void main() {
  const tokens = UxiGlassTokens(blurSigma: 20, saturation: 1.5);

  UxiGlassEffect resolve(UxiPerformanceTier tier, {bool reduce = false}) =>
      UxiGlassEffect.resolve(
        tokens: tokens,
        tier: tier,
        reduceTransparency: reduce,
      );

  test('high tam blur ve doygunluk uygular', () {
    final effect = resolve(UxiPerformanceTier.high);

    expect(effect.blurSigma, 20);
    expect(effect.saturation, 1.5);
    expect(effect.isOpaque, isFalse);
  });

  test('balanced yarım blur uygular', () {
    final effect = resolve(UxiPerformanceTier.balanced);

    expect(effect.blurSigma, 10);
    expect(effect.saturation, 1);
  });

  test('reduced opak yüzeye geçer', () {
    expect(resolve(UxiPerformanceTier.reduced).isOpaque, isTrue);
  });

  test('saydamlığı azalt tercihi high seviyesinde de geçerlidir', () {
    expect(resolve(UxiPerformanceTier.high, reduce: true).isOpaque, isTrue);
  });
}
