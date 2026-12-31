import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../../../application/uxi_theme_data.dart';
import '../../foundation/uxi_focus_ring.dart';
import '../../foundation/uxi_glass_surface.dart';
import 'uxi_button_style.dart';

/// uxiGL butonu.
///
/// [onPressed] `null` ise buton devre dışı kalır.
class UxiButton extends StatefulWidget {
  /// Buton oluşturur.
  const UxiButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.variant = UxiButtonVariant.filled,
    this.size = UxiButtonSize.md,
    this.pill = false,
    this.expand = false,
    this.semanticLabel,
    this.focusNode,
    this.autofocus = false,
  });

  /// Buton yazısı.
  final String label;

  /// Basılınca çalışır.
  final VoidCallback? onPressed;

  /// Yazının solundaki ikon.
  final IconData? icon;

  /// Görünüm.
  final UxiButtonVariant variant;

  /// Boyut.
  final UxiButtonSize size;

  /// Kenarları tam yuvarlak yapar.
  final bool pill;

  /// Bulunduğu alanın genişliğini doldurur.
  final bool expand;

  /// Ekran okuyucunun [label] yerine okuyacağı metin.
  final String? semanticLabel;

  /// Odağı dışarıdan yönetmek için.
  final FocusNode? focusNode;

  /// Sayfa açılınca odaklansın mı?
  final bool autofocus;

  @override
  State<UxiButton> createState() => _UxiButtonState();
}

class _UxiButtonState extends State<UxiButton> {
  static const _curve = Cubic(0.22, 1, 0.36, 1);
  static const _pressedScale = 0.965;
  static const _disabledOpacity = 0.48;

  bool _hovered = false;
  bool _focused = false;
  bool _pressed = false;

  bool get _enabled => widget.onPressed != null;

  void _activate() => widget.onPressed?.call();

  @override
  Widget build(BuildContext context) {
    final uxi = context.uxi;
    final radius =
        widget.pill ? uxi.radius.full : widget.size.radius(uxi.radius);
    final duration = MediaQuery.maybeDisableAnimationsOf(context) ?? false
        ? Duration.zero
        : uxi.motion.fast;

    return Semantics(
      container: true,
      button: true,
      enabled: _enabled,
      label: widget.semanticLabel ?? widget.label,
      onTap: _enabled ? _activate : null,
      child: FocusableActionDetector(
        enabled: _enabled,
        focusNode: widget.focusNode,
        autofocus: widget.autofocus,
        mouseCursor:
            _enabled ? SystemMouseCursors.click : SystemMouseCursors.forbidden,
        onShowFocusHighlight: (value) => setState(() => _focused = value),
        actions: {
          ActivateIntent: CallbackAction<ActivateIntent>(
            onInvoke: (_) => _activate(),
          ),
          // Web'de Enter tuşu bu eylemi gönderir.
          ButtonActivateIntent: CallbackAction<ButtonActivateIntent>(
            onInvoke: (_) => _activate(),
          ),
        },
        child: MouseRegion(
          onEnter: (_) => setState(() => _hovered = true),
          onExit: (_) => setState(() => _hovered = false),
          child: GestureDetector(
            excludeFromSemantics: true,
            onTap: _enabled ? _activate : null,
            onTapDown: _enabled ? (_) => setState(() => _pressed = true) : null,
            onTapUp: _enabled ? (_) => setState(() => _pressed = false) : null,
            onTapCancel:
                _enabled ? () => setState(() => _pressed = false) : null,
            child: AnimatedScale(
              scale: _pressed && _enabled ? _pressedScale : 1,
              duration: duration,
              curve: _curve,
              child: Opacity(
                opacity: _enabled ? 1 : _disabledOpacity,
                child: UxiFocusRing(
                  visible: _focused && _enabled,
                  radius: radius,
                  child: _buildSurface(context, radius, duration),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSurface(BuildContext context, double radius, Duration duration) {
    final size = widget.size;
    final style = UxiButtonStyle.resolve(
      variant: widget.variant,
      colors: context.uxi.colors,
      hovered: _hovered && _enabled,
    );
    final surface = AnimatedContainer(
      duration: duration,
      curve: _curve,
      constraints: BoxConstraints(minHeight: size.height),
      padding: EdgeInsets.symmetric(
        horizontal: size.horizontalPadding,
        vertical: size.verticalPadding,
      ),
      decoration: BoxDecoration(
        color: style.background,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: style.border),
        boxShadow: style.shadows,
      ),
      child: _buildContent(context, style.foreground),
    );
    if (widget.variant != UxiButtonVariant.glass) return surface;

    return UxiGlassSurface(
      padding: EdgeInsets.zero,
      radius: radius,
      child: surface,
    );
  }

  Widget _buildContent(BuildContext context, Color color) {
    final fontSize = widget.size.fontSize;
    return Row(
      mainAxisSize: widget.expand ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (widget.icon != null) ...[
          Icon(widget.icon, size: fontSize * 1.25, color: color),
          SizedBox(width: context.uxi.spacing.space2),
        ],
        Flexible(
          child: ExcludeSemantics(
            child: Text(
              widget.label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: color,
                fontSize: fontSize,
                fontWeight: FontWeight.w600,
                height: 1.25,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
