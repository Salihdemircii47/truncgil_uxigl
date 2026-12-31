import 'package:flutter/widgets.dart';

import '../../application/uxi_theme_data.dart';

/// Klavye odağındaki bileşenin çevresine halka çizer.
class UxiFocusRing extends StatelessWidget {
  /// Odak halkası oluşturur.
  const UxiFocusRing({
    super.key,
    required this.visible,
    required this.radius,
    required this.child,
  });

  /// Halka gösterilsin mi?
  final bool visible;

  /// [child]'ın köşe yuvarlaklığı.
  final double radius;

  /// Halkanın içindeki bileşen.
  final Widget child;

  static const double _gap = 4;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      fit: StackFit.passthrough,
      children: [
        child,
        if (visible)
          Positioned(
            left: -_gap,
            top: -_gap,
            right: -_gap,
            bottom: -_gap,
            child: IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(radius + _gap),
                  border: Border.all(
                    color: Color(context.uxi.colors.primary),
                    width: 2,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
