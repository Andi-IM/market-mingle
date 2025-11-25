import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class LinkButton extends StatefulWidget {
  final String text;
  final VoidCallback? onPressed;
  final TextStyle? textStyle;
  final bool? noHover;

  const LinkButton({
    required this.text,
    super.key,
    this.onPressed,
    this.textStyle,
    this.noHover,
  });

  @override
  State<LinkButton> createState() => _LinkButtonState();
}

class _LinkButtonState extends State<LinkButton> {
  bool _isHovering = false;

  @override
  Widget build(BuildContext context) {
    // Define the normal (natural) color for the link.
    // Using Colors.blue is a common convention for clickable links.
    final Color normalColor = ShadTheme.of(context).colorScheme.foreground;

    // Define the hover color, which is the primary color from the theme.
    final Color hoverColor = ShadTheme.of(context).colorScheme.primary;

    return MouseRegion(
      onEnter: (PointerEvent details) {
        if (!_isHovering) {
          setState(() {
            _isHovering = true;
          });
        }
      },
      onExit: (PointerEvent details) {
        if (_isHovering) {
          setState(() {
            _isHovering = false;
          });
        }
      },
      cursor: SystemMouseCursors.click, // Indicate clickable behavior
      child: GestureDetector(
        onTap: widget.onPressed,
        child: Text(
          widget.text,
          style: widget.textStyle != null
              ? widget.textStyle?.copyWith(
                  color: widget.noHover == true
                      ? normalColor
                      : _isHovering
                      ? hoverColor
                      : normalColor,
                )
              : TextStyle(
                  color: _isHovering ? hoverColor : normalColor,
                  decoration:
                      TextDecoration.underline, // Underline to signify a link
                ),
        ),
      ),
    );
  }
}
