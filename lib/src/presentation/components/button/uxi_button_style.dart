import 'package:flutter/widgets.dart';

import '../../../domain/tokens/uxi_color_tokens.dart';
import '../../../domain/tokens/uxi_radius_tokens.dart';

/// Butonun görünümü.
enum UxiButtonVariant {
  /// Ana renkle dolu; sayfadaki en önemli eylem.
  filled,

  /// Ana rengin yumuşak tonu.
  tonal,

  /// Cam yüzey.
  glass,

  /// Yalnızca çerçeve.
  outlined,

  /// Zeminsiz ve çerçevesiz.
  ghost,
}

/// Butonun boyutu. Ölçüler web ile aynıdır.
enum UxiButtonSize {
  /// Çok küçük.
  xs(height: 28, horizontalPadding: 10, verticalPadding: 4, fontSize: 12.16),

  /// Küçük.
  sm(height: 34, horizontalPadding: 14, verticalPadding: 6, fontSize: 13.28),

  /// Orta.
  md(height: 40, horizontalPadding: 18, verticalPadding: 8, fontSize: 14.4),

  /// Büyük.
  lg(height: 48, horizontalPadding: 24, verticalPadding: 10, fontSize: 15.68);

  const UxiButtonSize({
    required this.height,
    required this.horizontalPadding,
    required this.verticalPadding,
    required this.fontSize,
  });

  /// En düşük yükseklik.
  final double height;

  /// Yatay iç boşluk.
  final double horizontalPadding;

  /// Dikey iç boşluk.
  final double verticalPadding;

  /// Yazı boyutu.
  final double fontSize;

  /// Bu boyuta uygun köşe yuvarlaklığı.
  double radius(UxiRadiusTokens tokens) => switch (this) {
        UxiButtonSize.xs => tokens.sm,
        UxiButtonSize.sm || UxiButtonSize.md => tokens.md,
        UxiButtonSize.lg => tokens.lg,
      };
}

/// Butonun belirli bir andaki renkleri.
class UxiButtonStyle {
  const UxiButtonStyle._({
    required this.background,
    required this.foreground,
    this.border = _transparent,
    this.shadows = const [],
  });

  /// Görünüm ve hover durumuna göre renkleri seçer.
  factory UxiButtonStyle.resolve({
    required UxiButtonVariant variant,
    required UxiColorTokens colors,
    required bool hovered,
  }) {
    final primary = Color(colors.primary);
    final textPrimary = Color(colors.textPrimary);
    final hoverBorder = hovered ? primary : Color(colors.borderStrong);
    final hoverTonal = hovered ? Color(colors.surfaceTonal) : _transparent;

    return switch (variant) {
      UxiButtonVariant.filled => UxiButtonStyle._(
          background: hovered ? Color(colors.primaryHover) : primary,
          foreground: Color(colors.onPrimary),
          shadows: [
            BoxShadow(
              color: Color(colors.accentGlow),
              blurRadius: hovered ? 24 : 18,
              spreadRadius: -4,
              offset: Offset(0, hovered ? 10 : 6),
            ),
          ],
        ),
      UxiButtonVariant.tonal => UxiButtonStyle._(
          background: hovered
              ? Color.alphaBlend(
                  primary.withAlpha(_tonalHoverAlpha),
                  Color(colors.primaryContainer),
                )
              : Color(colors.primaryContainer),
          foreground: Color(colors.onPrimaryContainer),
        ),
      UxiButtonVariant.glass => UxiButtonStyle._(
          background: hovered ? Color(colors.surfaceGlassHover) : _transparent,
          foreground: textPrimary,
          border: hoverBorder,
        ),
      UxiButtonVariant.outlined => UxiButtonStyle._(
          background: hoverTonal,
          foreground: textPrimary,
          border: hoverBorder,
        ),
      UxiButtonVariant.ghost => UxiButtonStyle._(
          background: hoverTonal,
          foreground: hovered ? textPrimary : Color(colors.textSecondary),
        ),
    };
  }

  static const _transparent = Color(0x00000000);
  static const _tonalHoverAlpha = 20; // yaklaşık %8

  /// Zemin rengi.
  final Color background;

  /// Yazı ve ikon rengi.
  final Color foreground;

  /// Kenarlık rengi.
  final Color border;

  /// Gölgeler.
  final List<BoxShadow> shadows;
}
