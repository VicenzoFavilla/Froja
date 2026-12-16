import 'package:flutter/material.dart';

import '../theme/forja_theme.dart';
import '../widgets/section_header.dart';

class _ProcessStep {
  const _ProcessStep({
    required this.number,
    required this.title,
    required this.description,
    required this.deliverable,
  });

  final String number;
  final String title;
  final String description;
  final String deliverable;
}

const List<_ProcessStep> _steps = [
  _ProcessStep(
    number: '01',
    title: 'Diagnóstico sin vueltas',
    description:
        'Relevamos tu operación actual, tus datos y tus cuellos de botella en una reunión técnica directa. Definimos alcance, tiempos y presupuesto cerrado.',
    deliverable: 'Entregable: Blueprint técnico y cotización cerrada',
  ),
  _ProcessStep(
    number: '02',
    title: 'Desarrollo iterativo con entregas semanales',
    description:
        'Construimos en sprints de 7 días sobre un entorno de pruebas real. Cada semana probás funcionalidades terminadas y ajustamos prioridades rápido.',
    deliverable: 'Entregable: Demo funcional semanal en staging',
  ),
  _ProcessStep(
    number: '03',
    title: 'Despliegue y soporte',
    description:
        'Publicamos el sistema en producción con respaldos, monitoreo y documentación técnica clara para que tu equipo opere con tranquilidad.',
    deliverable: 'Entregable: Producción + soporte evolutivo',
  ),
];

/// Sección del proceso de trabajo en 3 pasos concretos.
class ProcessSection extends StatelessWidget {
  const ProcessSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 84),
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionHeader(
                eyebrow: 'Cómo Trabajamos',
                title: 'Tres pasos claros desde la idea hasta producción.',
                subtitle:
                    'Sin burocracia ni meses de análisis eternos. Transparencia técnica desde el primer día.',
              ),
              const SizedBox(height: 44),
              LayoutBuilder(
                builder: (context, constraints) {
                  final width = constraints.maxWidth;
                  final columns = width >= 960 ? 3 : (width >= 620 ? 2 : 1);
                  const spacing = 24.0;
                  final cardWidth =
                      (width - (spacing * (columns - 1))) / columns;

                  return Wrap(
                    spacing: spacing,
                    runSpacing: spacing,
                    children: _steps
                        .map(
                          (step) => SizedBox(
                            width: cardWidth,
                            child: _ProcessCard(step: step),
                          ),
                        )
                        .toList(),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProcessCard extends StatelessWidget {
  const _ProcessCard({required this.step});

  final _ProcessStep step;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: ForjaTheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: ForjaTheme.border, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: ForjaTheme.primary.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(6),
              border: Border.all(
                color: ForjaTheme.primary.withValues(alpha: 0.35),
              ),
            ),
            child: Text(
              'PASO ${step.number}',
              style: ForjaTheme.mono(
                12,
                weight: FontWeight.w700,
                color: ForjaTheme.primary,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            step.title,
            style: ForjaTheme.heading(20, height: 1.25),
          ),
          const SizedBox(height: 12),
          Text(
            step.description,
            style: ForjaTheme.body(14, height: 1.65),
          ),
          const SizedBox(height: 20),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: ForjaTheme.background,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: ForjaTheme.border),
            ),
            child: Text(
              step.deliverable,
              style: ForjaTheme.mono(
                11,
                color: ForjaTheme.textMuted,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
