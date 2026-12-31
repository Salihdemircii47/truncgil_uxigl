import 'package:flutter/material.dart';
import 'package:truncgil_uxigl/truncgil_uxigl.dart';

import 'button_showcase.dart';
import 'palette_picker.dart';

/// Cam yüzeyi renkli bir arka plan üzerinde gösterir.
class GlassDemoPage extends StatelessWidget {
  const GlassDemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Stack(
        children: [
          Center(
            child: SizedBox(width: 640, height: 720, child: _Background()),
          ),
          Center(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(16),
              child: SizedBox(width: 420, child: _GlassCard()),
            ),
          ),
        ],
      ),
    );
  }
}

class _GlassCard extends StatelessWidget {
  const _GlassCard();

  @override
  Widget build(BuildContext context) {
    final controller = UxiThemeProvider.of(context);
    final settings = controller.settings;
    final spacing = context.uxi.spacing;

    return UxiGlassSurface(
      padding: EdgeInsets.all(spacing.space6),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'uxiGL Flutter',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          SizedBox(height: spacing.space5),
          const Text('Tema'),
          SizedBox(height: spacing.space2),
          SegmentedButton<UxiThemeMode>(
            showSelectedIcon: false,
            segments: const [
              ButtonSegment(value: UxiThemeMode.light, label: Text('Açık')),
              ButtonSegment(value: UxiThemeMode.dark, label: Text('Koyu')),
              ButtonSegment(value: UxiThemeMode.system, label: Text('Sistem')),
            ],
            selected: {settings.mode},
            onSelectionChanged: (value) => controller.setMode(value.first),
          ),
          SizedBox(height: spacing.space5),
          const Text('Palet'),
          SizedBox(height: spacing.space2),
          const PalettePicker(),
          SizedBox(height: spacing.space5),
          const Text('Butonlar'),
          SizedBox(height: spacing.space2),
          const ButtonShowcase(),
          SizedBox(height: spacing.space5),
          const Text('Cam efekti'),
          SizedBox(height: spacing.space2),
          SegmentedButton<UxiPerformanceTier>(
            showSelectedIcon: false,
            segments: const [
              ButtonSegment(
                value: UxiPerformanceTier.high,
                label: Text('Yüksek'),
              ),
              ButtonSegment(
                value: UxiPerformanceTier.balanced,
                label: Text('Dengeli'),
              ),
              ButtonSegment(
                value: UxiPerformanceTier.reduced,
                label: Text('Kapalı'),
              ),
            ],
            selected: {settings.performanceTier},
            onSelectionChanged: (value) =>
                controller.setPerformanceTier(value.first),
          ),
        ],
      ),
    );
  }
}

class _Background extends StatelessWidget {
  const _Background();

  @override
  Widget build(BuildContext context) {
    return const Stack(
      children: [
        Align(
          alignment: Alignment(-0.4, -0.5),
          child: _Circle(size: 260, color: Color(0xFF2997FF)),
        ),
        Align(
          alignment: Alignment(0.4, 0.1),
          child: _Circle(size: 220, color: Color(0xFFFB7185)),
        ),
        Align(
          alignment: Alignment(-0.2, 0.7),
          child: _Circle(size: 200, color: Color(0xFF34D399)),
        ),
      ],
    );
  }
}

class _Circle extends StatelessWidget {
  const _Circle({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}
