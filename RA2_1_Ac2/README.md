# RA2_1_Ac2 - Formularis i navegació amb Flutter

Projecte de pràctica amb dues pantalles i widgets reutilitzables.

## Funcionalitats
- Formulari amb nom i correu electrònic.
- Widget `DateOfBirthField` independent per seleccionar una data amb `DateTime`.
- El selector mostra la data en format `dd/mm/aaaa` i no permet dates futures.
- Navegació cap a una segona pantalla amb les dades del formulari.
- Imatge de fons de la segona pantalla carregada com a asset.
- Widgets reutilitzables `ReusableTextField` i `ReusableButton`.
- Proves bàsiques amb `flutter_test`.

## Estructura principal
- `lib/main.dart`: inici i tema de l'aplicació.
- `lib/screens/formulari_page.dart`: primera pantalla.
- `lib/screens/resultat_page.dart`: segona pantalla.
- `lib/widgets/date_of_birth_field.dart`: selector de data reutilitzable.
- `lib/widgets/reusable_text_field.dart`: camp de text reutilitzable.
- `lib/widgets/reusable_button.dart`: botó reutilitzable.
- `assets/fons_pantalla2.png`: imatge de fons.
- `test/widget_test.dart`: proves dels widgets.

## Executar
Des de la terminal, a la carpeta del projecte:

```bash
flutter pub get
flutter run
```

Per executar les proves:

```bash
flutter test
```

Obre la carpeta arrel del projecte amb Android Studio.
