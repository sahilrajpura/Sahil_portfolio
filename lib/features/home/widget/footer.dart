import 'package:flutter/material.dart';
import 'package:portfolio_app/core/theme/app_theme.dart';
import 'package:portfolio_app/core/utils/responsive.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Colors.black.withOpacity(0.2), // Darker footer background
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 40),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isMobile = constraints.maxWidth < 600;

          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (isMobile)
                Column(
                  children: [
                    _buildLogo(),
                    const SizedBox(height: 24),
                    _buildSocials(),
                  ],
                )
              else
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildLogo(),
                    _buildSocials(),
                  ],
                ),
              const SizedBox(height: 32),
              Divider(color: Colors.white.withOpacity(0.1)),
              const SizedBox(height: 24),
              Text(
                "© ${DateTime.now().year} Sahil Rajpura. All Rights Reserved",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppTheme.mutedText,
                  fontSize: 14,
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildLogo() {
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
              color: AppTheme.accent,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSocials() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _socialIcon(FontAwesomeIcons.github, 'https://github.com/sahilrajpura'),
        const SizedBox(width: 16),
        _socialIcon(FontAwesomeIcons.linkedin, 'https://www.linkedin.com/in/sahil-rajpura-777ab02aa/'),
        const SizedBox(width: 16),
        _socialIcon(FontAwesomeIcons.whatsapp, 'https://wa.me/919104961712'),
        const SizedBox(width: 16),
        _socialIcon(FontAwesomeIcons.envelope, 'mailto:sahilhrajpura27@gmail.com'),
      ],
    );
  }

  Widget _socialIcon(IconData icon, String url) {
    return InkWell(
      onTap: () => launchUrl(Uri.parse(url)),
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white.withOpacity(0.05),
        ),
        child: Icon(icon, color: Colors.white, size: 20),
      ),
    );
  }
}
