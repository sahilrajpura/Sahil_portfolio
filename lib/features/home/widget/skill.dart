import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:portfolio_app/core/constant/sizes.dart';
import 'package:portfolio_app/core/theme/app_theme.dart';
import 'package:portfolio_app/core/utils/responsive.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

Widget skills(BuildContext context) {
  final List<Map<String, dynamic>> skillsData = [
    {
      "icon": Icons.flutter_dash_rounded,
      "title": "Flutter",
      "desc": "Building scalable Flutter applications with Dart.",
    },
    {
      "icon": Icons.api_rounded,
      "title": "REST API",
      "desc": "Integrating REST APIs and handling backend data.",
    },
    {
      "icon": Icons.phone_android_rounded,
      "title": "Responsive UI",
      "desc": "Designing clean UI for all screen sizes.",
    },
    {
      "icon": Icons.devices_rounded,
      "title": "Cross Platform",
      "desc": "Apps for Android, iOS, Web, and macOS.",
    },
    {
      "icon": Icons.layers_rounded,
      "title": "State Management",
      "desc": "Managing state for performance and scalability.",
    },
    {
      "icon": Icons.code_rounded,
      "title": "Clean Code",
      "desc": "Writing reusable and maintainable Flutter code.",
    }
  ];

  return Padding(
    padding: EdgeInsets.symmetric(horizontal: AppSizes.lg),
    child: LayoutBuilder(
      builder: (context, constraints) {
        final bool isMobile = constraints.maxWidth < 600;
        final bool isTablet = constraints.maxWidth >= 600 && constraints.maxWidth < 1100;
        final bool isDesktop = constraints.maxWidth >= 1100;

        int crossAxisCount;
        double childAspectRatio;

        if (isDesktop) {
          crossAxisCount = 6;
          childAspectRatio = 0.9; // Reduced height
        } else if (isTablet) {
          crossAxisCount = 3;
          childAspectRatio = 0.9;
        } else {
          crossAxisCount = 2; // 2 columns for mobile
          childAspectRatio = 0.85;
        }

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: skillsData.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            mainAxisSpacing: 24,
            crossAxisSpacing: 24,
            childAspectRatio: childAspectRatio,
          ),
          itemBuilder: (context, index) {
            final data = skillsData[index];
            return _SkillCard(
              icon: data['icon'],
              title: data['title'],
              description: data['desc'],
              index: index,
            );
          },
        );
      },
    ),
  );
}

class _SkillCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final String description;
  final int index;

  const _SkillCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.index,
  });

  @override
  State<_SkillCard> createState() => _SkillCardState();
}

class _SkillCardState extends State<_SkillCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onHover: (val) => setState(() => _isHovered = val),
      onTap: () {}, // For mobile tap feedback
      borderRadius: BorderRadius.circular(16),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        transform: Matrix4.identity()..scale(_isHovered ? 1.05 : 1.0),
        transformAlignment: Alignment.center,
        padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
        decoration: BoxDecoration(
          color: _isHovered ? AppTheme.accent.withOpacity(0.05) : AppTheme.glassColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: _isHovered ? AppTheme.accent : AppTheme.glassBorder,
            width: 1.5,
          ),
          boxShadow: _isHovered ? [
            BoxShadow(
              color: AppTheme.accent.withOpacity(0.2),
              blurRadius: 12,
              offset: const Offset(0, 4),
            )
          ] : null,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ShaderMask(
              shaderCallback: (Rect bounds) {
                return AppTheme.accentGradient.createShader(bounds);
              },
              child: Icon(
                widget.icon,
                size: 36,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              widget.title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: ResponsiveText.scale(16),
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: Text(
                widget.description,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: ResponsiveText.scale(12),
                  fontWeight: FontWeight.w400,
                  color: Colors.white70,
                  height: 1.4,
                ),
              ),
            ),
          ],
        ),
      ).animate().fadeIn(duration: 500.ms, delay: (widget.index * 100).ms).slideY(begin: 0.1),
    );
  }
}
