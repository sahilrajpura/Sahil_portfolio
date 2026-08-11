import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:portfolio_app/core/theme/app_theme.dart';
import 'package:portfolio_app/core/utils/responsive.dart';

Widget sectionTitle(String text) {
  return Column(
    children: [
      Text(
        text,
        style: TextStyle(
          fontSize: ResponsiveText.scale(22),
          fontWeight: FontWeight.bold,
          color: AppTheme.primaryText,
        ),
      ),
      const SizedBox(height: 8),
      Container(
        width: 120,
        height: 2,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.transparent,
              AppTheme.primaryText.withValues(alpha: 0.6),
              Colors.transparent,
            ],
          ),
        ),
      ),
    ],
  ).animate().fadeIn(duration: 600.ms).slideY(begin: 0.3);
}
