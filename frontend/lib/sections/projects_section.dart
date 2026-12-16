import 'package:flutter/material.dart';

import '../models/project.dart';
import '../services/api_service.dart';
import '../theme/forja_theme.dart';
import '../widgets/section_header.dart';

/// Sección de proyectos destacados conectada dinámicamente a `GET /api/projects`.
class ProjectsSection extends StatefulWidget {
  const ProjectsSection({
    super.key,
    required this.apiService,
  });

  final ApiService apiService;

  @override
  State<ProjectsSection> createState() => _ProjectsSectionState();
}

class _ProjectsSectionState extends State<ProjectsSection> {
  static const List<String> _categories = [
    'Todos',
    'Gestión y Ventas',
    'Automatización',
    'Plataforma Web',
  ];

  String _selectedCategory = 'Todos';
  bool _isLoading = true;
  String? _errorMessage;
  List<Project> _projects = const [];

  @override
  void initState() {
    super.initState();
    _loadProjects();
  }

  Future<void> _loadProjects({String? category}) async {
    final targetCategory = category ?? _selectedCategory;
    setState(() {
      _selectedCategory = targetCategory;
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final result = await widget.apiService.fetchProjects(
        category: targetCategory,
      );
      if (!mounted) return;
      setState(() {
        _projects = result;
        _isLoading = false;
      });
    } on ApiException catch (exc) {
      if (!mounted) return;
      setState(() {
        _errorMessage = exc.message;
        _isLoading = false;
      });
    }
  }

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
                eyebrow: 'Casos de Éxito',
                title: 'Sistemas entregados en producción.',
                subtitle:
                    'Proyectos reales cargados desde nuestra API en MongoDB, medidos por ahorro de horas operativas y capacidad comercial.',
              ),
              const SizedBox(height: 28),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: _categories.map((category) {
                  final selected = category == _selectedCategory;
                  return InkWell(
                    onTap: _isLoading
                        ? null
                        : () => _loadProjects(category: category),
                    borderRadius: BorderRadius.circular(8),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 9,
                      ),
                      decoration: BoxDecoration(
                        color: selected
                            ? ForjaTheme.primary.withValues(alpha: 0.14)
                            : ForjaTheme.surface,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: selected
                              ? ForjaTheme.primary
                              : ForjaTheme.border,
                        ),
                      ),
                      child: Text(
                        category,
                        style: ForjaTheme.mono(
                          12,
                          weight: selected ? FontWeight.w700 : FontWeight.w500,
                          color: selected
                              ? ForjaTheme.primary
                              : ForjaTheme.textMuted,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 32),
              _buildBody(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 56),
        decoration: BoxDecoration(
          color: ForjaTheme.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: ForjaTheme.border),
        ),
        child: Column(
          children: [
            const SizedBox(
              width: 28,
              height: 28,
              child: CircularProgressIndicator(
                strokeWidth: 2.5,
                color: ForjaTheme.primary,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Consultando proyectos desde MongoDB...',
              style: ForjaTheme.mono(13, color: ForjaTheme.textMuted),
            ),
          ],
        ),
      );
    }

    if (_errorMessage != null) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(28),
        decoration: BoxDecoration(
          color: ForjaTheme.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: ForjaTheme.error.withValues(alpha: 0.6)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(
                  Icons.error_outline,
                  color: ForjaTheme.error,
                  size: 20,
                ),
                const SizedBox(width: 10),
                Text(
                  'No se pudieron cargar los proyectos',
                  style: ForjaTheme.heading(18),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              _errorMessage!,
              style: ForjaTheme.body(14, color: ForjaTheme.textMuted),
            ),
            const SizedBox(height: 18),
            OutlinedButton.icon(
              onPressed: () => _loadProjects(),
              icon: const Icon(Icons.refresh, size: 18),
              label: const Text('Reintentar'),
            ),
          ],
        ),
      );
    }

    if (_projects.isEmpty) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(
          color: ForjaTheme.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: ForjaTheme.border),
        ),
        child: Text(
          'No encontramos proyectos publicados en la categoría "$_selectedCategory".',
          style: ForjaTheme.body(15, color: ForjaTheme.textMuted),
        ),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final columns = width >= 960 ? 3 : (width >= 640 ? 2 : 1);
        const spacing = 24.0;
        final cardWidth = (width - (spacing * (columns - 1))) / columns;

        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: _projects
              .map(
                (project) => SizedBox(
                  width: cardWidth,
                  child: _ProjectCard(project: project),
                ),
              )
              .toList(),
        );
      },
    );
  }
}

class _ProjectCard extends StatelessWidget {
  const _ProjectCard({required this.project});

  final Project project;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(26),
      decoration: BoxDecoration(
        color: ForjaTheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: ForjaTheme.border, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 9,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: ForjaTheme.primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(5),
                  border: Border.all(
                    color: ForjaTheme.primary.withValues(alpha: 0.35),
                  ),
                ),
                child: Text(
                  project.category,
                  style: ForjaTheme.mono(
                    11,
                    weight: FontWeight.w600,
                    color: ForjaTheme.primary,
                  ),
                ),
              ),
              Text(
                project.clientType,
                style: ForjaTheme.mono(11, color: ForjaTheme.textMuted),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Text(
            project.title,
            style: ForjaTheme.heading(20, height: 1.25),
          ),
          const SizedBox(height: 12),
          Text(
            project.summary,
            style: ForjaTheme.body(14, height: 1.65),
          ),
          const SizedBox(height: 20),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: ForjaTheme.accent.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: ForjaTheme.accent.withValues(alpha: 0.35),
              ),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.trending_up,
                  size: 16,
                  color: ForjaTheme.accent,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    project.impactMetric,
                    style: ForjaTheme.mono(
                      12,
                      weight: FontWeight.w700,
                      color: ForjaTheme.accent,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: project.stack
                .map(
                  (tech) => Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: ForjaTheme.background,
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: ForjaTheme.border),
                    ),
                    child: Text(
                      tech,
                      style: ForjaTheme.mono(
                        11,
                        color: ForjaTheme.textMuted,
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}
