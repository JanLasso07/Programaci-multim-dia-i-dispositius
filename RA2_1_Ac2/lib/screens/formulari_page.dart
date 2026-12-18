import 'package:flutter/material.dart';
import '../widgets/date_of_birth_field.dart';
import '../widgets/reusable_button.dart';
import '../widgets/reusable_text_field.dart';
import 'resultat_page.dart';

/// Primera pantalla: recull les dades del formulari.
class FormulariPage extends StatefulWidget {
  const FormulariPage({super.key});

  @override
  State<FormulariPage> createState() => _FormulariPageState();
}

class _FormulariPageState extends State<FormulariPage> {
  final _nomController = TextEditingController();
  final _emailController = TextEditingController();
  DateTime? _dataNaixement;

  @override
  void dispose() {
    // Alliberem els controladors quan tanquem aquesta pantalla.
    _nomController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  void _continuar() {
    final nom = _nomController.text.trim();
    final email = _emailController.text.trim();

    if (nom.isEmpty || email.isEmpty || _dataNaixement == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Omple el nom, el correu i la data de naixement.'),
        ),
      );
      return;
    }

    // Passem les dades a la segona pantalla mitjançant el constructor.
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ResultatPage(
          nom: nom,
          email: email,
          dataNaixement: _dataNaixement!,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Registre d'usuari")),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Icon(Icons.account_circle, size: 76, color: Color(0xFF3157A4)),
              const SizedBox(height: 8),
              Text(
                'Crea el teu perfil',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 24),
              ReusableTextField(
                label: 'Nom',
                controller: _nomController,
                icon: Icons.person,
              ),
              const SizedBox(height: 16),
              ReusableTextField(
                label: 'Correu electrònic',
                controller: _emailController,
                icon: Icons.email,
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 16),
              DateOfBirthField(
                onChanged: (date) {
                  // Guardem la data com a DateTime, no com a String.
                  setState(() => _dataNaixement = date);
                },
              ),
              const SizedBox(height: 28),
              ReusableButton(text: 'Continuar', onPressed: _continuar),
            ],
          ),
        ),
      ),
    );
  }
}
