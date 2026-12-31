import 'amber_gold_palette.dart';
import 'cupertino_blue_palette.dart';
import 'emerald_mint_palette.dart';
import 'graphite_mono_palette.dart';
import 'material_violet_palette.dart';
import 'sunset_coral_palette.dart';
import 'uxi_palette.dart';

/// uxiGL'in hazır paletleri. Renkler web ile aynıdır.
///
/// Tek fark: kontrastı WCAG AA'nın altında kalan paletlerde `onPrimary`
/// beyaz yerine koyudur.
abstract final class UxiPalettes {
  /// `cupertino-blue` paleti.
  static const cupertinoBlue = cupertinoBluePalette;

  /// `material-violet` paleti.
  static const materialViolet = materialVioletPalette;

  /// `emerald-mint` paleti.
  static const emeraldMint = emeraldMintPalette;

  /// `sunset-coral` paleti.
  static const sunsetCoral = sunsetCoralPalette;

  /// `amber-gold` paleti.
  static const amberGold = amberGoldPalette;

  /// `graphite-mono` paleti.
  static const graphiteMono = graphiteMonoPalette;

  /// Tüm hazır paletler.
  static const List<UxiPalette> all = [
    cupertinoBlue,
    materialViolet,
    emeraldMint,
    sunsetCoral,
    amberGold,
    graphiteMono,
  ];
}
