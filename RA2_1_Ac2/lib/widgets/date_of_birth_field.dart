import 'package:flutter/material.dart';

/// Widget reutilitzable per seleccionar i mostrar una data de naixement.
///
/// Treballa amb DateTime i retorna el valor seleccionat mitjançant onChanged.
class DateOfBirthField extends StatefulWidget {
  /// Etiqueta que es mostra a sobre de la data.
  final String label;

  /// Data inicial opcional.
  final DateTime? initialDate;

  /// Data més antiga que es pot seleccionar.
  final DateTime firstDate;

  /// Data més recent que es pot seleccionar.
  /// Per defecte és avui, per evitar dates futures.
  final DateTime? lastDate;

  /// Callback que comunica la data escollida a la pantalla pare.
  final ValueChanged<DateTime> onChanged;

  /// Constructor del selector de data reutilitzable.
  const DateOfBirthField({
    super.key,
    this.label = 'Data de naixement',
    this.initialDate,
    this.firstDate = const DateTime(1900),
    this.lastDate,
    required this.onChanged,
  });

  @override
  State<DateOfBirthField> createState() => _DateOfBirthFieldState();
}

class _DateOfBirthFieldState extends State<DateOfBirthField> {
  DateTime? _selectedDate;

  @override
  void initState() {
    super.initState();
    _selectedDate = widget.initialDate;
  }

  @override
  void didUpdateWidget(covariant DateOfBirthField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialDate != widget.initialDate) {
      _selectedDate = widget.initialDate;
    }
  }

  // Converteix la data a dia/mes/any sense necessitar cap paquet extern.
  String _formatDate(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    return '$day/$month/${date.year}';
  }

  Future<void> _selectDate() async {
    final today = DateTime.now();
    final maximumDate = widget.lastDate ?? today;
    final initial = _selectedDate ?? DateTime(2000, 1, 1);
    // showDatePicker necessita una data inicial dins del rang permès.
    final safeInitial = initial.isAfter(maximumDate)
        ? maximumDate
        : initial.isBefore(widget.firstDate)
            ? widget.firstDate
            : initial;

    final picked = await showDatePicker(
      context: context,
      initialDate: safeInitial,
      firstDate: widget.firstDate,
      lastDate: maximumDate,
      helpText: widget.label,
      cancelText: 'CANCEL·LAR',
      confirmText: 'ACCEPTAR',
    );

    if (picked != null) {
      setState(() => _selectedDate = picked);
      widget.onChanged(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: _selectDate,
      borderRadius: BorderRadius.circular(8),
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: widget.label,
          prefixIcon: const Icon(Icons.calendar_month),
          suffixIcon: const Icon(Icons.arrow_drop_down),
          border: const OutlineInputBorder(),
        ),
        child: Text(
          _selectedDate == null
              ? 'Selecciona una data'
              : _formatDate(_selectedDate!),
        ),
      ),
    );
  }
}
