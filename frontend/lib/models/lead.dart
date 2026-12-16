/// Carga útil enviada a `POST /api/leads` para solicitar una cotización.
class LeadCreateRequest {
  const LeadCreateRequest({
    required this.name,
    required this.email,
    required this.company,
    required this.projectType,
    required this.budgetRange,
    required this.message,
  });

  final String name;
  final String email;
  final String company;
  final String projectType;
  final String budgetRange;
  final String message;

  Map<String, dynamic> toJson() {
    return {
      'name': name.trim(),
      'email': email.trim(),
      'company': company.trim(),
      'project_type': projectType,
      'budget_range': budgetRange,
      'message': message.trim(),
    };
  }
}

/// Respuesta devuelta por `POST /api/leads` al persistir el registro en MongoDB.
class LeadResponse {
  const LeadResponse({
    required this.id,
    required this.name,
    required this.email,
    required this.company,
    required this.projectType,
    required this.budgetRange,
    required this.message,
    required this.createdAt,
  });

  final String id;
  final String name;
  final String email;
  final String company;
  final String projectType;
  final String budgetRange;
  final String message;
  final DateTime createdAt;

  factory LeadResponse.fromJson(Map<String, dynamic> json) {
    return LeadResponse(
      id: (json['id'] ?? '').toString(),
      name: (json['name'] ?? '').toString(),
      email: (json['email'] ?? '').toString(),
      company: (json['company'] ?? '').toString(),
      projectType: (json['project_type'] ?? '').toString(),
      budgetRange: (json['budget_range'] ?? '').toString(),
      message: (json['message'] ?? '').toString(),
      createdAt: DateTime.tryParse((json['created_at'] ?? '').toString()) ??
          DateTime.now().toUtc(),
    );
  }
}
