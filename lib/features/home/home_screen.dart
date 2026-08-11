import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:portfolio_app/core/constant/sizes.dart';
import 'package:portfolio_app/features/home/widget/about_text.dart';
import 'package:portfolio_app/features/home/widget/contact_Me.dart';
import 'package:portfolio_app/features/home/widget/education.dart';

import 'package:portfolio_app/features/home/widget/hero.dart';
import 'package:portfolio_app/features/home/widget/project.dart';
import 'package:portfolio_app/features/home/widget/section_title.dart';
import 'package:portfolio_app/features/home/widget/skill.dart';
import 'package:portfolio_app/features/home/widget/topbar.dart';
import 'package:portfolio_app/features/home/widget/ai_chat_bot.dart';
import 'package:portfolio_app/core/utils/resume_downloader.dart';
import 'package:portfolio_app/core/theme/app_theme.dart';
import 'package:portfolio_app/widgets/animate_on_scroll.dart';
import 'package:portfolio_app/features/home/widget/footer.dart';
import 'dart:ui' as dart_ui;

import '../../widgets/base_scaffold.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  final GlobalKey aboutKey = GlobalKey();
  final GlobalKey educationKey = GlobalKey();
  final GlobalKey skillsKey = GlobalKey();
  final GlobalKey projectsKey = GlobalKey();
  final GlobalKey contactKey = GlobalKey();

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  void _showMobileMenu(BuildContext context) {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: "Menu",
      transitionDuration: const Duration(milliseconds: 250),
      pageBuilder: (context, anim1, anim2) {
        return Align(
          alignment: Alignment.topLeft,
          child: Padding(
            padding: const EdgeInsets.only(top: 70, left: 20),
            child: Material(
              color: Colors.transparent,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: BackdropFilter(
                  filter: dart_ui.ImageFilter.blur(sigmaX: 16, sigmaY: 16),
                  child: Container(
                    width: 220,
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      color: AppTheme.background.withOpacity(0.85),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: AppTheme.accent.withOpacity(0.3),
                        width: 1.5,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.1),
                          blurRadius: 20,
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _menuItem("About", widget.aboutKey),
                        _menuItem("Education", widget.educationKey),
                        _menuItem("Projects", widget.projectsKey),
                        _menuItem("What can I do", widget.skillsKey),
                        _menuItem("Contact Me", widget.contactKey),
                        _menuItem("Resume", null, isResume: true),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
      transitionBuilder: (context, anim1, anim2, child) {
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, -0.1),
            end: Offset.zero,
          ).animate(CurvedAnimation(parent: anim1, curve: Curves.easeOutCubic)),
          child: FadeTransition(opacity: anim1, child: child),
        );
      },
    );
  }

  Widget _menuItem(String title, GlobalKey? key, {bool isResume = false}) {
    return InkWell(
      onTap: () {
        Navigator.pop(context);
        if (isResume) {
          downloadResume(context);
        } else if (key != null) {
          scrollToSection(key);
        }
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
        child: Align(
          alignment: Alignment.centerLeft,
          child: Text(
            title,
            style: TextStyle(
              color: isResume ? AppTheme.accent : Colors.white,
              fontSize: 16,
              fontWeight: isResume ? FontWeight.bold : FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        BaseScaffold(
          scaffoldKey: _scaffoldKey,
          child: Column(
            children: [
              SizedBox(height: AppSizes.md),

              topBar(
                context,
                onAbout: () => scrollToSection(widget.aboutKey),
                onEducation: () => scrollToSection(widget.educationKey),
                onProjects: () => scrollToSection(widget.projectsKey),
                onWhatCanIDo: () => scrollToSection(widget.skillsKey),
                onContact: () => scrollToSection(widget.contactKey),
                onResume: () => downloadResume(context),
                onMenuTap: () => _showMobileMenu(context),
              )
              .animate()
              .fadeIn(duration: 700.ms)
              .slideY(begin: -0.05, curve: Curves.easeOutCubic),

          SizedBox(height: AppSizes.section),

          AnimateOnScroll(
            child: hero()
                .animate()
                .fadeIn(duration: 800.ms)
                .slideY(begin: 0.05, curve: Curves.easeOutCubic),
          ),

          SizedBox(height: AppSizes.section),

          AnimateOnScroll(
            child: Container(
              key: widget.aboutKey,
              child: sectionTitle("About Me"),
            ).animate().fadeIn(duration: 700.ms),
          ),

          SizedBox(height: 20),

          AnimateOnScroll(
            child: aboutText()
                .animate()
                .fadeIn(duration: 800.ms)
                .slideY(begin: 0.05, curve: Curves.easeOut),
          ),

          SizedBox(height: AppSizes.section),

          AnimateOnScroll(
            child: Container(
              key: widget.educationKey,
              child: sectionTitle("Education"),
            ).animate().fadeIn(duration: 700.ms),
          ),

          SizedBox(height: 30),

          // Extracted: GlassCard + two education entries -> EducationSection
          const AnimateOnScroll(child: EducationSection()),

          SizedBox(height: 30),

          AnimateOnScroll(
            child: Container(
              key: widget.projectsKey,
              child: sectionTitle("Projects"),
            ).animate().fadeIn(duration: 700.ms),
          ),

          SizedBox(height: AppSizes.section),

          AnimateOnScroll(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isMobile = constraints.maxWidth < 800;
                return GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: isMobile ? 1 : 3,
                  mainAxisSpacing: isMobile ? 24 : 32,
                  crossAxisSpacing: 32,
                  childAspectRatio: isMobile ? 1.8 : 1.3,
                  padding: EdgeInsets.symmetric(horizontal: AppSizes.lg),
                  children: [
                    ProjectCard(
                      title: 'Fresh Point',
                      description:
                          "Problem: Finding fresh, high-quality vegetables and daily groceries locally can be a frustrating and time-consuming experience. Customers often have to visit multiple vendors, facing issues with inconsistent pricing, limited availability, and unhygienic handling of produce. This traditional way of grocery shopping takes away precious time from busy daily schedules and fails to provide a seamless, reliable experience. "
                          "Solution: Fresh Point completely transforms this experience by offering a highly convenient, modern e-commerce mobile application built on Flutter. It brings a massive variety of farm-fresh groceries directly to the user's fingertips with a beautifully crafted, user-friendly interface. The application features deeply organized product categories, an intuitive shopping cart, and a buttery-smooth checkout process. By utilizing Firebase Firestore for lightning-fast real-time data synchronization and GetX for rock-solid state management, Fresh Point ensures users always see accurate stock and prices.",
                      images: const [
                        "lib/assets/images/banner_fresh_point.png",
                        "lib/assets/images/fresh_point/mzfresh1.jpeg",
                        "lib/assets/images/fresh_point/mzfresh2.jpeg",
                        "lib/assets/images/fresh_point/mzfresh3.jpeg",
                        "lib/assets/images/fresh_point/mzfresh4.jpeg",
                        "lib/assets/images/fresh_point/mzfresh5.jpeg",
                        "lib/assets/images/fresh_point/mzfresh6.jpeg",
                        "lib/assets/images/fresh_point/mzfresh7.jpeg",
                        "lib/assets/images/fresh_point/mzfresh8.jpeg",
                        "lib/assets/images/fresh_point/mzfresh9.jpeg",
                      ],
                    ),
                    ProjectCard(
                      title: 'E-Gram-Panchayat',
                      description:
                          "Problem: Managing official government records and local administration invoices is notoriously inefficient when handled manually. Local government offices, such as Gram Panchayats, typically struggle with towering stacks of physical paperwork, which are highly prone to human error, misplacement, and damage. This lack of a centralized digital system makes tracking financial records incredibly difficult, ultimately leading to delayed administrative decisions and a severe lack of transparency in day-to-day operations. "
                          "Solution: E-Gram Panchayat provides a powerful, secure, and fully digitized workflow specifically tailored for local government bodies. Built with Flutter, this comprehensive mobile application allows administrators to easily create, manage, download, and update official invoices through an incredibly secure interface. It leverages GetX for flawless navigation and state management, alongside Shared Preferences for robust local session handling. By integrating scalable backend APIs, the app eliminates the reliance on physical paperwork, drastically reducing manual effort.",
                      images: const [
                        "lib/assets/images/banner_egram.png",
                        "lib/assets/images/e_gram/e_gram_panchayat1.jpeg",
                        "lib/assets/images/e_gram/e_gram_panchayat2.jpeg",
                        "lib/assets/images/e_gram/e_gram_panchayat3.png",
                        "lib/assets/images/e_gram/e_gram_panchayat4.jpeg",
                        "lib/assets/images/e_gram/e_gram_panchayat5.jpeg",
                      ],
                    ),
                    ProjectCard(
                      title: 'Clinic X Pro',
                      description:
                          "Problem: Traditional healthcare clinics often suffer from severe operational bottlenecks due to outdated manual processes. Relying on paper-based appointment scheduling, disorganized physical patient histories, and cumbersome manual billing processes leads to agonizingly long wait times for patients. Furthermore, this lack of an integrated digital system causes extreme fatigue for clinic staff, drastically reducing the overall efficiency of healthcare delivery and negatively impacting the patient experience. "
                          "Solution: Clinic X Pro tackles these widespread issues head-on by centralizing all core clinic operations into one comprehensive, intuitive digital platform. It revolutionizes the healthcare workflow by offering seamless digital appointment scheduling, instantly accessible patient records, automated smart billing, and digital prescriptions. By deeply integrating Firebase for real-time synchronization, doctors and receptionists always have immediate access to critical patient data. Powered by GetX for scalable state management, Clinic X Pro delivers a blazing-fast, highly secure, and responsive experience.",
                      images: const [
                        "lib/assets/images/banner_clinic.png",
                        "lib/assets/images/clinic_x_pro/clinicxpro 9.jpeg",
                        "lib/assets/images/clinic_x_pro/clinicxpro 8.jpeg",
                        "lib/assets/images/clinic_x_pro/clinicxpro 7.jpeg",
                        "lib/assets/images/clinic_x_pro/clinicxpro 6.jpeg",
                        "lib/assets/images/clinic_x_pro/clinicxpro 5.jpeg",
                        "lib/assets/images/clinic_x_pro/clinicxpro 4.jpeg",
                        "lib/assets/images/clinic_x_pro/clinicxpro 3.jpeg",
                        "lib/assets/images/clinic_x_pro/clinicxpro 2.jpeg",
                        "lib/assets/images/clinic_x_pro/clinicxpro 1.jpeg",
                      ],
                    ),
                  ],
                );
              },
            ),
          ).animate().fadeIn(duration: 800.ms).slideY(begin: 0.05, curve: Curves.easeOutCubic),

          SizedBox(height: AppSizes.section),

          AnimateOnScroll(
            child: Container(
              key: widget.skillsKey,
              child: sectionTitle("What I Can Do"),
            ).animate().fadeIn(duration: 700.ms),
          ),

          SizedBox(height: 30),

          AnimateOnScroll(child: skills(context)),

          SizedBox(height: AppSizes.section),

          AnimateOnScroll(
            child: Container(
              key: widget.contactKey,
              child: Column(
                children: [
                  sectionTitle("Contact Me").animate().fadeIn(duration: 700.ms),

                  SizedBox(height: 20),

                  // Extracted: icon row + email + phone -> ContactSection
                  const ContactSection(),
                ],
              ),
            ),
          ),

          SizedBox(height: AppSizes.md),
          const Footer(),
        ],
      ),
    ),
    const AiChatBot(),
  ],
);
  }
}

void scrollToSection(GlobalKey key) {
  final context = key.currentContext;

  if (context != null) {
    Scrollable.ensureVisible(
      context,
      duration: const Duration(milliseconds: 800),
      curve: Curves.easeInOut,
    );
  }
}
