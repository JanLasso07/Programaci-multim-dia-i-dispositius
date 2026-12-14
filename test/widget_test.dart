import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:formulari_flutter_10/main.dart';

void main() {
testWidgets('Mostra el formulari i valida camps obligatoris',
(tester) async {
// Augmentem la mida de pantalla per evitar problemes de visibilitat.
tester.view.physicalSize = const Size(1000, 1200);
tester.view.devicePixelRatio = 1;

await tester.pumpWidget(const FormulariApp());

// Comprovem que apareix el formulari.
expect(find.text('Les teves dades'), findsOneWidget);

// Premem continuar sense omplir els camps.
await tester.ensureVisible(find.text('Continuar'));
await tester.tap(find.text('Continuar'));
await tester.pumpAndSettle();

// Comprovem que apareixen els missatges d'error.
expect(find.text('Introdueix el teu nom.'), findsOneWidget);
expect(find.text('Introdueix un correu vàlid.'), findsOneWidget);

tester.view.resetPhysicalSize();
tester.view.resetDevicePixelRatio();
});

testWidgets('Navega a la segona pantalla i retorna un resultat',
(tester) async {
// Configurem una pantalla gran per a la prova.
tester.view.physicalSize = const Size(1000, 1200);
tester.view.devicePixelRatio = 1;

await tester.pumpWidget(const FormulariApp());

// Introduïm el nom.
await tester.enterText(
find.byType(TextFormField).at(0),
'Jan',
);

// Introduïm el correu electrònic.
await tester.enterText(
find.byType(TextFormField).at(1),
'jan@example.com',
);

// Seleccionem una ciutat.
await tester.tap(find.byType(DropdownButtonFormField<String>));
await tester.pumpAndSettle();

await tester.tap(find.text('Valls').last);
await tester.pumpAndSettle();

// Acceptem els termes i condicions.
await tester.tap(find.byType(CheckboxListTile));
await tester.pumpAndSettle();

// Anem a la segona pantalla.
await tester.ensureVisible(find.text('Continuar'));
await tester.tap(find.text('Continuar'));
await tester.pumpAndSettle();

// Comprovem les dades rebudes.
expect(find.text('Comprovació del registre'), findsOneWidget);
expect(find.text('Jan'), findsOneWidget);
expect(find.text('jan@example.com'), findsOneWidget);
expect(find.text('Valls'), findsOneWidget);

// Confirmem i tornem a la primera pantalla.
await tester.tap(find.text('Confirmar i tornar'));
await tester.pumpAndSettle();

// Comprovem que hem tornat i que hem rebut el resultat.
expect(find.text('Les teves dades'), findsOneWidget);

expect(
find.text('Resposta rebuda: REGISTRE CONFIRMAT'),
findsOneWidget,
);

tester.view.resetPhysicalSize();
tester.view.resetDevicePixelRatio();
});
}