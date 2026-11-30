import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:atelie_ceramica_app/main.dart';

void main() {
  testWidgets('Renderiza tela inicial e lista o registro padrao', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: TelaPrincipal()));

    expect(find.text('Ateliê de Cerâmica'), findsOneWidget);
    expect(find.text('Vaso'), findsOneWidget);
  });
}