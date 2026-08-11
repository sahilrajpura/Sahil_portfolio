import 'package:flutter/material.dart';
import 'package:portfolio_app/core/constant/sizes.dart';
import 'package:portfolio_app/core/theme/app_theme.dart';
import 'package:portfolio_app/core/utils/responsive.dart';
import 'package:flutter_animate/flutter_animate.dart';

Widget aboutText() {
  return Padding(
    padding: EdgeInsets.symmetric(horizontal: AppSizes.lg),
    child: LayoutBuilder(
      builder: (context, constraints) {
        final bool isMobile = constraints.maxWidth < 900;

        final String text =
            "I am a Flutter Developer with 2+ years of hands-on experience in Flutter "
            "development, building modern, responsive, and scalable applications using "
            "Flutter and Dart. I have practical experience with REST API integration, "
            "state management using GetX, Firebase services, and creating clean, "
            "maintainable code for real-world applications.\n\n"
            "I completed my BCA and have continuously improved my skills by developing "
            "real-world projects such as e-commerce and management applications. I focus "
            "on writing reusable widgets, following clean coding practices, and delivering "
            "smooth user experiences across different screen sizes.\n\n"
            "I enjoy developing cross-platform applications for Android, iOS, Web, and "
            "macOS. I am passionate about learning new technologies, improving my problem-"
            "solving abilities, and growing as a professional Flutter Developer while "
            "building impactful digital solutions.";

        return _aboutContent(text, isMobile: isMobile);
      },
    ),
  );
}

Widget _aboutContent(String text, {required bool isMobile}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        text,
        style: TextStyle(
          fontSize: ResponsiveText.scale(16),
          height: 1.8,
          color: AppTheme.secondaryText,
        ),
      ),
    ],
  ).animate().fadeIn(duration: 900.ms).slideX(begin: 0.1);
}
