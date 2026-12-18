import 'package:flutter/material.dart';
import '../widgets/reusable_button.dart';

/// Segona pantalla: mostra les dades rebudes i utilitza una imatge de fons.
class ResultatPage extends StatelessWidget {
  /// Nom rebut des del formulari.
  final String nom;

  /// Correu rebut des del formulari.
  final String email;

  /// Data de naixement rebuda com a DateTime.
  final DateTime dataNaixement;

  const ResultatPage({
    super.key,
    required this.nom,
    required this.email,
    required this.dataNaixement,
  });

  String get _dataFormatada {
    final dia = dataNaixement.day.toString().padLeft(2, '0');
    final mes = dataNaixement.month.toString().padLeft(2, '0');
    return '$dia/$mes/${dataNaixement.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Resum del registre'),
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
      ),
      extendBodyBehindAppBar: true,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        // La imatge és un asset declarat al pubspec.yaml.
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/fons_pantalla2.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.94),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.check_circle, color: Colors.green, size: 64),
                    const SizedBox(height: 12),
                    Text(
                      'Registre completat!',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 22),
                    _InfoRow(icon: Icons.person, label: 'Nom', value: nom),
                    _InfoRow(icon: Icons.email, label: 'Correu', value: email),
                    _InfoRow(
                      icon: Icons.cake,
                      label: 'Data de naixement',
                      value: _dataFormatada,
                    ),
                    const SizedBox(height: 24),
                    ReusableButton(
                      text: 'Tornar al formulari',
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Fila petita reutilitzada per presentar cada dada del resum.
class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: const Color(0xFF3157A4)),
      title: Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(value),
    );
  }
}
