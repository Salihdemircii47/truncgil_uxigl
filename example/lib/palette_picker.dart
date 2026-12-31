import 'package:flutter/material.dart';
import 'package:truncgil_uxigl/truncgil_uxigl.dart';

/// Hazır paletleri ve özel renk örneğini listeler.
class PalettePicker extends StatelessWidget {
  const PalettePicker({super.key});

  static const _customSeed = 0xFF7C3AED;

  @override
  Widget build(BuildContext context) {
    final controller = UxiThemeProvider.of(context);
    final settings = controller.settings;
    final spacing = context.uxi.spacing;

    return Wrap(
      spacing: spacing.space2,
      runSpacing: spacing.space2,
      children: [
        for (final palette in controller.preset.palettes)
          ChoiceChip(
            avatar: CircleAvatar(
              backgroundColor: Color(palette.light.primary),
            ),
            showCheckmark: false,
            label: Text(palette.name),
            selected:
                settings.customSeed == null && settings.paletteId == palette.id,
            onSelected: (_) => controller.selectPalette(palette.id),
          ),
        ChoiceChip(
          avatar: const CircleAvatar(backgroundColor: Color(_customSeed)),
          showCheckmark: false,
          label: const Text('Özel renk'),
          selected: settings.customSeed != null,
          onSelected: (_) => controller.setCustomSeed(_customSeed),
        ),
      ],
    );
  }
}
