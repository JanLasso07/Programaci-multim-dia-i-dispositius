import 'package:flutter/material.dart';

/// Camp de text reutilitzable per no repetir el mateix TextField.
class ReusableTextField extends StatelessWidget {
  /// Etiqueta que es mostra dins del camp.
  final String label;

  /// Controlador que permet llegir el text introduït.
  final TextEditingController controller;

  /// Icona opcional que apareix al principi del camp.
  final IconData? icon;

  /// Tipus de teclat que s'obrirà.
  final TextInputType keyboardType;

  /// Constructor del camp reutilitzable.
  const ReusableTextField({
    super.key,
    required this.label,
    required this.controller,
    this.icon,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: icon == null ? null : Icon(icon),
      ),
    );
  }
}
