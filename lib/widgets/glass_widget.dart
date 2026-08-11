import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:portfolio_app/core/constant/sizes.dart';
import 'package:portfolio_app/core/theme/app_theme.dart';

class GlassCard extends StatelessWidget {
  final Widget child;

  const GlassCard({super.key, required this.child, BorderRadius? borderRadius});

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Listen to theme changes
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return ClipRRect(
      borderRadius: BorderRadius.circular(AppSizes.radiusLg),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppSizes.radiusLg),
            color: isDark 
                ? Colors.black.withValues(alpha: 0.25)
                : Colors.white.withValues(alpha: 0.06),
            border: Border.all(
              color: isDark 
                  ? Colors.white.withValues(alpha: 0.1) 
                  : Colors.white.withValues(alpha: 0.55),
              width: 0.8,
            ),
            boxShadow: [
              if (isDark)
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.3),
                  blurRadius: 25,
                  offset: const Offset(0, 12),
                )
              else
                BoxShadow(
                  color: Colors.white.withValues(alpha: 0.45),
                  blurRadius: 40,
                  spreadRadius: 10,
                ),
            ],
          ),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppSizes.radiusLg),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: isDark
                    ? [
                        Colors.white.withValues(alpha: 0.05),
                        Colors.transparent,
                      ]
                    : [
                        Colors.white.withValues(alpha: 0.55),
                        const Color(0xFFB3E5FC).withValues(alpha: 0.20),
                        Colors.transparent,
                      ],
              ),
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}
