import 'package:flutter/material.dart';
import 'package:visibility_detector/visibility_detector.dart';

class AnimateOnScroll extends StatefulWidget {
  final Widget child;

  const AnimateOnScroll({super.key, required this.child});

  @override
  State<AnimateOnScroll> createState() => _AnimateOnScrollState();
}

class _AnimateOnScrollState extends State<AnimateOnScroll> {
  bool _isVisible = false;

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: widget.key ?? UniqueKey(),
      onVisibilityChanged: (info) {
        if (!_isVisible && info.visibleFraction > 0.1) {
          setState(() {
            _isVisible = true;
          });
        }
      },
      child: _isVisible 
          ? widget.child 
          : Opacity(
              opacity: 0, 
              child: widget.child,
            ),
    );
  }
}
