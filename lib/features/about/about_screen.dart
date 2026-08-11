import 'package:flutter/material.dart';
import 'package:portfolio_app/core/constant/sizes.dart';
import 'package:portfolio_app/core/utils/responsive.dart';
import 'package:portfolio_app/widgets/glass_widget.dart';

import '../../core/theme/app_theme.dart';
import '../../widgets/base_scaffold.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseScaffold(
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: AppSizes.lg,
          vertical: AppSizes.section,
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 900),
            child: GlassCard(
              child: Padding(
                padding: EdgeInsets.all(AppSizes.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _title(),
                    SizedBox(height: AppSizes.md),
                    _description(),
                    SizedBox(height: AppSizes.lg),
                    _infoRow(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ===== TITLE =====
  Widget _title() {
    return Text(
      'About Me',
      style: TextStyle(
        fontSize: ResponsiveText.scale(28),
        fontWeight: FontWeight.bold,
        color: AppTheme.primaryText,
      ),
    );
  }

  // ===== DESCRIPTION =====
  Widget _description() {
    return Text(
      'I am a Flutter Developer and a BCA final year student. '
      'I enjoy building clean, responsive and cross-platform applications '
      'using Flutter. I focus on writing maintainable code and '
      'creating smooth user experiences.',
      style: TextStyle(
        fontSize: ResponsiveText.scale(16),
        height: 1.7,
        color: AppTheme.secondaryText,
      ),
    );
  }

  // ===== INFO ROW =====
  Widget _infoRow() {
    return Wrap(
      spacing: AppSizes.lg,
      runSpacing: AppSizes.md,
      children: const [
        _InfoItem(title: 'Role', value: 'Flutter Developer'),
        _InfoItem(title: 'Degree', value: 'BCA (Final Year)'),
        _InfoItem(title: 'Platforms', value: 'Android • iOS • Web • macOS'),
      ],
    );
  }
}

// ===== INFO ITEM WIDGET =====
class _InfoItem extends StatelessWidget {
  final String title;
  final String value;

  const _InfoItem({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 260,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: ResponsiveText.scale(14),
              fontWeight: FontWeight.w600,
              color: AppTheme.mutedText,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: TextStyle(
              fontSize: ResponsiveText.scale(16),
              color: AppTheme.primaryText,
            ),
          ),
        ],
      ),
    );
  }
}
