import 'package:flutter/material.dart';
import 'package:portfolio_app/core/constant/sizes.dart';

import 'glass_widget.dart';

class CustomGlassButton extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;

  final EdgeInsetsGeometry? padding;
  final BorderRadius? borderRadius;

  final bool autoShrink;

  const CustomGlassButton({
    super.key,
    required this.child,
    this.onTap,
    this.padding,
    this.borderRadius,
    this.autoShrink = false,
  });

  @override
  State<CustomGlassButton> createState() => _CustomGlassButtonState();
}

class _CustomGlassButtonState extends State<CustomGlassButton> {
  bool isHover = false;

  bool get isMobile => MediaQuery.of(context).size.width < 600;

  @override
  Widget build(BuildContext context) {
    final BorderRadius btnRadius =
        widget.borderRadius ?? BorderRadius.circular(6);

    final EdgeInsetsGeometry resolvedPadding =
        widget.padding ??
        EdgeInsets.symmetric(
          horizontal: isMobile ? AppSizes.sm : AppSizes.md,
          vertical: isMobile ? AppSizes.xs : AppSizes.sm,
        );

    Widget button = MouseRegion(
      cursor: widget.onTap != null
          ? SystemMouseCursors.click
          : SystemMouseCursors.basic,
      onEnter: (_) {
        if (!isMobile) setState(() => isHover = true);
      },
      onExit: (_) {
        if (!isMobile) setState(() => isHover = false);
      },
      child: GestureDetector(
        onTap: widget.onTap,
        behavior: HitTestBehavior.translucent,
        child: AnimatedScale(
          scale: (!isMobile && isHover) ? 1.03 : 1.0,
          duration: Duration(milliseconds: 140),
          curve: Curves.easeOut,
          child: AnimatedContainer(
            duration: Duration(milliseconds: 140),
            curve: Curves.easeOut,
            decoration: BoxDecoration(
              borderRadius: btnRadius,
              boxShadow: (!isMobile && isHover)
                  ? [
                      BoxShadow(
                        color: Colors.white.withValues(alpha: 0.30),
                        blurRadius: 16,
                        spreadRadius: 2,
                      ),
                    ]
                  : [],
            ),
            child: GlassCard(
              borderRadius: btnRadius,
              child: Padding(
                padding: resolvedPadding,
                child: DefaultTextStyle.merge(
                  style: TextStyle(fontWeight: FontWeight.w500),
                  child: IconTheme.merge(
                    data: IconThemeData(size: 18),
                    child: widget.child,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );

    if (widget.autoShrink) {
      button = Flexible(
        child: FittedBox(fit: BoxFit.scaleDown, child: button),
      );
    }

    return button;
  }
}
