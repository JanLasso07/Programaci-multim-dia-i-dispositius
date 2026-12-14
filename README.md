# Formulari Flutter - RA2_1_Ac1

Projecte de pràctica: desenvolupament de formularis i navegació en Flutter.

## Requisits inclosos
- Dues pantalles amb navegació mitjançant `Navigator.push`.
- Retorn d'un resultat amb `Navigator.pop(context, resultat)`.
- Formulari amb nom i correu electrònic i validació.
- Checkbox d'acceptació dels termes.
- Dropdown de ciutats.
- Comentaris al codi i proves bàsiques amb `flutter_test`.

## Preparar el projecte a Android Studio
Aquest ZIP inclou el codi Dart, les dependències i els tests. Per generar les carpetes natives d'Android/iOS segons la versió de Flutter instal·lada:

1. Descomprimeix el ZIP.
2. Obre un terminal dins la carpeta `formulari_flutter_10`.
3. Executa:

```bash
flutter create --platforms=android,ios,web .
flutter pub get
```

Si només treballes amb Android, també pots executar `flutter create --platforms=android .`.

4. Obre la carpeta del projecte amb Android Studio.
5. Prem Run per executar l'aplicació.

## Comprovar els tests
Executa:

```bash
flutter test
```

## Preparar el lliurament
Puja el projecte a un repositori Git compartit amb `dam-0489@institutjaumehuguet.cat`.
Inclou `assets/` i no incloguis `build/` ni `.dart_tool/`.
Copia l'enllaç del repositori a Moodle abans que acabi la sessió.

## Defensa oral: idees que has de saber explicar
- `Form` i `GlobalKey<FormState>` permeten validar els camps.
- `TextEditingController` llegeix el text escrit per l'usuari.
- `CheckboxListTile` guarda si s'han acceptat els termes.
- `DropdownButtonFormField` permet escollir una ciutat.
- `Navigator.push` obre la segona pantalla i espera un resultat.
- `Navigator.pop(context, 'REGISTRE CONFIRMAT')` tanca la segona pantalla i retorna el text.
