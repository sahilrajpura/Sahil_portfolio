import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:portfolio_app/core/theme/app_theme.dart';
import 'package:portfolio_app/core/utils/responsive.dart';
import 'package:carousel_slider/carousel_slider.dart';

class ProjectCard extends StatefulWidget {
  final String title;
  final String description;
  final List<String> images;

  const ProjectCard({
    super.key,
    required this.title,
    required this.description,
    required this.images,
  });

  @override
  State<ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        showDialog(
          context: context,
          builder: (context) => ProjectDetailDialog(
            title: widget.title,
            description: widget.description,
            images: widget.images.skip(1).toList(),
          ),
        );
      },
      onHover: (hovering) => setState(() => _isHovered = hovering),
      borderRadius: BorderRadius.circular(16),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        transform: Matrix4.identity()..scale(_isHovered ? 1.03 : 1.0),
        transformAlignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppTheme.background,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: _isHovered ? AppTheme.accent : Colors.white.withOpacity(0.1),
            width: _isHovered ? 2 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: _isHovered ? AppTheme.accent.withOpacity(0.3) : Colors.black.withOpacity(0.2),
              blurRadius: _isHovered ? 25 : 15,
              offset: Offset(0, _isHovered ? 12 : 8),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          AppTheme.accent.withOpacity(0.15),
                          Colors.black.withOpacity(0.5),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Center(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.asset(
                          widget.images.first,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.all(16),
              color: Colors.black.withOpacity(0.3),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    widget.title,
                    style: TextStyle(
                      fontSize: ResponsiveText.scale(16),
                      fontWeight: FontWeight.bold,
                      color: _isHovered ? AppTheme.accent : Colors.white,
                    ),
                  ),
                  Icon(
                    Icons.arrow_outward_rounded,
                    color: _isHovered ? AppTheme.accent : Colors.white54,
                    size: 20,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProjectDetailDialog extends StatelessWidget {
  final String title;
  final String description;
  final List<String> images;

  const ProjectDetailDialog({
    super.key,
    required this.title,
    required this.description,
    required this.images,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 800;
    
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
      child: Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: EdgeInsets.all(isMobile ? 16 : 48),
        child: Container(
          width: 900,
          constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height * 0.85),
          decoration: BoxDecoration(
            color: AppTheme.background,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: AppTheme.accent.withOpacity(0.3), width: 1.5),
            boxShadow: AppTheme.softShadow,
          ),
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.all(24),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: ResponsiveText.scale(24),
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close_rounded, color: Colors.white, size: 28),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ],
                ),
              ),
              const Divider(height: 1, color: Colors.white24),
              
              // Content
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(32),
                  child: isMobile 
                      ? Column(
                          children: [
                            _buildImageCarousel(),
                            const SizedBox(height: 32),
                            _buildDescription(),
                          ],
                        )
                      : Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(flex: 4, child: _buildImageCarousel()),
                            const SizedBox(width: 48),
                            Expanded(flex: 6, child: _buildDescription()),
                          ],
                        ),
                ),
              ),
            ],
          ),
        ).animate().scale(begin: const Offset(0.9, 0.9), duration: 300.ms, curve: Curves.easeOutBack),
      ),
    );
  }

  Widget _buildImageCarousel() {
    return CarouselSlider(
      options: CarouselOptions(
        aspectRatio: 3 / 4, // Shorter height to make it smaller
        enlargeCenterPage: true,
        enableInfiniteScroll: false,
        viewportFraction: 0.8,
      ),
      items: images.map((img) {
        return Center(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppTheme.accent.withOpacity(0.5), width: 2),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 8,
                  offset: Offset(0, 4),
                )
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Image.asset(
                img,
                fit: BoxFit.contain,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildDescription() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: _parseProblemSolution(description),
    );
  }

  List<Widget> _parseProblemSolution(String text) {
    final sentences = text
        .split(RegExp(r'(?<=[.])\s+'))
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty)
        .toList();

    return sentences.map((sentence) {
      final isProblem = sentence.startsWith("Problem:");
      final isSolution = sentence.startsWith("Solution:");
      final prefix = isProblem ? "Problem: " : isSolution ? "Solution: " : "";
      final content = sentence.replaceFirst(RegExp(r'^(Problem:|Solution:)\s*'), "");

      return Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: Text.rich(
          TextSpan(
            children: [
              if (prefix.isNotEmpty)
                TextSpan(
                  text: prefix,
                  style: TextStyle(
                    color: isProblem ? Colors.redAccent : AppTheme.accent,
                    fontWeight: FontWeight.bold,
                    fontSize: ResponsiveText.scale(18),
                  ),
                ),
              TextSpan(text: content),
            ],
          ),
          style: TextStyle(
            color: AppTheme.secondaryText,
            fontSize: ResponsiveText.scale(16),
            height: 1.6,
          ),
        ),
      );
    }).toList();
  }
}
