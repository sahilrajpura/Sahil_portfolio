import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:portfolio_app/core/constant/sizes.dart';
import 'package:portfolio_app/core/theme/app_theme.dart';
import 'package:portfolio_app/core/utils/responsive.dart';

Widget topBar(
  BuildContext context, {
  required VoidCallback onAbout,
  required VoidCallback onEducation,
  required VoidCallback onProjects,
  required VoidCallback onWhatCanIDo,
  required VoidCallback onContact,
  required VoidCallback onResume,
  required VoidCallback onMenuTap,
}) {
  final isMobile = MediaQuery.of(context).size.width < 900;
  
  return SafeArea(
    child: Padding(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? AppSizes.lg : AppSizes.xl,
        vertical: AppSizes.sm,
      ),
      child: isMobile
          ? _mobileTopBar(onMenuTap, onResume)
          : _desktopTopBar(
              onAbout: onAbout,
              onEducation: onEducation,
              onProjects: onProjects,
              onWhatCanIDo: onWhatCanIDo,
              onContact: onContact,
              onResume: onResume,
            ),
    ),
  );
}

Widget _logo() {
  return Text.rich(
    TextSpan(
      children: [
        TextSpan(
          text: "Sahil ",
          style: TextStyle(
            fontSize: ResponsiveText.scale(24),
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        TextSpan(
          text: "Rajpura",
          style: TextStyle(
            fontSize: ResponsiveText.scale(24),
            fontWeight: FontWeight.bold,
            color: AppTheme.accent, // Orange accent
          ),
        ),
      ],
    ),
  ).animate().fadeIn(duration: 500.ms).slideX(begin: -0.2);
}

Widget _mobileTopBar(VoidCallback onMenuTap, VoidCallback onResume) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      IconButton(
        onPressed: onMenuTap,
        icon: const Icon(Icons.menu_rounded, color: Colors.white, size: 28),
      ).animate().fadeIn(duration: 500.ms),
      
      _logo(),
      
      _primaryButton("Resume", onResume, isMobile: true)
          .animate()
          .fadeIn(duration: 500.ms),
    ],
  );
}

Widget _desktopTopBar({
  required VoidCallback onAbout,
  required VoidCallback onEducation,
  required VoidCallback onProjects,
  required VoidCallback onWhatCanIDo,
  required VoidCallback onContact,
  required VoidCallback onResume,
}) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      _logo(),
      
      // Center Links
      Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _NavLink(text: "Home", onTap: () {}, isActive: true), // Assuming top is Home
          _NavLink(text: "About me", onTap: onAbout),
          _NavLink(text: "Education", onTap: onEducation),
          _NavLink(text: "Projects", onTap: onProjects),
          _NavLink(text: "Contact me", onTap: onContact),
        ].animate(interval: 50.ms).fadeIn(duration: 400.ms).slideY(begin: -0.5),
      ),
      
      // Right Button
      _primaryButton("Resume", onResume)
          .animate()
          .fadeIn(duration: 500.ms)
          .slideX(begin: 0.2),
    ],
  );
}

class _NavLink extends StatefulWidget {
  final String text;
  final VoidCallback onTap;
  final bool isActive;

  const _NavLink({
    required this.text,
    required this.onTap,
    this.isActive = false,
  });

  @override
  State<_NavLink> createState() => _NavLinkState();
}

class _NavLinkState extends State<_NavLink> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: InkWell(
        onTap: widget.onTap,
        onHover: (hovering) {
          setState(() {
            _isHovered = hovering;
          });
        },
        hoverColor: Colors.transparent,
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        child: AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 200),
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: widget.isActive || _isHovered ? AppTheme.accent : Colors.white,
          ),
          child: Text(widget.text),
        ),
      ),
    );
  }
}

Widget _primaryButton(String text, VoidCallback onTap, {bool isMobile = false}) {
  return InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(8),
    child: Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 16 : 28,
        vertical: isMobile ? 12 : 18,
      ),
      decoration: BoxDecoration(
        gradient: AppTheme.accentGradient,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: AppTheme.accent.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Text(
        text,
        style: TextStyle(
          color: Colors.white,
          fontSize: isMobile ? 14 : 16,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
        ),
      ),
    ),
  );
}
