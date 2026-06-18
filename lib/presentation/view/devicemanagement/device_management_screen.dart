import 'dart:async';
import 'package:elios_app/core/utils/extension.dart';
import 'package:elios_app/presentation/view/devicemanagement/components/device_chart_custom.dart';
import 'package:elios_app/presentation/view/devicemanagement/components/device_overview_section.dart';
import 'package:elios_app/presentation/view/devicemanagement/components/devicel_ist.dart'
    show DeviceList;
import 'package:elios_app/presentation/logic/listing/device_management/device_list_cubit.dart';
import 'package:elios_app/presentation/logic/listing/device_management/device_list_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/core/widgets/elios_responsiveness.dart';

enum DeviceType { total, inverter, battery }

class DevicemanagementScreen extends StatefulWidget {
  const DevicemanagementScreen({super.key});
  @override
  State<DevicemanagementScreen> createState() => _DevicemanagementScreenState();
}

class _DevicemanagementScreenState extends State<DevicemanagementScreen> {
  late DeviceListCubit _cubit;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _cubit = DeviceListCubit();
    _timer = Timer.periodic(const Duration(minutes: 5), (_) {
      if (mounted) {
        // Only run fetch if the screen is currently visible top-most
        final bool isCurrent = ModalRoute.of(context)?.isCurrent ?? true;
        if (isCurrent) {
          _cubit.refresh();
          _cubit.refreshOverview();
          _cubit.refreshChart();
        }
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _cubit.close();
    super.dispose();
  }

  DeviceType selectedDeviceType = DeviceType.total;
  String _mapDeviceTypeToString(DeviceType type) {
    switch (type) {
      case DeviceType.inverter:
        return 'INVERTER';
      case DeviceType.battery:
        return 'BATTERY';
      case DeviceType.total:
        return 'ALL';
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<DeviceListCubit>.value(
      value: _cubit,
      child: Builder(builder: (context) {
        return BlocBuilder<DeviceListCubit, DeviceListState>(
          builder: (context, state) {
            return EliosResponsiveness(
              mobile: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DeviceOverviewSection(
                      selectedDeviceType: selectedDeviceType,
                      onDeviceSelected: (type) {
                        setState(() {
                          selectedDeviceType = type;
                        });
                        // Filter devices by type
                        context.read<DeviceListCubit>().filterByDeviceType(
                              _mapDeviceTypeToString(type),
                            );
                      },
                    ),
                    // if (selectedDeviceType == DeviceType.total)
                    //   DeviceChartCustom(),
                    SizedBox(
                      height: context.height * 1.2,
                      child: DeviceList(),
                    ),
                  ],
                ),
              ),
              desktop: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DeviceOverviewSection(
                      selectedDeviceType: selectedDeviceType,
                      onDeviceSelected: (type) {
                        setState(() {
                          selectedDeviceType = type;
                        });
                        // Filter devices by type
                        context.read<DeviceListCubit>().filterByDeviceType(
                              _mapDeviceTypeToString(type),
                            );
                      },
                    ),
                    // if (selectedDeviceType == DeviceType.total)
                    //   DeviceChartCustom(),
                    SizedBox(
                      height: context.height * 1.2,
                      child: DeviceList(),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}

class DetailRow extends StatelessWidget {
  final String label;
  final String value;
  const DetailRow({super.key, required this.label, required this.value});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 14),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class ChartData {
  ChartData(
      this.month, this.inverters, this.batteries, this.faults, this.total);
  final String month;
  final int inverters;
  final int batteries;
  final int faults;
  final int total;
}
