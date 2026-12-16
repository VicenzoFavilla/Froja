import 'package:flutter/material.dart';

import '../theme/forja_theme.dart';

/// Componente visual estilo terminal / blueprint técnico para el Hero de Forja.
class TerminalCard extends StatelessWidget {
  const TerminalCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: ForjaTheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: ForjaTheme.border, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: const BoxDecoration(
              border: Border(
                bottom: BorderSide(color: ForjaTheme.border, width: 1),
              ),
            ),
            child: Row(
              children: [
                const _WindowDot(color: ForjaTheme.border),
                const SizedBox(width: 6),
                const _WindowDot(color: ForjaTheme.border),
                const SizedBox(width: 6),
                const _WindowDot(color: ForjaTheme.primary),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    'architecture.py — forja-core',
                    overflow: TextOverflow.ellipsis,
                    style: ForjaTheme.mono(
                      12,
                      color: ForjaTheme.textMuted,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: ForjaTheme.accent.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(
                      color: ForjaTheme.accent.withValues(alpha: 0.35),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 6,
                        height: 6,
                        decoration: const BoxDecoration(
                          color: ForjaTheme.accent,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'ONLINE',
                        style: ForjaTheme.mono(
                          10,
                          weight: FontWeight.w700,
                          color: ForjaTheme.accent,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const _CodeLine(
                  lineNumber: '01',
                  segments: [
                    _CodeSegment('class ', ForjaTheme.primary),
                    _CodeSegment('SistemaAMedida', ForjaTheme.textPrimary),
                    _CodeSegment(':', ForjaTheme.textMuted),
                  ],
                ),
                const _CodeLine(
                  lineNumber: '02',
                  segments: [
                    _CodeSegment('    api ', ForjaTheme.textPrimary),
                    _CodeSegment('= ', ForjaTheme.textMuted),
                    _CodeSegment('"FastAPI + REST"', ForjaTheme.accent),
                  ],
                ),
                const _CodeLine(
                  lineNumber: '03',
                  segments: [
                    _CodeSegment('    storage ', ForjaTheme.textPrimary),
                    _CodeSegment('= ', ForjaTheme.textMuted),
                    _CodeSegment('"MongoDB"', ForjaTheme.accent),
                  ],
                ),
                const _CodeLine(
                  lineNumber: '04',
                  segments: [
                    _CodeSegment('    client ', ForjaTheme.textPrimary),
                    _CodeSegment('= ', ForjaTheme.textMuted),
                    _CodeSegment('"Flutter Web"', ForjaTheme.accent),
                  ],
                ),
                const _CodeLine(
                  lineNumber: '05',
                  segments: [
                    _CodeSegment('    entregas ', ForjaTheme.textPrimary),
                    _CodeSegment('= ', ForjaTheme.textMuted),
                    _CodeSegment('"Semanales en producción"', ForjaTheme.accent),
                  ],
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: ForjaTheme.background,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: ForjaTheme.border),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        r'$ curl -s /api/health',
                        style: ForjaTheme.mono(
                          12,
                          color: ForjaTheme.textMuted,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '{"status": "ok", "database": "connected", "uptime": "99.9%"}',
                        style: ForjaTheme.mono(
                          12,
                          color: ForjaTheme.accent,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _WindowDot extends StatelessWidget {
  const _WindowDot({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 10,
      height: 10,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    );
  }
}

class _CodeSegment {
  const _CodeSegment(this.text, this.color);

  final String text;
  final Color color;
}

class _CodeLine extends StatelessWidget {
  const _CodeLine({
    required this.lineNumber,
    required this.segments,
  });

  final String lineNumber;
  final List<_CodeSegment> segments;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 28,
            child: Text(
              lineNumber,
              style: ForjaTheme.mono(
                12,
                color: ForjaTheme.textMuted.withValues(alpha: 0.45),
              ),
            ),
          ),
          Expanded(
            child: RichText(
              text: TextSpan(
                children: segments
                    .map(
                      (s) => TextSpan(
                        text: s.text,
                        style: ForjaTheme.mono(13, color: s.color, height: 1.5),
                      ),
                    )
                    .toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
