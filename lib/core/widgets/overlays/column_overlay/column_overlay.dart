import 'package:elios_app/core/styles/app_images.dart';
import 'package:flutter/material.dart';
import '../../../utils/utils.dart';
import '../../image_shell_component.dart';
import '../reporting/components/reports_base_overlay.dart';
import '../reporting/components/reports_model.dart';
import 'column_overlay_component.dart';

class ColumnOverlay extends StatefulWidget {
  final Function(List<ColumnModel>)? onColumnsChanged;
  final List<ColumnModel>? columns;

  ColumnOverlay({super.key, this.onColumnsChanged, List<ColumnModel>? columns})
      : columns = columns ??
            [
              ColumnModel(name: 'SN Number'),
              ColumnModel(name: 'Capacity'),
              ColumnModel(name: 'Location'),
              ColumnModel(name: 'Installer name'),
              ColumnModel(name: 'Wifi Strength'),
              ColumnModel(name: 'Battery State'),
            ];

  @override
  State<ColumnOverlay> createState() => _ColumnOverlayState();
}

class _ColumnOverlayState extends State<ColumnOverlay> {
  final _widgetKey = GlobalKey();
  final layerLink = LayerLink();
  List<ColumnModel> columns = [];
  OverlayEntry? _overlayEntry;

  @override
  void initState() {
    super.initState();
    columns = widget.columns ?? [];
  }

  void _showOverlay() {
    final result = getOffSetAndSize(_widgetKey);
    if (result == null) return;
    _overlayEntry = OverlayEntry(
      builder: (context) => ReportsBaseOverlay(
        layerLink: layerLink,
        position: Offset(-300, result.$2.height + 8),
        onClose: _removeOverlay,
        child: ColumnOverlayComponent(
          columns: columns,
          onColumnsChanged: (updatedColumns) {
            setState(() {
              columns = updatedColumns;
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
