import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ra2_1_exemple2/screens/resultat_page.dart';
import 'package:ra2_1_exemple2/widgets/date_of_birth_field.dart';

void main() {
  testWidgets('El widget de data mostra la data seleccionada',
      (WidgetTester tester) async {
    DateTime? dataRebuda;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: DateOfBirthField(
            onChanged: (date) => dataRebuda = date,
          ),
        ),
      ),
    );

    expect(find.text('Selecciona una data'), findsOneWidget);

    await tester.tap(find.text('Selecciona una data'));
    await tester.pumpAndSettle();

    // Seleccionem el dia 15 del mes que apareix al selector.
    await tester.tap(find.text('15').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('ACCEPTAR'));
    await tester.pumpAndSettle();

    expect(dataRebuda, isNotNull);
    expect(find.textContaining('/'), findsOneWidget);
  });

  testWidgets('La pantalla 2 es construeix amb el fons i les dades',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: ResultatPage(
          nom: 'Joan',
          email: 'joan@example.com',
          dataNaixement: DateTime(2005, 4, 12),
        ),
      ),
    );

    expect(find.text('Registre completat!'), findsOneWidget);
    expect(find.text('Joan'), findsOneWidget);
    expect(find.text('joan@example.com'), findsOneWidget);
    expect(find.text('12/04/2005'), findsOneWidget);
    expect(find.byType(DecoratedBox), findsWidgets);
  });
}
