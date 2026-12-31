import '../tokens/uxi_color_tokens.dart';

/// Açık ve koyu renkleri olan bir palet.
class UxiPalette {
  /// Palet oluşturur.
  const UxiPalette({
    required this.id,
    required this.name,
    required this.light,
    required this.dark,
  });

  /// Benzersiz kimlik, ör. `graphite-mono`.
  final String id;

  /// Kullanıcıya gösterilen ad.
  final String name;

  /// Açık mod renkleri.
  final UxiColorTokens light;

  /// Koyu mod renkleri.
  final UxiColorTokens dark;
}
