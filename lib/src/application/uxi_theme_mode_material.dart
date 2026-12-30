import 'package:flutter/material.dart';

import '../domain/theme/uxi_theme_mode.dart';

/// [UxiThemeMode]'u `MaterialApp`'in anladığı türe çevirir.
extension UxiThemeModeMaterial on UxiThemeMode {
  /// Karşılık gelen Material tema modu.
  ThemeMode get material => switch (this) {
        UxiThemeMode.light => ThemeMode.light,
        UxiThemeMode.dark => ThemeMode.dark,
        UxiThemeMode.system => ThemeMode.system,
      };
}
