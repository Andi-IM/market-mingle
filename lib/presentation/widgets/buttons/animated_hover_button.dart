import 'package:flutter/material.dart';

class ShadButtonWithAnimation extends StatefulWidget {
  final VoidCallback onPressed;
  final Widget child;
  final Color backgroundColor;
  final Color hoverColor;
  final EdgeInsetsGeometry? padding;
  final BorderRadius borderRadius;
  final Duration duration;

  const ShadButtonWithAnimation({
    super.key,
    required this.onPressed,
    required this.child,
    this.padding,
    this.backgroundColor = Colors.blue,
    this.hoverColor = const Color(0x33FFFFFF),
    this.borderRadius = const BorderRadius.all(Radius.circular(8)),
    this.duration = const Duration(milliseconds: 300),
  });

  @override
  State<ShadButtonWithAnimation> createState() =>
      _ShadButtonWithAnimationState();
}

class _ShadButtonWithAnimationState extends State<ShadButtonWithAnimation> {
  bool _isHovered = false;

  void _handleHover(bool isHovered) {
    setState(() {
      _isHovered = isHovered;
    });
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return ClipRRect(
          borderRadius: widget.borderRadius,
          child: MouseRegion(
            onEnter: (_) => _handleHover(true),
            onExit: (_) => _handleHover(false),
            child: GestureDetector(
              onTap: widget.onPressed,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Builder(
                    builder: (context) {
                      return Container(
                        padding:
                            widget.padding ??
                            EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: widget.backgroundColor,
                          borderRadius: widget.borderRadius,
                        ),
                        child: widget.child,
                      );
                    },
                  ),
                  Positioned(
                    left: 0,
                    top: 0,
                    bottom: 0,
                    child: AnimatedContainer(
                      duration: widget.duration,
                      width: _isHovered ? 940 : 0,
                      decoration: BoxDecoration(
                        color: widget.hoverColor,
                        borderRadius: widget.borderRadius,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
