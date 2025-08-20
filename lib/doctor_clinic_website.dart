import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'theme/theme_provider.dart';
import 'sections/header_section.dart';
import 'sections/hero_section.dart';
import 'sections/quick_booking_section.dart';
import 'sections/doctor_profile_section.dart';
import 'sections/services_section.dart';
import 'sections/clinic_info_section.dart';
import 'sections/contact_section.dart';
import 'sections/mission_section.dart';
import 'sections/statistics_section.dart';
import 'sections/site_footer.dart';
import 'widgets/whatsapp_float.dart';
import 'widgets/section_wrapper.dart';

class DoctorClinicWebsite extends StatefulWidget {
  const DoctorClinicWebsite({super.key});

  @override
  State<DoctorClinicWebsite> createState() => _DoctorClinicWebsiteState();
}

class _DoctorClinicWebsiteState extends State<DoctorClinicWebsite>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late ScrollController _scrollController;

  // GlobalKeys for navigation
  final GlobalKey _heroKey = GlobalKey();
  final GlobalKey _bookingKey = GlobalKey();
  final GlobalKey _doctorKey = GlobalKey();
  final GlobalKey _servicesKey = GlobalKey();
  final GlobalKey _missionKey = GlobalKey();
  final GlobalKey _statisticsKey = GlobalKey();
  final GlobalKey _clinicKey = GlobalKey();
  final GlobalKey _testimonialsKey = GlobalKey();
  final GlobalKey _faqKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _toggleTheme() {
    Provider.of<ThemeProvider>(context, listen: false).toggleTheme();
  }

  void _navigateToSection(String section) {
    GlobalKey? targetKey;

    switch (section) {
      case 'hero':
        targetKey = _heroKey;
        break;
      case 'booking':
        targetKey = _bookingKey;
        break;
      case 'doctor':
        targetKey = _doctorKey;
        break;
      case 'services':
        targetKey = _servicesKey;
        break;
      case 'mission':
        targetKey = _missionKey;
        break;
      case 'statistics':
        targetKey = _statisticsKey;
        break;
      case 'clinic':
        targetKey = _clinicKey;
        break;
      case 'testimonials':
        targetKey = _testimonialsKey;
        break;
      case 'faq':
        targetKey = _faqKey;
        break;
      case 'contact':
        targetKey = _contactKey;
        break;
    }

    if (targetKey?.currentContext != null) {
      Scrollable.ensureVisible(
        targetKey!.currentContext!,
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return Scaffold(
          floatingActionButton: const WhatsAppFloat(),
          body: Column(
            children: [
              HeaderSection(
                onNavigate: _navigateToSection,
                isDarkMode: themeProvider.isDarkMode,
                onThemeToggle: _toggleTheme,
              ),
              Expanded(
                child: AnimatedBuilder(
                  animation: _controller,
                  builder: (context, child) {
                    return SingleChildScrollView(
                      controller: _scrollController,
                      child: Column(
                        children: [
                          // HERO
                          Section(
                            key: _heroKey,
                            delay: const Duration(milliseconds: 0),
                            child: const HeroSection(),
                          ),
                          // QUICK BOOKING
                          Section(
                            key: _bookingKey,
                            delay: const Duration(milliseconds: 80),
                            child: const QuickBookingSection(),
                          ),
                          // DOCTOR PROFILE
                          Section(
                            key: _doctorKey,
                            delay: const Duration(milliseconds: 120),
                            child: const DoctorProfileSection(),
                          ),
                          // SERVICES (subtle bg for contrast)
                          Section(
                            key: _servicesKey,
                            delay: const Duration(milliseconds: 160),
                            background: Theme.of(
                              context,
                            ).colorScheme.surfaceContainerHighest.withValues(
                              alpha: themeProvider.isDarkMode ? 0.12 : 0.5,
                            ),
                            child: const ServicesSection(),
                          ),
                          // MISSION
                          Section(
                            key: _missionKey,
                            delay: const Duration(milliseconds: 200),
                            padding: EdgeInsets.zero,
                            child: const MissionSection(),
                          ),
                          // STATISTICS
                          Section(
                            key: _statisticsKey,
                            delay: const Duration(milliseconds: 240),
                            padding: EdgeInsets.zero,
                            child: const StatisticsSection(),
                          ),
                          // CLINIC INFO
                          Section(
                            key: _clinicKey,
                            delay: const Duration(milliseconds: 280),
                            child: const ClinicInfoSection(),
                          ),
                          // TESTIMONIALS

                          // CONTACT
                          Section(
                            key: _contactKey,
                            delay: const Duration(milliseconds: 400),
                            child: const ContactSection(),
                          ),
                          const Section(
                            padding: EdgeInsets.zero,
                            child: SiteFooter(),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
