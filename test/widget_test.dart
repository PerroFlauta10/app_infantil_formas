// Test básico de la app infantil.
//
// Antes era el test por defecto del contador de Flutter y usaba
// una clase que no existe en esta app (la app real es
// AppInfantil), por eso `flutter analyze` fallaba en este archivo.
// Este test solo comprueba que el menú principal se muestra.

import 'package:flutter_test/flutter_test.dart';

import 'package:app_infantil_formas/main.dart';

void main() {
  testWidgets('Muestra el menú principal', (WidgetTester tester) async {
    await tester.pumpWidget(const AppInfantil());
    await tester.pump();

    expect(find.textContaining('APRENDE Y JUEGA'), findsOneWidget);
    expect(find.textContaining('Juego de Formas'), findsOneWidget);
    expect(find.textContaining('Juego de Mates'), findsOneWidget);
  });
}
