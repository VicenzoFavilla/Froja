import 'package:flutter/material.dart';

import '../sections/contact_section.dart';
import '../sections/footer_section.dart';
import '../sections/hero_section.dart';
import '../sections/process_section.dart';
import '../sections/projects_section.dart';
import '../sections/services_section.dart';
import '../services/api_service.dart';
import '../theme/forja_theme.dart';
import '../widgets/navbar.dart';

/// Página principal comercial de Forja con navegación fluida por secciones.
class LandingPage extends StatefulWidget {
  const LandingPage({super.key, this.apiService});

  final ApiService? apiService;

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  late final ApiService _apiService;
  late final bool _ownsApiService;
  final ScrollController _scrollController = ScrollController();

  final _heroKey = GlobalKey();
  final _servicesKey = GlobalKey();
  final _projectsKey = GlobalKey();
  final _processKey = GlobalKey();
  final _contactKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _ownsApiService = widget.apiService == null;
    _apiService = widget.apiService ?? ApiService();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    if (_ownsApiService) {
      _apiService.dispose();
    }
    super.dispose();
  }

  void _scrollToSection(GlobalKey key) {
    final targetContext = key.currentContext;
    if (targetContext == null) return;
    Scrollable.ensureVisible(
      targetContext,
      duration: const Duration(milliseconds: 520),
      curve: Curves.easeInOutCubic,
      alignment: 0.0,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ForjaTheme.background,
      body: Column(
        children: [
          ForjaNavbar(
            onLogoTap: () => _scrollToSection(_heroKey),
            onServicesTap: () => _scrollToSection(_servicesKey),
            onProjectsTap: () => _scrollToSection(_projectsKey),
            onProcessTap: () => _scrollToSection(_processKey),
            onContactTap: () => _scrollToSection(_contactKey),
          ),
          Expanded(
            child: SingleChildScrollView(
              controller: _scrollController,
              child: Column(
                children: [
                  KeyedSubtree(
                    key: _heroKey,
                    child: HeroSection(
                      onQuoteTap: () => _scrollToSection(_contactKey),
                      onProjectsTap: () => _scrollToSection(_projectsKey),
                    ),
                  ),
                  KeyedSubtree(
                    key: _servicesKey,
                    child: const ServicesSection(),
                  ),
                  KeyedSubtree(
                    key: _projectsKey,
                    child: ProjectsSection(apiService: _apiService),
                  ),
                  KeyedSubtree(
                    key: _processKey,
                    child: const ProcessSection(),
                  ),
                  KeyedSubtree(
                    key: _contactKey,
                    child: ContactSection(apiService: _apiService),
                  ),
                  FooterSection(
                    onServicesTap: () => _scrollToSection(_servicesKey),
                    onProjectsTap: () => _scrollToSection(_projectsKey),
                    onProcessTap: () => _scrollToSection(_processKey),
                    onContactTap: () => _scrollToSection(_contactKey),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
