import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:portfolio_app/core/constant/sizes.dart';
import 'package:portfolio_app/core/theme/app_theme.dart';
import 'package:portfolio_app/core/utils/responsive.dart';

class EducationSection extends StatelessWidget {
  const EducationSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSizes.lg),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isMobile = constraints.maxWidth < 800;

          if (isMobile) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const EducationCard(
                  title: "Bachelor of Computer Applications (BCA)",
                  subtitle: "CGPA: 8.05 • 2023 - 2026",
                  description:
                      "Completed Bachelor of Computer Applications with a strong foundation in software development, programming, database management, and mobile application development. Focused on Flutter development and built real-world applications using Dart, GetX, Firebase, and REST APIs.",
                  icon: Icons.school_rounded,
                ),
                const SizedBox(height: 24),
                const EducationCard(
                  title: "Higher Secondary Education (Science)",
                  subtitle: "Science Stream • 2021 - 2023",
                  description:
                      "Completed Higher Secondary Education in Science, developing analytical thinking, problem-solving abilities, and a strong understanding of mathematics and scientific concepts. This academic foundation significantly improved my logical reasoning and prepared me for advanced programming.",
                  icon: Icons.science_rounded,
                ),
              ],
            ).animate().fadeIn(duration: 800.ms).slideY(begin: 0.1);
          } else {
            return IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Expanded(
                    child: EducationCard(
                      title: "Bachelor of Computer Applications (BCA)",
                      subtitle: "CGPA: 8.05 • 2023 - 2026",
                      description:
                          "Completed Bachelor of Computer Applications with a strong foundation in software development, programming, database management, and mobile application development. Focused on Flutter development and built real-world applications using Dart, GetX, Firebase, and REST APIs.",
                      icon: Icons.school_rounded,
                    ),
                  ),
                  const SizedBox(width: 24),
                  const Expanded(
                    child: EducationCard(
                      title: "Higher Secondary Education (Science)",
                      subtitle: "Science Stream • 2021 - 2023",
                      description:
                          "Completed Higher Secondary Education in Science, developing analytical thinking, problem-solving abilities, and a strong understanding of mathematics and scientific concepts. This academic foundation significantly improved my logical reasoning and prepared me for advanced programming.",
                      icon: Icons.science_rounded,
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn(duration: 800.ms).slideY(begin: 0.1);
          }
        },
      ),
    );
  }
}

class EducationCard extends StatelessWidget {
  const EducationCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.icon,
  });

  final String title;
  final String subtitle;
  final String description;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: AppTheme.background,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.accent.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: AppTheme.accent, size: 32),
          ),
          const SizedBox(height: 24),
          Text(
            title,
            style: TextStyle(
              fontSize: ResponsiveText.scale(20),
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            subtitle,
            style: TextStyle(
              fontSize: ResponsiveText.scale(14),
              fontWeight: FontWeight.w600,
              color: AppTheme.accent,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            description,
            style: TextStyle(
              fontSize: ResponsiveText.scale(14),
              height: 1.6,
              color: AppTheme.secondaryText,
            ),
          ),
        ],
      ),
    );
  }
}
