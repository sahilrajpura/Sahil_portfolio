import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:portfolio_app/core/constant/sizes.dart';
import 'package:portfolio_app/core/theme/app_theme.dart';
import 'package:portfolio_app/core/utils/responsive.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

Widget hero() {
  return Padding(
    padding: EdgeInsets.symmetric(horizontal: AppSizes.lg),
    child: LayoutBuilder(
      builder: (context, box) {
        final bool isWide = box.maxWidth > 900;
        final bool isMobile = box.maxWidth < 600;

        return isWide
            ? Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    flex: 5,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _heroText(isMobile: false),
                        const SizedBox(height: 48),
                        _statsRow(isMobile: false),
                      ],
                    ).animate().fadeIn(duration: 900.ms).slideX(begin: -0.05),
                  ),
                  const SizedBox(width: 40),
                  Expanded(
                    flex: 4,
                    child: _photo(isMobile: false).animate().scale(
                      begin: const Offset(0.95, 0.95),
                      end: const Offset(1, 1),
                      duration: 900.ms,
                    ),
                  ),
                ],
              )
            : Column(
                children: [
                  _photo(isMobile: isMobile).animate().scale(
                    begin: const Offset(0.95, 0.95),
                    end: const Offset(1, 1),
                    duration: 900.ms,
                  ),
                  const SizedBox(height: 32),
                  _heroText(isMobile: true),
                  const SizedBox(height: 32),
                  _statsRow(isMobile: true),
                ].animate().fadeIn(duration: 900.ms).slideY(begin: 0.05),
              );
      },
    ),
  );
}

// ================= HERO TEXT =================
Widget _heroText({required bool isMobile}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        "Hello, I'm",
        style: TextStyle(
          fontSize: ResponsiveText.scale(20),
          fontWeight: FontWeight.w500,
          color: Colors.white,
        ),
      ),
      const SizedBox(height: 8),
      Text(
        "Sahil Rajpura",
        style: TextStyle(
          fontSize: ResponsiveText.scale(isMobile ? 36 : 54),
          fontWeight: FontWeight.bold,
          color: Colors.white,
          height: 1.1,
        ),
      ),
      const SizedBox(height: 8),
      Text(
            "Flutter Developer",
            style: TextStyle(
              fontSize: ResponsiveText.scale(isMobile ? 24 : 32),
              fontWeight: FontWeight.bold,
              color: Colors.transparent,
            ),
          )
          .animate(onPlay: (controller) => controller.repeat())
          .shimmer(duration: 3.seconds, color: AppTheme.accent, angle: 1),
      const SizedBox(height: 16),
      Text(
        "I am skilled in Flutter and Dart, with experience in REST API integration and building responsive cross-platform applications.",
        textAlign: TextAlign.left,
        style: TextStyle(
          fontSize: ResponsiveText.scale(16),
          height: 1.6,
          color: AppTheme.secondaryText,
        ),
      ),
    ],
  );
}

// ================= STATS =================
Widget _statsRow({required bool isMobile}) {
  return Wrap(
    alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
    spacing: isMobile ? 16 : 32,
    runSpacing: 16,
    children: [
      _statItem("2+", "Years of\nExperience", isMobile: isMobile),
      _statItem("10+", "Projects\nCompleted", isMobile: isMobile),
      if (!isMobile)
        _statItem("100%", "Client\nSatisfaction", isMobile: isMobile),
    ],
  );
}

Widget _statItem(String number, String label, {required bool isMobile}) {
  return Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Text(
        number,
        style: TextStyle(
          fontSize: isMobile ? 28 : 36,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
      const SizedBox(width: 8),
      Text(
        label,
        style: TextStyle(
          fontSize: isMobile ? 12 : 14,
          color: AppTheme.secondaryText,
          height: 1.3,
        ),
      ),
    ],
  );
}

// ================= PHOTO =================
Widget _photo({required bool isMobile}) {
  final size = isMobile ? 250.0 : 400.0;
  return Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      border: Border.all(color: AppTheme.accent, width: 4), // Orange border
      boxShadow: [
        BoxShadow(
          color: AppTheme.accent.withValues(alpha: 0.2),
          blurRadius: 15, // Reduced from 40 for better performance
          spreadRadius: 2, // Reduced from 10 for better performance
        ),
      ],
      image: DecorationImage(
        image: ResizeImage(
          const AssetImage('lib/assets/images/profile.jpg'),
          width: 800, // Downsamples the image to prevent lag on web
        ),
        fit: BoxFit.cover,
      ),
    ),
  );
}
