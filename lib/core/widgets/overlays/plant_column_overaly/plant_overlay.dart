import 'package:elios_app/core/styles/app_images.dart' show AppImages;
import 'package:elios_app/core/utils/utils.dart';
import 'package:elios_app/core/widgets/image_shell_component.dart';
import 'package:elios_app/core/widgets/overlays/reporting/components/reports_base_overlay.dart';
import 'package:elios_app/core/widgets/overlays/reporting/components/reports_check_box.dart';
import 'package:elios_app/core/widgets/overlays/reporting/components/reports_search_field.dart';
import 'package:flutter/material.dart';

class PlantListOverlay extends StatefulWidget {
  final Function(List<String>)? onColumnsChanged;

  const PlantListOverlay({super.key, this.onColumnsChanged});

  @override
  State<PlantListOverlay> createState() => _PlantListOverlayState();
}

class _PlantListOverlayState extends State<PlantListOverlay> {
  final _widgetKey = GlobalKey();
  final layerLink = LayerLink();
  List<String> columns = [
    'S.No',
    'SN Number',
    'Device Type',
    'Status',
    'Capacity',
    'Device Owner',
    'Location',
    'Expiration Date',
  ];
  List<bool> isSelected = [true, false, false, false, false, false, false, false];
  OverlayEntry? _overlayEntry;

  void _showOverlay() {
    final result = getOffSetAndSize(_widgetKey);
    if (result == null) return;
    _overlayEntry = OverlayEntry(
      builder: (context) => ReportsBaseOverlay(
        position: Offset(-100, result.$2.height + 8),
        layerLink: layerLink,
        onClose: _removeOverlay,
        child: PlantListSelectionOverlay(
          columns: columns,
          isSelected: isSelected,
          onColumnsChanged: (updatedColumns, updatedSelection) {
            setState(() {
              columns = updatedColumns;
              isSelected = updatedSelection;
            });
            widget.onColumnsChanged?.call(updatedColumns);
          },
          onClose: _removeOverlay,
        ),
      ),
    );
    Overlay.of(context).insert(_overlayEntry!);
  }

  void _removeOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  @override
  Widget build(BuildContext context) {
    // final selectedCount = isSelected.where((selected) => selected).length;

    return CompositedTransformTarget(
      link: layerLink,
      child: ImageShellComponent(
        key: _widgetKey,
        onTap: _showOverlay,
        image: AppImages.filterEdit,
      ),
    );
  }
}

class PlantListSelectionOverlay extends StatefulWidget {
  final List<String> columns;
  final List<bool> isSelected;
  final Function(List<String>, List<bool>) onColumnsChanged;
  final VoidCallback onClose;

  const PlantListSelectionOverlay({
    super.key,
    required this.columns,
    required this.isSelected,
    required this.onColumnsChanged,
    required this.onClose,
  });

  @override
  State<PlantListSelectionOverlay> createState() => _PlantListSelectionOverlayState();
}

class _PlantListSelectionOverlayState extends State<PlantListSelectionOverlay> {
  late List<String> filteredColumns;
  late List<bool> workingSelection;
  final TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    workingSelection = List.from(widget.isSelected);
    filteredColumns = widget.columns;
  }

  void _filterColumns(String query) {
    setState(() {
      if (query.isEmpty) {
        filteredColumns = widget.columns;
      } else {
        filteredColumns = widget.columns
            .where((column) => column.toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  void _toggleColumn(int index, bool? value) {
    setState(() {
      final originalIndex = widget.columns.indexOf(filteredColumns[index]);
      if (originalIndex != -1) {
        workingSelection[originalIndex] = value ?? false;
      }
    });
    widget.onColumnsChanged(widget.columns, workingSelection);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Text(
                "${workingSelection.where((selected) => selected).length} Column${workingSelection.where((selected) => selected).length != 1 ? 's' : ''} selected",
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Spacer(),
              const Icon(Icons.sort, size: 20),
              const SizedBox(width: 8),
              const Icon(Icons.filter_alt_outlined, size: 20),
            ],
          ),
        ),
        ReportsSearchField(
          hintText: 'Search',
          controller: searchController,
          onChanged: _filterColumns,
        ),
        SizedBox(
          height: 200,
          child: ListView.builder(
            itemCount: filteredColumns.length,
            itemBuilder: (context, index) {
              final column = filteredColumns[index];
              final originalIndex = widget.columns.indexOf(column);
              return ReportsCheckBox(
                title: column,
                isSelected: workingSelection[originalIndex],
                onChanged: (value) => _toggleColumn(index, value),
              );
            },
          ),
        ),
      ],
    );
  }
}