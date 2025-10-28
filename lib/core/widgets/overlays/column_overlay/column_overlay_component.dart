import 'package:elios_app/core/widgets/overlays/reporting/components/reports_action_buttons.dart';
import 'package:elios_app/core/widgets/overlays/reporting/components/reports_check_box.dart';
import 'package:flutter/material.dart';
import '../reporting/components/reports_model.dart';

class ColumnOverlayComponent extends StatefulWidget {
  final List<ColumnModel> columns;
  final Function(List<ColumnModel>) onColumnsChanged;
  final VoidCallback onClose;

  const ColumnOverlayComponent({
    super.key,
    required this.columns,
    required this.onColumnsChanged,
    required this.onClose,
  });

  @override
  State<ColumnOverlayComponent> createState() => _ColumnDisplayOverlayState();
}

class _ColumnDisplayOverlayState extends State<ColumnOverlayComponent> {
  late List<ColumnModel> workingColumns;

  @override
  void initState() {
    super.initState();
    workingColumns = widget.columns.map((column) => column.copyWith()).toList();
  }

  void _toggleColumn(int index, bool? value) {
    setState(() {
      workingColumns[index] =
          workingColumns[index].copyWith(isVisible: value ?? false);
    });
  }

  void _showHideAll() {
    // Toggle show/hide all logic
    final allVisible = workingColumns.every((column) => column.isVisible);
    setState(() {
      workingColumns = workingColumns
          .map((column) => column.copyWith(isVisible: !allVisible))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Header
        Container(
          padding: const EdgeInsets.all(16),
          child: const Row(
            children: [
              Text(
                "Column Display",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Spacer(),
              Text(
                "Cost \$",
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ),

        const Divider(height: 1),

        // Report Section
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              "Report",
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.grey,
              ),
            ),
          ),
        ),

        // Column List
        SizedBox(
          height: 200,
          child: ListView.builder(
            itemCount: workingColumns.length,
            itemBuilder: (context, index) {
              final column = workingColumns[index];
              return ReportsCheckBox(
                title: column.name,
                isSelected: column.isVisible,
                onChanged: (value) => _toggleColumn(index, value),
              );
            },
          ),
        ),

        const Divider(height: 1),

        // Show/Hide All Button
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              const Icon(Icons.visibility, color: Colors.orange),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: _showHideAll,
                child: const Text(
                  "Show/Hide All",
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.orange,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const Spacer(),
              Text(
                workingColumns.where((c) => c.isVisible).length.toString(),
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),

        const Divider(height: 1),

        ReportsActionButtons(
          onCancel: widget.onClose,
          onApply: () {
            widget.onColumnsChanged(workingColumns);
            widget.onClose();
          },
          applyText: 'Close',
        ),
      ],
    );
  }
}
