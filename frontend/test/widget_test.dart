import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'package:forja_web/pages/landing_page.dart';
import 'package:forja_web/services/api_service.dart';
import 'package:forja_web/theme/forja_theme.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  MockClient buildMockClient() {
    return MockClient((request) async {
      if (request.url.path == '/api/projects' && request.method == 'GET') {
        return http.Response(
          jsonEncode([
            {
              'id': '676000000000000000000001',
              'slug': 'sistema-gestion-b2b',
              'title': 'Sistema de Gestión B2B',
              'category': 'Gestión y Ventas',
              'client_type': 'Distribuidora',
              'summary': 'Panel unificado de pedidos y stock.',
              'impact_metric': '-68% tiempo de carga',
              'stack': ['FastAPI', 'MongoDB', 'Flutter Web'],
              'featured': true,
              'created_at': '2026-02-10T14:00:00Z',
            },
          ]),
          200,
          headers: {'content-type': 'application/json; charset=utf-8'},
        );
      }

      if (request.url.path == '/api/leads' && request.method == 'POST') {
        final body = jsonDecode(request.body) as Map<String, dynamic>;
        return http.Response(
          jsonEncode({
            'id': '676000000000000000000099',
            'name': body['name'],
            'email': body['email'],
            'company': body['company'],
            'project_type': body['project_type'],
            'budget_range': body['budget_range'],
            'message': body['message'],
            'created_at': '2026-12-16T22:00:00Z',
          }),
          201,
          headers: {'content-type': 'application/json; charset=utf-8'},
        );
      }

      return http.Response('Not found', 404);
    });
  }

  testWidgets('LandingPage carga proyectos y envía formulario en desktop', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1440, 1200);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final apiService = ApiService(
      baseUrl: 'http://127.0.0.1:8000',
      client: buildMockClient(),
    );

    await tester.pumpWidget(
      MaterialApp(
        theme: ForjaTheme.themeData,
        home: LandingPage(apiService: apiService),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('FORJA'), findsAtLeastNWidgets(1));
    expect(find.text('Sistema de Gestión B2B'), findsOneWidget);
    expect(find.text('-68% tiempo de carga'), findsOneWidget);

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Nombre completo'),
      'Sofía Martínez',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Email laboral'),
      'sofia@empresa.com',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Empresa o proyecto'),
      'Distribuidora Central',
    );
    await tester.enterText(
      find.widgetWithText(
        TextFormField,
        'Contanos qué necesitás resolver',
      ),
      'Necesitamos reemplazar planillas por un sistema web a medida.',
    );

    final submitBtn = find.text('Enviar solicitud de cotización');
    await tester.ensureVisible(submitBtn);
    await tester.tap(submitBtn);
    await tester.pumpAndSettle();

    expect(find.text('Consulta registrada correctamente'), findsOneWidget);
    expect(find.text('REF: 676000000000000000000099'), findsOneWidget);
  });

  testWidgets('LandingPage renderiza sin desbordes en móvil', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final apiService = ApiService(
      baseUrl: 'http://127.0.0.1:8000',
      client: buildMockClient(),
    );

    await tester.pumpWidget(
      MaterialApp(
        theme: ForjaTheme.themeData,
        home: LandingPage(apiService: apiService),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Sistema de Gestión B2B'), findsOneWidget);
    expect(find.byIcon(Icons.menu), findsOneWidget);
  });
}
