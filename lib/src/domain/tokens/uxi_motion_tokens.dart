/// Animasyon süreleri.
class UxiMotionTokens {
  /// Animasyon sürelerini oluşturur.
  const UxiMotionTokens({
    this.fast = const Duration(milliseconds: 160),
    this.normal = const Duration(milliseconds: 280),
  });

  /// Hover ve basma gibi kısa geçişler.
  final Duration fast;

  /// Açılma ve kapanma gibi normal geçişler.
  final Duration normal;

  @override
  bool operator ==(Object other) =>
      other is UxiMotionTokens && other.fast == fast && other.normal == normal;

  @override
  int get hashCode => Object.hash(fast, normal);
}
