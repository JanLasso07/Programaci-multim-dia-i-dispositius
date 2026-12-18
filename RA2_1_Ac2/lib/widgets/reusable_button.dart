import 'package:flutter/material.dart';

/// Botó reutilitzable amb estil comú a tota l'aplicació.
class ReusableButton extends StatelessWidget {
  /// Text que apareix dins del botó.
  final String text;

  /// Funció que s'executa quan l'usuari prem el botó.
  final VoidCallback onPressed;

  /// Constructor del botó reutilitzable.
  const ReusableButton({
    super.key,
    required this.text,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: FilledButton(
        onPressed: onPressed,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 14),
          child: Text(text),
        ),
      ),
    );
  }
}
