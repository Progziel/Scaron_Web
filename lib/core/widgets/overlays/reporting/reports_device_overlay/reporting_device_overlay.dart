import 'package:elios_app/core/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import '../components/reports_base_overlay.dart';
import '../components/reports_model.dart';
import 'device_overlay_componenet.dart';

class ReportingDeviceOverlay extends StatefulWidget {
  final Function(List<DeviceModel>)? onDevicesChanged;

  const ReportingDeviceOverlay({super.key, this.onDevicesChanged});

  @override
  State<ReportingDeviceOverlay> createState() => _ReportingDeviceOverlayState();
}

class _ReportingDeviceOverlayState extends State<ReportingDeviceOverlay> {
  final _widgetKey = GlobalKey();
  final layerLink = LayerLink();
  List<DeviceModel> devices = [
    DeviceModel(id: '103120124210221', name: 'Device 1', isSelected: true),
    DeviceModel(id: '103120124210222', name: 'Device 2'),
    DeviceModel(id: '103120124210223', name: 'Device 3'),
    DeviceModel(id: '103120124210224', name: 'Device 4'),
  ];

  OverlayEntry? _overlayEntry;

  void _showOverlay() {
    final result = getOffSetAndSize(_widgetKey);
    if (result == null) return;
    _overlayEntry = OverlayEntry(
      builder: (context) => ReportsBaseOverlay(
        position: Offset(-100, result.$2.height + 8),
        layerLink: layerLink,
        onClose: _removeOverlay,
        child: DeviceSelectionOverlay(
          devices: devices,
          onDevicesChanged: (updatedDevices) {
            setState(() {
              devices = updatedDevices;
            });
            widget.onDevicesChanged?.call(updatedDevices);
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
    final selectedCount = devices.where((d) => d.isSelected).length;

    return CompositedTransformTarget(
      link: layerLink,
      child: InkWell(
        key: _widgetKey,
        onTap: _showOverlay,
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.black45),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                  "$selectedCount Device${selectedCount != 1 ? 's' : ''} Selected"),
              const Gap(10),
              const Icon(Icons.arrow_drop_down),
            ],
          ),
        ),
      ),
    );
  }
}
