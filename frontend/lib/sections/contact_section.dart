import 'package:flutter/material.dart';

import '../models/lead.dart';
import '../services/api_service.dart';
import '../theme/forja_theme.dart';
import '../widgets/section_header.dart';

/// Formulario de contacto y cotización conectado a `POST /api/leads`.
class ContactSection extends StatefulWidget {
  const ContactSection({
    super.key,
    required this.apiService,
  });

  final ApiService apiService;

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
  static const List<String> _projectTypes = [
    'Plataforma Web',
    'Gestión y Ventas',
    'APIs e Integraciones',
    'Automatización',
    'MVP a Medida',
  ];

  static const List<String> _budgetRanges = [
    'USD 2.500 - 5.000',
    'USD 5.000 - 12.000',
    'USD 12.000 - 25.000',
    'Más de USD 25.000',
  ];

  static final RegExp _emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _companyController = TextEditingController();
  final _messageController = TextEditingController();

  String _projectType = _projectTypes.first;
  String _budgetRange = _budgetRanges[1];
  bool _isSubmitting = false;
  String? _submitError;
  LeadResponse? _submittedLead;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _companyController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _handleSubmit() async {
    if (_isSubmitting) return;
    FocusScope.of(context).unfocus();

    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isSubmitting = true;
      _submitError = null;
      _submittedLead = null;
    });

    final request = LeadCreateRequest(
      name: _nameController.text,
      email: _emailController.text,
      company: _companyController.text,
      projectType: _projectType,
      budgetRange: _budgetRange,
      message: _messageController.text,
    );

    try {
      final created = await widget.apiService.submitLead(request);
      if (!mounted) return;
      _formKey.currentState!.reset();
      _nameController.clear();
      _emailController.clear();
      _companyController.clear();
      _messageController.clear();

      setState(() {
        _isSubmitting = false;
        _submittedLead = created;
      });
    } on ApiException catch (exc) {
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _submitError = exc.message;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isDesktop = width >= 920;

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
          child: isDesktop
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Expanded(flex: 5, child: _ContactPitch()),
                    const SizedBox(width: 48),
                    Expanded(flex: 7, child: _buildFormCard(context)),
                  ],
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _ContactPitch(),
                    const SizedBox(height: 36),
                    _buildFormCard(context),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _buildFormCard(BuildContext context) {
    final isTwoCol = MediaQuery.sizeOf(context).width >= 600;

    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: ForjaTheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: ForjaTheme.border, width: 1),
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (_submittedLead != null) ...[
              _SuccessBanner(lead: _submittedLead!),
              const SizedBox(height: 22),
            ],
            if (_submitError != null) ...[
              _ErrorBanner(message: _submitError!),
              const SizedBox(height: 22),
            ],
            if (isTwoCol)
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: _buildNameField()),
                  const SizedBox(width: 16),
                  Expanded(child: _buildEmailField()),
                ],
              )
            else ...[
              _buildNameField(),
              const SizedBox(height: 16),
              _buildEmailField(),
            ],
            const SizedBox(height: 16),
            _buildCompanyField(),
            const SizedBox(height: 16),
            if (isTwoCol)
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: _buildProjectTypeField()),
                  const SizedBox(width: 16),
                  Expanded(child: _buildBudgetField()),
                ],
              )
            else ...[
              _buildProjectTypeField(),
              const SizedBox(height: 16),
              _buildBudgetField(),
            ],
            const SizedBox(height: 16),
            TextFormField(
              controller: _messageController,
              maxLines: 4,
              style: ForjaTheme.body(14, color: ForjaTheme.textPrimary),
              decoration: const InputDecoration(
                labelText: 'Contanos qué necesitás resolver',
                hintText:
                    'Ej. Hoy cargamos pedidos en planillas y necesitamos un sistema web conectado a facturación...',
                alignLabelWithHint: true,
              ),
              validator: (value) {
                final text = (value ?? '').trim();
                if (text.length < 10) {
                  return 'Describe tu proyecto en al menos 10 caracteres.';
                }
                return null;
              },
            ),
            const SizedBox(height: 24),
            SizedBox(
              height: 52,
              child: ElevatedButton(
                onPressed: _isSubmitting ? null : _handleSubmit,
                child: _isSubmitting
                    ? Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.2,
                              color: ForjaTheme.background,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            'Enviando solicitud...',
                            style: ForjaTheme.body(
                              15,
                              weight: FontWeight.w700,
                              color: ForjaTheme.background,
                            ),
                          ),
                        ],
                      )
                    : const Text('Enviar solicitud de cotización'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNameField() {
    return TextFormField(
      controller: _nameController,
      style: ForjaTheme.body(14, color: ForjaTheme.textPrimary),
      decoration: const InputDecoration(
        labelText: 'Nombre completo',
        hintText: 'Ej. Sofía Martínez',
      ),
      validator: (value) {
        if ((value ?? '').trim().length < 2) {
          return 'Ingresa tu nombre.';
        }
        return null;
      },
    );
  }

  Widget _buildEmailField() {
    return TextFormField(
      controller: _emailController,
      keyboardType: TextInputType.emailAddress,
      style: ForjaTheme.body(14, color: ForjaTheme.textPrimary),
      decoration: const InputDecoration(
        labelText: 'Email laboral',
        hintText: 'sofia@empresa.com',
      ),
      validator: (value) {
        final email = (value ?? '').trim();
        if (email.isEmpty || !_emailPattern.hasMatch(email)) {
          return 'Ingresa un email válido.';
        }
        return null;
      },
    );
  }

  Widget _buildCompanyField() {
    return TextFormField(
      controller: _companyController,
      style: ForjaTheme.body(14, color: ForjaTheme.textPrimary),
      decoration: const InputDecoration(
        labelText: 'Empresa o proyecto',
        hintText: 'Ej. Distribuidora Central',
      ),
      validator: (value) {
        if ((value ?? '').trim().length < 2) {
          return 'Indica el nombre de tu empresa o proyecto.';
        }
        return null;
      },
    );
  }

  Widget _buildProjectTypeField() {
    return DropdownButtonFormField<String>(
      initialValue: _projectType,
      isExpanded: true,
      dropdownColor: ForjaTheme.surface,
      style: ForjaTheme.body(14, color: ForjaTheme.textPrimary),
      decoration: const InputDecoration(
        labelText: 'Tipo de proyecto',
      ),
      items: _projectTypes
          .map(
            (type) => DropdownMenuItem<String>(
              value: type,
              child: Text(type, overflow: TextOverflow.ellipsis),
            ),
          )
          .toList(),
      onChanged: (value) {
        if (value != null) {
          setState(() => _projectType = value);
        }
      },
    );
  }

  Widget _buildBudgetField() {
    return DropdownButtonFormField<String>(
      initialValue: _budgetRange,
      isExpanded: true,
      dropdownColor: ForjaTheme.surface,
      style: ForjaTheme.body(14, color: ForjaTheme.textPrimary),
      decoration: const InputDecoration(
        labelText: 'Presupuesto estimado',
      ),
      items: _budgetRanges
          .map(
            (range) => DropdownMenuItem<String>(
              value: range,
              child: Text(range, overflow: TextOverflow.ellipsis),
            ),
          )
          .toList(),
      onChanged: (value) {
        if (value != null) {
          setState(() => _budgetRange = value);
        }
      },
    );
  }
}

