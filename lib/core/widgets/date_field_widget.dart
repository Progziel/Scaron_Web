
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
  });
  final void Function(DateTime) onChanged;
  final DateTime? preFilledDate;
  final String labelText;
  final String? hintText;
    final DateTime? firstDate;
  final DateTime? lastDate;

  @override
  _DateInputFieldState createState() => _DateInputFieldState();
}

class _DateInputFieldState extends State<EliosDateField> {
  final _dateController = TextEditingController();
  DateTime? _selectedDate;

  Future<void> _selectDate(BuildContext context) async {
    final now = DateTime.now();
    final effectiveFirstDate = widget.firstDate ?? now;
    final effectiveLastDate = widget.lastDate ?? now.add(const Duration(days: 365 * 10)); // Default 10 years in future

    final pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? now,
      firstDate: effectiveFirstDate,
      lastDate: effectiveLastDate,
    );

    if (pickedDate != null && pickedDate != _selectedDate) {
      widget.onChanged(pickedDate);
      setState(() {
        _selectedDate = pickedDate;
        _dateController.text = DateFormat('MM-dd-yyyy').format(_selectedDate!);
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
    _selectedDate = widget.preFilledDate;
    _dateController.text = DateFormat('MM-dd-yyyy').format(_selectedDate!);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return TextFieldWidget(
      labelText: widget.labelText,
      hintText: widget.hintText,
      controller: _dateController,
      onTap: () {
        _selectDate(context);
      },
      readOnly: true,
    );
  }

  @override
  void dispose() {
    _dateController.dispose();
    super.dispose();
  }
}