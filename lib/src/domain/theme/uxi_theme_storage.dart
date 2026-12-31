import 'uxi_theme_settings.dart';

/// Tema tercihlerini saklama sözleşmesi.
///
/// Nereye kaydedileceğini bu arayüzü uygulayan sınıf belirler.
abstract interface class UxiThemeStorage {
  /// Kayıtlı tercihleri döndürür; kayıt yoksa `null`.
  Future<UxiThemeSettings?> load();

  /// Tercihleri kaydeder.
  Future<void> save(UxiThemeSettings settings);
}
