import 'package:flutter/material.dart';
import 'package:truncgil_uxigl/truncgil_uxigl.dart';

/// Buton görünümlerini, boyutlarını ve devre dışı durumu gösterir.
class ButtonShowcase extends StatefulWidget {
  const ButtonShowcase({super.key});

  @override
  State<ButtonShowcase> createState() => _ButtonShowcaseState();
}

class _ButtonShowcaseState extends State<ButtonShowcase> {
  int _count = 0;

  void _increment() => setState(() => _count++);

  @override
  Widget build(BuildContext context) {
    final spacing = context.uxi.spacing;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: spacing.space2,
          runSpacing: spacing.space2,
          children: [
            for (final variant in UxiButtonVariant.values)
              UxiButton(
                label: variant.name,
                variant: variant,
                onPressed: _increment,
              ),
            const UxiButton(label: 'devre dışı', onPressed: null),
          ],
        ),
        SizedBox(height: spacing.space3),
        Wrap(
          spacing: spacing.space2,
          runSpacing: spacing.space2,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            for (final size in UxiButtonSize.values)
              UxiButton(
                label: size.name,
                size: size,
                icon: Icons.add,
                variant: UxiButtonVariant.outlined,
                onPressed: _increment,
              ),
          ],
        ),
        SizedBox(height: spacing.space2),
        Text('Basılma sayısı: $_count'),
      ],
    );
  }
}
