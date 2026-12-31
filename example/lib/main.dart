import 'package:flutter/material.dart';
import 'package:truncgil_uxigl/truncgil_uxigl.dart';

import 'glass_demo_page.dart';

void main() => runApp(const ExampleApp());

/// Demo uygulaması.
class ExampleApp extends StatefulWidget {
  const ExampleApp({super.key});

  @override
  State<ExampleApp> createState() => _ExampleAppState();
}

class _ExampleAppState extends State<ExampleApp> {
  final _controller = UxiThemeController(
    storage: InMemoryUxiThemeStorage(),
    registry: UxiThemePresetRegistry(fallback: const UxiDefaultThemePreset()),
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return UxiThemeProvider(
      controller: _controller,
      child: Builder(
        builder: (context) {
          final controller = UxiThemeProvider.of(context);
          return MaterialApp(
            title: 'uxiGL Flutter',
            debugShowCheckedModeBanner: false,
            themeMode: controller.settings.mode.material,
            theme: _theme(controller, Brightness.light),
            darkTheme: _theme(controller, Brightness.dark),
            home: const GlassDemoPage(),
          );
        },
      ),
    );
  }

  ThemeData _theme(UxiThemeController controller, Brightness brightness) {
    final palette = controller.palette;
    final colors =
        brightness == Brightness.light ? palette.light : palette.dark;
    return ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: Color(colors.primary),
        brightness: brightness,
      ).copyWith(
        primary: Color(colors.primary),
        onPrimary: Color(colors.onPrimary),
        secondaryContainer: Color(colors.primary),
        onSecondaryContainer: Color(colors.onPrimary),
        onSurface: Color(colors.textPrimary),
      ),
      scaffoldBackgroundColor: Color(colors.bgCanvas),
      extensions: [
        UxiThemeData.fromPreset(
          controller.preset,
          colors: colors,
          performanceTier: controller.settings.performanceTier,
        ),
      ],
    );
  }
}
