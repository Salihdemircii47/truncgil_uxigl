import 'package:flutter/widgets.dart';

import 'uxi_theme_controller.dart';

/// [UxiThemeController]'ı alt widget'lara ulaştırır.
///
/// Tema değişince onu dinleyen widget'lar yeniden çizilir.
class UxiThemeProvider extends InheritedNotifier<UxiThemeController> {
  /// `MaterialApp`'in üstüne yerleştirilir.
  const UxiThemeProvider({
    super.key,
    required UxiThemeController controller,
    required super.child,
  }) : super(notifier: controller);

  /// En yakın controller'ı bulur ve değişikliklerini dinler.
  static UxiThemeController of(BuildContext context) {
    final provider =
        context.dependOnInheritedWidgetOfExactType<UxiThemeProvider>();
    final controller = provider?.notifier;
    if (controller == null) {
      throw FlutterError(
        'UxiThemeProvider bulunamadı. MaterialApp widget\'ını '
        'UxiThemeProvider ile sarmalayın.',
      );
    }
    return controller;
  }
}
