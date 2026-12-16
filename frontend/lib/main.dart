import 'package:flutter/material.dart';

import 'pages/landing_page.dart';
import 'theme/forja_theme.dart';

void main() {
  runApp(const ForjaApp());
}

/// Aplicación web comercial de Forja.
class ForjaApp extends StatelessWidget {
  const ForjaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Forja | Software Full Stack a Medida',
      debugShowCheckedModeBanner: false,
      theme: ForjaTheme.themeData,
      home: const LandingPage(),
    );
  }
}
