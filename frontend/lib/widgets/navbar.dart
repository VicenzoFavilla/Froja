import 'package:flutter/material.dart';

import '../theme/forja_theme.dart';

/// Isotipo geométrico minimalista de Forja.
class ForjaLogoMark extends StatelessWidget {
  const ForjaLogoMark({super.key, this.size = 28});

  final double size;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size.square(size),
      painter: _ForjaLogoPainter(),
    );
  }
}

class _ForjaLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final framePaint = Paint()
      ..color = ForjaTheme.border
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    final primaryPaint = Paint()
      ..color = ForjaTheme.primary
      ..style = PaintingStyle.fill;

    final whitePaint = Paint()
      ..color = ForjaTheme.textPrimary
      ..style = PaintingStyle.fill;

    final rRect = RRect.fromRectAndRadius(
      Offset.zero & size,
      Radius.circular(size.width * 0.22),
    );
    canvas.drawRRect(rRect, Paint()..color = ForjaTheme.surface);
    canvas.drawRRect(rRect, framePaint);

    // Barra superior estilo yunque / bloque estructural
    final topBar = Path()
      ..moveTo(size.width * 0.24, size.height * 0.26)
      ..lineTo(size.width * 0.78, size.height * 0.26)
      ..lineTo(size.width * 0.70, size.height * 0.42)
      ..lineTo(size.width * 0.24, size.height * 0.42)
      ..close();
    canvas.drawPath(topBar, whitePaint);

    // Bloque vertical + brazo medio en Azul Celeste Tech
    final lowerMark = Path()
      ..moveTo(size.width * 0.24, size.height * 0.48)
      ..lineTo(size.width * 0.62, size.height * 0.48)
      ..lineTo(size.width * 0.54, size.height * 0.62)
      ..lineTo(size.width * 0.40, size.height * 0.62)
      ..lineTo(size.width * 0.40, size.height * 0.76)
      ..lineTo(size.width * 0.24, size.height * 0.76)
      ..close();
    canvas.drawPath(lowerMark, primaryPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Barra de navegación fija superior con enlaces por sección y adaptación móvil.
class ForjaNavbar extends StatelessWidget {
  const ForjaNavbar({
    super.key,
    required this.onLogoTap,
    required this.onServicesTap,
    required this.onProjectsTap,
    required this.onProcessTap,
    required this.onContactTap,
  });

  final VoidCallback onLogoTap;
  final VoidCallback onServicesTap;
  final VoidCallback onProjectsTap;
  final VoidCallback onProcessTap;
  final VoidCallback onContactTap;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isDesktop = width >= 860;

    return Container(
      height: 74,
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
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              children: [
                InkWell(
                  onTap: onLogoTap,
                  borderRadius: BorderRadius.circular(8),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 4,
                      vertical: 6,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const ForjaLogoMark(size: 30),
                        const SizedBox(width: 10),
                        Text(
                          'FORJA',
                          style: ForjaTheme.heading(
                            19,
                            weight: FontWeight.w700,
                            letterSpacing: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const Spacer(),
                if (isDesktop) ...[
                  _NavLink(label: 'Servicios', onTap: onServicesTap),
                  const SizedBox(width: 8),
                  _NavLink(label: 'Proyectos', onTap: onProjectsTap),
                  const SizedBox(width: 8),
                  _NavLink(label: 'Cómo trabajamos', onTap: onProcessTap),
                  const SizedBox(width: 20),
                  ElevatedButton(
                    onPressed: onContactTap,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 12,
                      ),
                    ),
                    child: const Text('Cotizar proyecto'),
                  ),
                ] else ...[
                  ElevatedButton(
                    onPressed: onContactTap,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 10,
                      ),
                      textStyle: ForjaTheme.body(
                        13,
                        weight: FontWeight.w700,
                        color: ForjaTheme.background,
                      ),
                    ),
                    child: const Text('Cotizar'),
                  ),
                  const SizedBox(width: 8),
                  PopupMenuButton<String>(
                    tooltip: 'Menú de navegación',
                    color: ForjaTheme.surface,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                      side: const BorderSide(color: ForjaTheme.border),
                    ),
                    icon: const Icon(
                      Icons.menu,
                      color: ForjaTheme.textPrimary,
                    ),
                    onSelected: (value) {
                      switch (value) {
                        case 'services':
                          onServicesTap();
                        case 'projects':
                          onProjectsTap();
                        case 'process':
                          onProcessTap();
                        case 'contact':
                          onContactTap();
                      }
                    },
                    itemBuilder: (_) => [
                      PopupMenuItem(
                        value: 'services',
                        child: Text(
                          'Servicios',
                          style: ForjaTheme.body(
                            14,
                            weight: FontWeight.w500,
                            color: ForjaTheme.textPrimary,
                          ),
                        ),
                      ),
                      PopupMenuItem(
                        value: 'projects',
                        child: Text(
                          'Proyectos',
                          style: ForjaTheme.body(
                            14,
                            weight: FontWeight.w500,
                            color: ForjaTheme.textPrimary,
                          ),
                        ),
                      ),
                      PopupMenuItem(
                        value: 'process',
                        child: Text(
                          'Cómo trabajamos',
                          style: ForjaTheme.body(
                            14,
                            weight: FontWeight.w500,
                            color: ForjaTheme.textPrimary,
                          ),
                        ),
                      ),
                      PopupMenuItem(
                        value: 'contact',
                        child: Text(
                          'Cotizar proyecto',
                          style: ForjaTheme.body(
                            14,
                            weight: FontWeight.w700,
                            color: ForjaTheme.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavLink extends StatefulWidget {
  const _NavLink({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  State<_NavLink> createState() => _NavLinkState();
}

class _NavLinkState extends State<_NavLink> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: TextButton(
        onPressed: widget.onTap,
        style: TextButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          foregroundColor:
              _hovered ? ForjaTheme.textPrimary : ForjaTheme.textMuted,
        ),
        child: Text(
          widget.label,
          style: ForjaTheme.body(
            14,
            weight: FontWeight.w500,
            color: _hovered ? ForjaTheme.textPrimary : ForjaTheme.textMuted,
          ),
        ),
      ),
    );
  }
}
