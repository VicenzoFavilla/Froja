import 'package:flutter/material.dart';

import '../theme/forja_theme.dart';

/// Encabezado estándar de sección con etiqueta técnica, título y bajada.
class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.eyebrow,
    required this.title,
    this.subtitle,
  });

  final String eyebrow;
  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.sizeOf(context).width < 720;

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 700),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: ForjaTheme.surface,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: ForjaTheme.border),
            ),
            child: Text(
              eyebrow.toUpperCase(),
              style: ForjaTheme.mono(
                12,
                weight: FontWeight.w600,
                color: ForjaTheme.primary,
                letterSpacing: 1.1,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            title,
            style: ForjaTheme.heading(
              isMobile ? 28 : 36,
              height: 1.15,
              letterSpacing: -0.5,
            ),
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 12),
            Text(
              subtitle!,
              style: ForjaTheme.body(
                isMobile ? 15 : 17,
                height: 1.6,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
