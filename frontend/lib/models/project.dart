/// Modelo de caso de éxito / proyecto destacado devuelto por `/api/projects`.
class Project {
  const Project({
    required this.id,
    required this.slug,
    required this.title,
    required this.category,
    required this.clientType,
    required this.summary,
    required this.impactMetric,
    required this.stack,
    required this.featured,
    required this.createdAt,
  });

  final String id;
  final String slug;
  final String title;
  final String category;
  final String clientType;
  final String summary;
  final String impactMetric;
  final List<String> stack;
  final bool featured;
  final DateTime createdAt;

  factory Project.fromJson(Map<String, dynamic> json) {
    final rawStack = json['stack'];
    final parsedStack = rawStack is List
        ? rawStack.map((item) => item.toString()).toList()
        : <String>[];

    return Project(
      id: (json['id'] ?? '').toString(),
      slug: (json['slug'] ?? '').toString(),
      title: (json['title'] ?? '').toString(),
      category: (json['category'] ?? '').toString(),
      clientType: (json['client_type'] ?? '').toString(),
      summary: (json['summary'] ?? '').toString(),
      impactMetric: (json['impact_metric'] ?? '').toString(),
      stack: parsedStack,
      featured: json['featured'] == true,
      createdAt: DateTime.tryParse((json['created_at'] ?? '').toString()) ??
          DateTime.now().toUtc(),
    );
  }
}
