import 'package:flutter/material.dart';

import '../../styles/theme/app_color.dart';


/// Reusable column selector dropdown with checkboxes
class ColumnSelector extends StatelessWidget {
  /// List of columns to show in the dropdown
  final List<ColumnItem> columns;

  /// Currently selected column IDs
  final Set<String> selectedIds;

  /// Called when a column is toggled
  final void Function(String columnId) onToggle;

  const ColumnSelector({
    super.key,
    required this.columns,
    required this.selectedIds,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(10),
      border: Border.all(
      color: AppColors.lightGrey
      )
      ),
      child: PopupMenuButton<String>(
        color: AppColors.white,
        icon: const Icon(Icons.view_column, color: AppColors.grey),
        tooltip: "Select Columns",
        offset: const Offset(0, 50),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        itemBuilder: (context) => columns.map((col) {
          return PopupMenuItem(
            value: col.id,
            height: 40,
            child: Row(
              children: [
                Checkbox(
                  value: selectedIds.contains(col.id),
                  onChanged: null, 
                  checkColor: AppColors.primary,
                  // activeColor: AppColors.primary,
                  fillColor: MaterialStateProperty.all(const Color.fromARGB(255, 255, 242, 217)),
                 
                  
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    col.title,
                    style: const TextStyle(fontSize: 14),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          );
        }).toList(),
        onSelected: onToggle,
      ),
    );
  }
}

/// Simple data class for a column
class ColumnItem {
  final String id;
  final String title;

  ColumnItem({required this.id, required this.title});
}