class _ContactPitch extends StatelessWidget {
  const _ContactPitch();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(
          eyebrow: 'Cotizar Proyecto',
          title: 'Hablemos de lo que necesitás construir.',
          subtitle:
              'Dejanos el contexto de tu operación. Respondemos en menos de 24 horas hábiles con un diagnóstico inicial claro.',
        ),
        const SizedBox(height: 28),
        _InfoRow(
          icon: Icons.schedule_outlined,
          title: 'Respuesta en < 24h hábiles',
          subtitle: 'Contacto directo con el equipo técnico, sin intermediarios.',
        ),
        const SizedBox(height: 16),
        _InfoRow(
          icon: Icons.code_outlined,
          title: 'Propuesta con alcance y stack definido',
          subtitle: 'Sabés exactamente qué se construye, en cuánto tiempo y cuánto cuesta.',
        ),
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: ForjaTheme.surface,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: ForjaTheme.border),
          ),
          child: Icon(icon, size: 18, color: ForjaTheme.primary),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: ForjaTheme.body(
                  15,
                  weight: FontWeight.w600,
                  color: ForjaTheme.textPrimary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: ForjaTheme.body(13, height: 1.5),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SuccessBanner extends StatelessWidget {
  const _SuccessBanner({required this.lead});

  final LeadResponse lead;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: ForjaTheme.accent.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: ForjaTheme.accent),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.check_circle_outline,
            color: ForjaTheme.accent,
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Consulta registrada correctamente',
                  style: ForjaTheme.body(
                    14,
                    weight: FontWeight.w700,
                    color: ForjaTheme.accent,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Gracias ${lead.name}. Recibimos tu solicitud para ${lead.company} y te contactaremos a ${lead.email}.',
                  style: ForjaTheme.body(
                    13,
                    color: ForjaTheme.textPrimary,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'REF: ${lead.id}',
                  style: ForjaTheme.mono(
                    11,
                    weight: FontWeight.w600,
                    color: ForjaTheme.accent,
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

class _ErrorBanner extends StatelessWidget {
  const _ErrorBanner({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: ForjaTheme.error.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: ForjaTheme.error),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.error_outline, color: ForjaTheme.error, size: 18),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: ForjaTheme.body(
                13,
                color: ForjaTheme.textPrimary,
                height: 1.45,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
