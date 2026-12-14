import 'package:flutter/material.dart';

void main() {
  runApp(const FormulariApp());
}

/// Aplicació principal de la pràctica RA2_1_Ac1.
class FormulariApp extends StatelessWidget {
  const FormulariApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Formulari i navegació',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF6750A4)),
        scaffoldBackgroundColor: const Color(0xFFF7F5FC),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFFE5E0EC)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFF6750A4), width: 2),
          ),
        ),
      ),
      home: const FormulariScreen(),
    );
  }
}

/// Primera pantalla: recull les dades amb un formulari.
class FormulariScreen extends StatefulWidget {
  const FormulariScreen({super.key});

  @override
  State<FormulariScreen> createState() => _FormulariScreenState();
}

class _FormulariScreenState extends State<FormulariScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nomController = TextEditingController();
  final _emailController = TextEditingController();

  bool _acceptaTermes = false;
  String? _ciutatSeleccionada;

  final List<String> _ciutats = const [
    'Valls',
    'Tarragona',
    'Reus',
    'Barcelona',
    'Girona',
  ];

  @override
  void dispose() {
    // Alliberem els controladors quan tanquem aquesta pantalla.
    _nomController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _obrirResum() async {
    // Primer comprovem que els camps del formulari siguin correctes.
    if (!_formKey.currentState!.validate()) return;

    if (!_acceptaTermes) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Has d'acceptar els termes i condicions.")),
      );
      return;
    }

    if (_ciutatSeleccionada == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Selecciona una ciutat.')),
      );
      return;
    }

    // Enviem les dades a la segona pantalla i esperem el valor de retorn.
    final resultat = await Navigator.push<String>(
      context,
      MaterialPageRoute(
        builder: (context) => ResumScreen(
          nom: _nomController.text.trim(),
          email: _emailController.text.trim(),
          ciutat: _ciutatSeleccionada!,
        ),
      ),
    );

    // Navigator.pop() de la segona pantalla retorna aquest resultat.
    if (!mounted) return;
    if (resultat != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Resposta rebuda: $resultat')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Registre d'usuari"),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(22),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Icon(Icons.assignment_ind_rounded, size: 58),
                    const SizedBox(height: 12),
                    Text(
                      'Les teves dades',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Omple el formulari per continuar.',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 28),
                    TextFormField(
                      controller: _nomController,
                      textCapitalization: TextCapitalization.words,
                      decoration: const InputDecoration(
                        labelText: 'Nom',
                        hintText: 'Escriu el teu nom',
                        prefixIcon: Icon(Icons.person_outline),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Introdueix el teu nom.';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: const InputDecoration(
                        labelText: 'Correu electrònic',
                        hintText: 'nom@exemple.com',
                        prefixIcon: Icon(Icons.email_outlined),
                      ),
                      validator: (value) {
                        final email = value?.trim() ?? '';
                        final patro = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
                        if (!patro.hasMatch(email)) {
                          return 'Introdueix un correu vàlid.';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    DropdownButtonFormField<String>(
                      value: _ciutatSeleccionada,
                      decoration: const InputDecoration(
                        labelText: 'Ciutat',
                        prefixIcon: Icon(Icons.location_city_outlined),
                      ),
                      items: _ciutats
                          .map((ciutat) => DropdownMenuItem(
                                value: ciutat,
                                child: Text(ciutat),
                              ))
                          .toList(),
                      onChanged: (value) {
                        setState(() => _ciutatSeleccionada = value);
                      },
                    ),
                    const SizedBox(height: 8),
                    Card(
                      color: Colors.white,
                      elevation: 0,
                      child: CheckboxListTile(
                        value: _acceptaTermes,
                        controlAffinity: ListTileControlAffinity.leading,
                        title: const Text('Accepto els termes i condicions'),
                        subtitle: const Text('És necessari per continuar.'),
                        onChanged: (value) {
                          setState(() => _acceptaTermes = value ?? false);
                        },
                      ),
                    ),
                    const SizedBox(height: 22),
                    FilledButton.icon(
                      onPressed: _obrirResum,
                      icon: const Icon(Icons.arrow_forward),
                      label: const Padding(
                        padding: EdgeInsets.symmetric(vertical: 14),
                        child: Text('Continuar'),
                      ),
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

/// Segona pantalla: mostra les dades rebudes de la primera pantalla.
class ResumScreen extends StatelessWidget {
  final String nom;
  final String email;
  final String ciutat;

  const ResumScreen({
    super.key,
    required this.nom,
    required this.email,
    required this.ciutat,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Resum de les dades'),
        centerTitle: true,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Card(
              color: Colors.white,
              elevation: 1,
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Icon(Icons.verified_user_outlined, size: 58),
                    const SizedBox(height: 12),
                    Text(
                      'Comprovació del registre',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 24),
                    _Dada(label: 'Nom', value: nom, icon: Icons.person),
                    _Dada(label: 'Correu', value: email, icon: Icons.email),
                    _Dada(label: 'Ciutat', value: ciutat, icon: Icons.location_city),
                    const SizedBox(height: 22),
                    FilledButton.icon(
                      onPressed: () {
                        // Retornem un text a la primera pantalla.
                        Navigator.pop(context, 'REGISTRE CONFIRMAT');
                      },
                      icon: const Icon(Icons.check_circle_outline),
                      label: const Padding(
                        padding: EdgeInsets.symmetric(vertical: 14),
                        child: Text('Confirmar i tornar'),
                      ),
                    ),
                    TextButton(
                      onPressed: () => Navigator.pop(context, 'TORNADA SENSE CONFIRMAR'),
                      child: const Text('Tornar sense confirmar'),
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

/// Petit component reutilitzable per mostrar una dada del formulari.
class _Dada extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _Dada({
    required this.label,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon),
      title: Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(value),
    );
  }
}
