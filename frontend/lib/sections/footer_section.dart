import 'package:flutter/material.dart';

import '../theme/forja_theme.dart';
import '../widgets/navbar.dart';

/// Pie de página minimalista de Forja con navegación rápida y contacto directo.
class FooterSection extends StatelessWidget {
  const FooterSection({
    super.key,
    required this.onServicesTap,
    required this.onProjectsTap,
    required this.onProcessTap,
    required this.onContactTap,
  });

  final VoidCallback onServicesTap;
  final VoidCallback onProjectsTap;
  final VoidCallback onProcessTap;
  final VoidCallback onContactTap;

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.sizeOf(context).width >= 820;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 44),
      color: ForjaTheme.background,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: ForjaTheme.maxContentWidth,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (isWide)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Expanded(flex: 4, child: _FooterBrand()),
                    Expanded(
                      flex: 4,
                      child: _FooterLinks(
                        onServicesTap: onServicesTap,
                        onProjectsTap: onProjectsTap,
                        onProcessTap: onProcessTap,
                        onContactTap: onContactTap,
                      ),
                    ),
                    const Expanded(flex: 4, child: _FooterContact()),
                  ],
                )
              else ...[
                const _FooterBrand(),
                const SizedBox(height: 28),
                _FooterLinks(
                  onServicesTap: onServicesTap,
                  onProjectsTap: onProjectsTap,
                  onProcessTap: onProcessTap,
                  onContactTap: onContactTap,
                ),
                const SizedBox(height: 28),
                const _FooterContact(),
              ],
              const SizedBox(height: 36),
              const Divider(color: ForjaTheme.border, height: 1),
              const SizedBox(height: 20),
              Wrap(
                spacing: 16,
                runSpacing: 8,
                alignment: WrapAlignment.spaceBetween,
                children: [
                  Text(
                    '© 2026 Forja. Software Full Stack a Medida.',
                    style: ForjaTheme.body(12, color: ForjaTheme.textMuted),
                  ),
                  Text(
                    'FastAPI · MongoDB · Flutter Web',
                    style: ForjaTheme.mono(12, color: ForjaTheme.textMuted),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FooterBrand extends StatelessWidget {
  const _FooterBrand();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const ForjaLogoMark(size: 26),
            const SizedBox(width: 10),
            Text(
              'FORJA',
              style: ForjaTheme.heading(17, letterSpacing: 1.4),
            ),
          ],
        ),
        const SizedBox(height: 12),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 300),
          child: Text(
            'Estudio de ingeniería de software full stack enfocado en soluciones reales para negocio.',
            style: ForjaTheme.body(13, height: 1.6),
          ),
        ),
      ],
    );
  }
}

class _FooterLinks extends StatelessWidget {
  const _FooterLinks({
    required this.onServicesTap,
    required this.onProjectsTap,
    required this.onProcessTap,
    required this.onContactTap,
  });

  final VoidCallback onServicesTap;
  final VoidCallback onProjectsTap;
  final VoidCallback onProcessTap;
  final VoidCallback onContactTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'NAVEGACIÓN',
          style: ForjaTheme.mono(
            11,
            weight: FontWeight.w700,
            color: ForjaTheme.textPrimary,
            letterSpacing: 1.1,
          ),
        ),
        const SizedBox(height: 12),
        _FooterLinkItem(label: 'Servicios', onTap: onServicesTap),
        _FooterLinkItem(label: 'Proyectos destacados', onTap: onProjectsTap),
        _FooterLinkItem(label: 'Cómo trabajamos', onTap: onProcessTap),
        _FooterLinkItem(label: 'Cotizar proyecto', onTap: onContactTap),
      ],
    );
  }
}

class _FooterLinkItem extends StatelessWidget {
  const _FooterLinkItem({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: InkWell(
        onTap: onTap,
        child: Text(
          label,
          style: ForjaTheme.body(13, color: ForjaTheme.textMuted),
        ),
      ),
    );
  }
}

class _FooterContact extends StatelessWidget {
  const _FooterContact();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'CONTACTO DIRECTO',
          style: ForjaTheme.mono(
            11,
            weight: FontWeight.w700,
            color: ForjaTheme.textPrimary,
            letterSpacing: 1.1,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'hola@forja.dev',
          style: ForjaTheme.mono(13, color: ForjaTheme.primary),
        ),
        const SizedBox(height: 8),
        Text(
          'Operación remota · LATAM y España',
          style: ForjaTheme.body(13, color: ForjaTheme.textMuted),
        ),
      ],
    );
  }
}
