import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'text_field_widget.dart';

class EliosDateField extends StatefulWidget {
  const EliosDateField({
    super.key,
    required this.onChanged,
    required this.labelText,
    this.preFilledDate,
    this.hintText,
    this.firstDate,
    this.lastDate,
    this.allowPast = false, // DEFAULT: false → only future dates
  });

  final void Function(DateTime) onChanged;
  final DateTime? preFilledDate;
  final String labelText;
  final String? hintText;
  final DateTime? firstDate;
  final DateTime? lastDate;
  final bool allowPast; // NEW: false = future only

  @override
  _DateInputFieldState createState() => _DateInputFieldState();
}

class _DateInputFieldState extends State<EliosDateField> {
  final _dateController = TextEditingController();
  DateTime? _selectedDate;

  Future<void> _selectDate(BuildContext context) async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    // Determine firstDate based on allowPast
    final DateTime effectiveFirstDate = widget.firstDate ??
        (widget.allowPast
            ? today.subtract(const Duration(days: 365 * 5)) // 5 years back
            : today.add(const Duration(days: 1))); // tomorrow

    final effectiveLastDate = widget.lastDate ??
        today.add(const Duration(days: 365 * 10)); // 10 years ahead

    // Clamp initial date
    final initialDate = _selectedDate ?? (widget.allowPast ? today : effectiveFirstDate);
    final clampedInitialDate = initialDate.isBefore(effectiveFirstDate)
        ? effectiveFirstDate
        : initialDate.isAfter(effectiveLastDate)
            ? effectiveLastDate
            : initialDate;

    final pickedDate = await showDatePicker(
      context: context,
      initialDate: clampedInitialDate,
      firstDate: effectiveFirstDate,
      lastDate: effectiveLastDate,
    );

    if (pickedDate != null && pickedDate != _selectedDate) {
      widget.onChanged(pickedDate);
      setState(() {
        _selectedDate = pickedDate;
        _dateController.text = DateFormat('MM-dd-yyyy').format(pickedDate);
      });
    }
  }

  @override
  void initState() {
    super.initState();
    if (widget.preFilledDate != null) {
      checkPrefilledDate();
    }
  }

  void checkPrefilledDate() {
    final preFilled = widget.preFilledDate!;
    final today = DateTime.now();

    // If allowPast = false and preFilled is not in future → fallback to tomorrow
    if (!widget.allowPast && !preFilled.isAfter(today)) {
      final tomorrow = today.add(const Duration(days: 1));
      _selectedDate = tomorrow;
      _dateController.text = DateFormat('MM-dd-yyyy').format(tomorrow);
    } else {
      _selectedDate = preFilled;
      _dateController.text = DateFormat('MM-dd-yyyy').format(preFilled);
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return TextFieldWidget(
      labelText: widget.labelText,
      hintText: widget.hintText,
      controller: _dateController,
      onTap: () => _selectDate(context),
      readOnly: true,
    );
  }

  @override
  void dispose() {
    _dateController.dispose();
    super.dispose();
  }
}