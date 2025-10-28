import 'package:flutter/material.dart';
import 'package:elios_app/core/widgets/elios_dropdown.dart';

class SettingsDropdown<T> extends StatelessWidget {
  final String label;
  final List<T> items;
  final T? selectedItem;
  final void Function(T?) onChanged;
  final String Function(T) getLabel;
  final String hintText;

  const SettingsDropdown({
    super.key,
    required this.label,
    required this.items,
    required this.onChanged,
    required this.getLabel,
    this.selectedItem,
    this.hintText = 'Select option',
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 16,
            // fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        EliosDropdown<T>(
          items: items,
          selectedItem: selectedItem,
          onItemSelected: onChanged,
          getLabel: getLabel,
          hintText: hintText,
        ),
      ],
    );
  }
}
