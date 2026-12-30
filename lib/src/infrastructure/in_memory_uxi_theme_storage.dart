import '../domain/theme/uxi_theme_settings.dart';
import '../domain/theme/uxi_theme_storage.dart';

/// Tercihleri yalnızca bellekte tutar; uygulama kapanınca silinir.
class InMemoryUxiThemeStorage implements UxiThemeStorage {
  /// İsteğe bağlı bir başlangıç kaydıyla oluşturur.
  InMemoryUxiThemeStorage([this._settings]);

  UxiThemeSettings? _settings;

  @override
  Future<UxiThemeSettings?> load() async => _settings;

  @override
  Future<void> save(UxiThemeSettings settings) async {
    _settings = settings;
  }
}
