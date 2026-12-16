import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/lead.dart';
import '../models/project.dart';

/// Error controlado devuelto al interactuar con la API REST de Forja.
class ApiException implements Exception {
  const ApiException(this.message);

  final String message;

  @override
  String toString() => message;
}

/// Cliente HTTP para consumir los endpoints de FastAPI desde Flutter Web.
class ApiService {
  ApiService({
    String? baseUrl,
    http.Client? client,
  })  : baseUrl = baseUrl ?? defaultBaseUrl,
        _client = client ?? http.Client();

  static const String defaultBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://127.0.0.1:8000',
  );

  static const Duration _timeout = Duration(seconds: 10);

  final String baseUrl;
  final http.Client _client;

  Uri _buildUri(String path, [Map<String, String>? queryParameters]) {
    final normalizedBase = baseUrl.endsWith('/')
        ? baseUrl.substring(0, baseUrl.length - 1)
        : baseUrl;
    return Uri.parse('$normalizedBase$path').replace(
      queryParameters:
          queryParameters != null && queryParameters.isNotEmpty
              ? queryParameters
              : null,
    );
  }

  /// Obtiene los proyectos destacados desde `GET /api/projects`.
  Future<List<Project>> fetchProjects({String? category}) async {
    final query = <String, String>{};
    if (category != null && category.isNotEmpty && category != 'Todos') {
      query['category'] = category;
    }

    try {
      final response = await _client
          .get(
            _buildUri('/api/projects', query),
            headers: const {'Accept': 'application/json'},
          )
          .timeout(_timeout);

      if (response.statusCode != 200) {
        throw ApiException(
          'El servidor respondió con código ${response.statusCode} al cargar proyectos.',
        );
      }

      final decoded = jsonDecode(utf8.decode(response.bodyBytes));
      if (decoded is! List) {
        throw const ApiException('Formato inesperado al leer proyectos.');
      }

      return decoded
          .whereType<Map<String, dynamic>>()
          .map(Project.fromJson)
          .toList();
    } on TimeoutException {
      throw const ApiException(
        'Tiempo de espera agotado al conectar con la API de Forja.',
      );
    } on ApiException {
      rethrow;
    } catch (_) {
      throw const ApiException(
        'No pudimos conectar con el backend. Verifica que FastAPI esté activo.',
      );
    }
  }

  /// Envía una consulta comercial a `POST /api/leads`.
  Future<LeadResponse> submitLead(LeadCreateRequest request) async {
    try {
      final response = await _client
          .post(
            _buildUri('/api/leads'),
            headers: const {
              'Content-Type': 'application/json',
              'Accept': 'application/json',
            },
            body: jsonEncode(request.toJson()),
          )
          .timeout(_timeout);

      if (response.statusCode == 201) {
        final decoded = jsonDecode(utf8.decode(response.bodyBytes));
        if (decoded is Map<String, dynamic>) {
          return LeadResponse.fromJson(decoded);
        }
        throw const ApiException('Respuesta inválida al registrar la consulta.');
      }

      throw ApiException(_extractErrorMessage(response));
    } on TimeoutException {
      throw const ApiException(
        'La solicitud tardó demasiado. Intenta nuevamente en unos segundos.',
      );
    } on ApiException {
      rethrow;
    } catch (_) {
      throw const ApiException(
        'Error de red al enviar tu consulta. Verifica la conexión con el servidor.',
      );
    }
  }

  String _extractErrorMessage(http.Response response) {
    try {
      final decoded = jsonDecode(utf8.decode(response.bodyBytes));
      if (decoded is Map<String, dynamic> && decoded['detail'] != null) {
        final detail = decoded['detail'];
        if (detail is String && detail.isNotEmpty) {
          return detail;
        }
        if (detail is List && detail.isNotEmpty) {
          return 'Revisa los campos ingresados antes de enviar la solicitud.';
        }
      }
    } catch (_) {
      // Ignoramos errores de parseo y devolvemos mensaje estándar.
    }
    return 'No se pudo enviar la consulta (HTTP ${response.statusCode}).';
  }

  void dispose() {
    _client.close();
  }
}
