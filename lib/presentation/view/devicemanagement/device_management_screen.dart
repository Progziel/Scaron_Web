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
import 'package:gap/gap.dart';

enum DeviceType { total, inverter, battery }

class DevicemanagementScreen extends StatefulWidget {
  const DevicemanagementScreen({super.key});

  @override
  State<DevicemanagementScreen> createState() => _DevicemanagementScreenState();
}

class _DevicemanagementScreenState extends State<DevicemanagementScreen> {
  DeviceType selectedDeviceType = DeviceType.total;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<DeviceListCubit>(
          create: (context) => DeviceListCubit(),
        ),
      ],
      child: Builder(builder: (context) {
        return BlocBuilder<DeviceListCubit, DeviceListState>(
          builder: (context, state) {
            return EliosResponsiveness(
              mobile: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DeviceOverviewSection(
                      selectedDeviceType: selectedDeviceType,
                      onDeviceSelected: (type) {
                        setState(() {
                          selectedDeviceType = type;
                        });
                      },
                    ),
                    const Gap(20),
                    if (selectedDeviceType == DeviceType.total)
                      DeviceChartCustom(),
                    const Gap(20),
                    SizedBox(
                      height: context.height * 0.8,
                      child: DeviceList(),
                    ),
                  ],
                ),
              ),
              desktop: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DeviceOverviewSection(
                      selectedDeviceType: selectedDeviceType,
                      onDeviceSelected: (type) {
                        setState(() {
                          selectedDeviceType = type;
                        });
                      },
                    ),
                    const Gap(24),
                    if (selectedDeviceType == DeviceType.total)
                      DeviceChartCustom(),
                    const Gap(24),
                    Expanded(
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
  ChartData(this.month, this.online, this.offline, this.faults, this.total);
  final String month;
  final double online;
  final double offline;
  final double faults;
  final double total;
}
