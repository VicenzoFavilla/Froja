import 'package:flutter/material.dart';

import '../theme/forja_theme.dart';
import '../widgets/section_header.dart';

class _ServiceItem {
  const _ServiceItem({
    required this.icon,
    required this.tag,
    required this.title,
    required this.description,
    required this.bullets,
  });

  final IconData icon;
  final String tag;
  final String title;
  final String description;
  final List<String> bullets;
}

const List<_ServiceItem> _services = [
  _ServiceItem(
    icon: Icons.web_asset_outlined,
    tag: 'PLATAFORMAS WEB',
    title: 'Desarrollo Web y Plataformas a Medida',
    description:
        'Sistemas internos, paneles comerciales y portales B2B diseñados exactamente para cómo trabaja tu equipo, sin licencias rígidas ni funciones que nadie usa.',
    bullets: [
      'Gestión de pedidos, stock y clientes',
      'Roles, permisos y auditoría por usuario',
      'Interfaz rápida para escritorio y móvil',
    ],
  ),
  _ServiceItem(
    icon: Icons.hub_outlined,
    tag: 'APIS & DATOS',
    title: 'APIs e Integraciones de Sistemas',
    description:
        'Conectamos tu ERP, facturación, logística y bases de datos mediante APIs documentadas para que la información viaje sin carga manual doble.',
    bullets: [
      'Arquitectura REST con FastAPI y MongoDB',
      'Sincronización con webhooks y terceros',
      'Validación estricta y manejo de errores',
    ],
  ),
  _ServiceItem(
    icon: Icons.bolt_outlined,
    tag: 'AUTOMATIZACIÓN & MVP',
    title: 'Automatización y MVPs',
    description:
        'Convertimos tareas operativas repetitivas en flujos automáticos y construimos versiones iniciales sólidas para validar líneas de negocio en semanas.',
    bullets: [
      'Conciliación y reportes automáticos',
      'MVPs listos para cobrar desde el día uno',
      'Base técnica lista para escalar',
    ],
  ),
];

/// Sección de servicios full stack en 3 tarjetas responsivas.
class ServicesSection extends StatelessWidget {
  const ServicesSection({super.key});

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
                eyebrow: 'Servicios Full Stack',
                title: 'Ingeniería aplicada a resolver cuellos de botella reales.',
                subtitle:
                    'No vendemos plantillas genéricas. Diseñamos arquitectura limpia de punta a punta según las reglas de tu negocio.',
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
                    children: _services
                        .map(
                          (service) => SizedBox(
                            width: cardWidth,
                            child: _ServiceCard(item: service),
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

class _ServiceCard extends StatelessWidget {
  const _ServiceCard({required this.item});

  final _ServiceItem item;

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
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: ForjaTheme.primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: ForjaTheme.primary.withValues(alpha: 0.3),
                  ),
                ),
                child: Icon(item.icon, color: ForjaTheme.primary, size: 22),
              ),
              const Spacer(),
              Text(
                item.tag,
                style: ForjaTheme.mono(
                  11,
                  weight: FontWeight.w600,
                  color: ForjaTheme.textMuted,
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          Text(
            item.title,
            style: ForjaTheme.heading(20, height: 1.25),
          ),
          const SizedBox(height: 12),
          Text(
            item.description,
            style: ForjaTheme.body(14, height: 1.65),
          ),
          const SizedBox(height: 20),
          const Divider(color: ForjaTheme.border, height: 1),
          const SizedBox(height: 16),
          ...item.bullets.map(
            (bullet) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 3),
                    child: Icon(
                      Icons.check,
                      size: 15,
                      color: ForjaTheme.accent,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      bullet,
                      style: ForjaTheme.body(
                        13,
                        color: ForjaTheme.textPrimary.withValues(alpha: 0.9),
                        height: 1.45,
                      ),
                    ),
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
