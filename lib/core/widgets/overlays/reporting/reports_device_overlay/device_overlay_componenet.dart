import 'package:elios_app/core/widgets/overlays/reporting/components/reports_check_box.dart';
import 'package:elios_app/core/widgets/overlays/reporting/components/reports_search_field.dart';
import 'package:flutter/material.dart';
import '../components/reports_model.dart';

class DeviceSelectionOverlay extends StatefulWidget {
  final List<DeviceModel> devices;
  final Function(List<DeviceModel>) onDevicesChanged;
  final VoidCallback onClose;

  const DeviceSelectionOverlay({
    super.key,
    required this.devices,
    required this.onDevicesChanged,
    required this.onClose,
  });

  @override
  State<DeviceSelectionOverlay> createState() => _DeviceSelectionOverlayState();
}

class _DeviceSelectionOverlayState extends State<DeviceSelectionOverlay> {
  late List<DeviceModel> filteredDevices;
  late List<DeviceModel> workingDevices;
  final TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    workingDevices = widget.devices.map((device) => device.copyWith()).toList();
    filteredDevices = workingDevices;
  }

  void _filterDevices(String query) {
    setState(() {
      if (query.isEmpty) {
        filteredDevices = workingDevices;
      } else {
        filteredDevices = workingDevices
            .where((device) =>
                device.name.toLowerCase().contains(query.toLowerCase()) ||
                device.id.toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  void _toggleDevice(int index, bool? value) {
    setState(() {
      final deviceIndex = workingDevices
          .indexWhere((device) => device.id == filteredDevices[index].id);
      if (deviceIndex != -1) {
        workingDevices[deviceIndex] =
            workingDevices[deviceIndex].copyWith(isSelected: value ?? false);
        filteredDevices[index] =
            filteredDevices[index].copyWith(isSelected: value ?? false);
      }
    });
    widget.onDevicesChanged(workingDevices);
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
                "${workingDevices.where((d) => d.isSelected).length} Device selected",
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
          onChanged: _filterDevices,
        ),
        SizedBox(
          height: 200,
          child: ListView.builder(
            itemCount: filteredDevices.length,
            itemBuilder: (context, index) {
              final device = filteredDevices[index];
              return ReportsCheckBox(
                title: device.id,
                isSelected: device.isSelected,
                onChanged: (value) => _toggleDevice(index, value),
              );
            },
          ),
        ),
      ],
    );
  }
}
