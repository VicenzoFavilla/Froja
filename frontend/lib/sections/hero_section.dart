import 'package:flutter/material.dart';

import '../theme/forja_theme.dart';
import '../widgets/terminal_card.dart';

/// Sección principal (Hero) de Forja con propuesta de valor directa y TerminalCard.
class HeroSection extends StatelessWidget {
  const HeroSection({
    super.key,
    required this.onQuoteTap,
    required this.onProjectsTap,
  });

  final VoidCallback onQuoteTap;
  final VoidCallback onProjectsTap;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isDesktop = width >= 960;
    final isMobile = width < 640;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: 24,
        vertical: isDesktop ? 88 : 56,
      ),
      decoration: const BoxDecoration(
        color: ForjaTheme.background,
        border: Border(
          bottom: BorderSide(color: ForjaTheme.border, width: 1),
        ),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: ForjaTheme.maxContentWidth,
          ),
          child: isDesktop
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      flex: 6,
                      child: _HeroCopy(
                        isMobile: isMobile,
                        onQuoteTap: onQuoteTap,
                        onProjectsTap: onProjectsTap,
                      ),
                    ),
                    const SizedBox(width: 48),
                    const Expanded(
                      flex: 5,
                      child: TerminalCard(),
                    ),
                  ],
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _HeroCopy(
                      isMobile: isMobile,
                      onQuoteTap: onQuoteTap,
                      onProjectsTap: onProjectsTap,
                    ),
                    const SizedBox(height: 40),
                    const TerminalCard(),
                  ],
                ),
        ),
      ),
    );
  }
}

class _HeroCopy extends StatelessWidget {
  const _HeroCopy({
    required this.isMobile,
    required this.onQuoteTap,
    required this.onProjectsTap,
  });

  final bool isMobile;
  final VoidCallback onQuoteTap;
  final VoidCallback onProjectsTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: ForjaTheme.surface,
            borderRadius: BorderRadius.circular(6),
            border: Border.all(color: ForjaTheme.border),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: ForjaTheme.accent,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                'Programación a tu medida',
                style: ForjaTheme.mono(
                  12,
                  weight: FontWeight.w600,
                  color: ForjaTheme.textPrimary,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        Text(
          'Software a medida que ordena tus operaciones y genera ingresos.',
          style: ForjaTheme.heading(
            isMobile ? 34 : 48,
            height: 1.1,
            letterSpacing: -1.0,
          ),
        ),
        const SizedBox(height: 20),
        Text(
          'Construimos plataformas web, APIs e integraciones reales para reemplazar planillas frágiles y procesos manuales por sistemas rápidos, medibles y propios.',
          style: ForjaTheme.body(
            isMobile ? 16 : 18,
            height: 1.65,
          ),
        ),
        const SizedBox(height: 32),
        Wrap(
          spacing: 16,
          runSpacing: 12,
          children: [
            ElevatedButton.icon(
              onPressed: onQuoteTap,
              icon: const Icon(Icons.arrow_forward, size: 18),
              label: const Text('Cotizar proyecto'),
            ),
            OutlinedButton(
              onPressed: onProjectsTap,
              child: const Text('Ver casos reales'),
            ),
          ],
        ),
        const SizedBox(height: 36),
        Wrap(
          spacing: 28,
          runSpacing: 12,
          children: const [
            _HeroStat(value: '100%', label: 'Código y arquitectura propia'),
            _HeroStat(value: '7 días', label: 'Ciclos visibles de entrega'),
            _HeroStat(value: '0 relleno', label: 'Foco en impacto operativo'),
          ],
        ),
      ],
    );
  }
}

class _HeroStat extends StatelessWidget {
  const _HeroStat({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: ForjaTheme.mono(
            18,
            weight: FontWeight.w700,
            color: ForjaTheme.primary,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: ForjaTheme.body(13, color: ForjaTheme.textMuted),
        ),
      ],
    );
  }
}
