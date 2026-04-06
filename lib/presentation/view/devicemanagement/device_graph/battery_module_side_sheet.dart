import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/styles/app_styles.dart';
import '../../../../../core/styles/theme/app_color.dart';
import '../../../../../core/widgets/app_indicator.dart';
import '../../../../../core/widgets/no_data_widget.dart';
import '../../../../../data/models/device_model/device_battery_detail_model.dart';
import '../../../../../data/repositories/third_party_repository/device_repository/battery_graph_repo.dart';
import '../../../logic/device_detail/device_battery_detail/battery_detail_cubit.dart';
import '../../../logic/device_detail/device_battery_detail/battery_detail_state.dart';

class BatteryModuleSideSheet extends StatelessWidget {
  final String sn;

  const BatteryModuleSideSheet({super.key, required this.sn});

  static void show(BuildContext context, String sn) {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'Dismiss',
      transitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (context, animation, secondaryAnimation) {
        return Align(
          alignment: Alignment.centerRight,
          child: Material(
            elevation: 8,
            child: SizedBox(
              width: MediaQuery.of(context).size.width * 0.8,
              height: double.infinity,
              child: BlocProvider(
                create: (_) => BatteryDetailCubit(
                  BatteryThirdPartyRepository(),
                  sn: sn,
                ),
                child: BatteryModuleSideSheet(sn: sn),
              ),
            ),
          ),
        );
      },
      transitionBuilder: (context, animation, secondaryAnimation, child) {
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(1.0, 0.0),
            end: Offset.zero,
          ).animate(animation),
          child: child,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),
      appBar: AppBar(
        title: Text(sn, style: AppStyles.heading(fontSize: 18)),
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.close, color: Colors.grey),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
      body: BlocBuilder<BatteryDetailCubit, BatteryDetailState>(
        builder: (context, state) {
          if (state.status == BatteryDetailStatus.loading || state.status == BatteryDetailStatus.initial) {
            return const Center(child: AppIndicator());
          } else if (state.status == BatteryDetailStatus.error) {
            return NoDataWidget(
              onTap: () {
                context.read<BatteryDetailCubit>().fetchDetail();
              },
            );
          }

          final data = state.data;
          if (data == null) {
            return const Center(child: Text("No Data Available"));
          }

          return ListView(
            padding: const EdgeInsets.all(16.0),
            children: [
              _buildSectionCard("Cell Voltage", _buildCellVoltageGrid(data)),
              const SizedBox(height: 16),
              _buildSectionCard("Temp.", _buildTempGrid(data)),
              const SizedBox(height: 16),
              _buildSectionCard("Current", _buildCurrentSection(data)),
              const SizedBox(height: 16),
              _buildSectionCard("Battery Protection", _buildProtectionSection(data)),
            ],
          );
        },
      ),
    );
  }

  Widget _buildSectionCard(String title, Widget child) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(width: 3, height: 16, color: AppColors.primary),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ],
          ),
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }

  Widget _buildCellVoltageGrid(DeviceBatteryDetailModel data) {
    if (data.cellVoltages.isEmpty) return const Text("N/A");
    return LayoutBuilder(
      builder: (context, constraints) {
        int crossAxisCount = constraints.maxWidth > 600 ? 4 : 2;
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            childAspectRatio: 3,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemCount: data.cellVoltages.length,
          itemBuilder: (context, index) {
            return _buildItemValue(
               data.cellVoltages[index].contains('V') ? data.cellVoltages[index] : '${data.cellVoltages[index]}V',
               'Cell ${index + 1}'
            );
          },
        );
      }
    );
  }

  Widget _buildTempGrid(DeviceBatteryDetailModel data) {
    if (data.temperatures.isEmpty) return const Text("N/A");
    return LayoutBuilder(
      builder: (context, constraints) {
        int crossAxisCount = constraints.maxWidth > 600 ? 4 : 2;
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            childAspectRatio: 3,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemCount: data.temperatures.length,
          itemBuilder: (context, index) {
            String label = 'Temp ${index + 1}';
            if (index == data.temperatures.length - 1 && data.temperatures.length > 5) {
               label = 'Ambient Temp';
            }
            return _buildItemValue(
               data.temperatures[index].contains('°C') ? data.temperatures[index] : '${data.temperatures[index]}°C',
               label
            );
          },
        );
      }
    );
  }

  Widget _buildCurrentSection(DeviceBatteryDetailModel data) {
    return _buildItemValue(
       data.current != null ? (data.current!.contains('A') ? data.current! : '${data.current}A') : 'N/A',
       'Current'
    );
  }

  Widget _buildProtectionSection(DeviceBatteryDetailModel data) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(child: _buildItemValue(
           data.batteryCurrentLimit != null ? (data.batteryCurrentLimit!.contains('A') ? data.batteryCurrentLimit! : '${data.batteryCurrentLimit}A') : 'N/A',
           'Battery Current Limit'
        )),
        Expanded(child: _buildItemValue(
           data.chargeTempLimit != null ? (data.chargeTempLimit!.contains('°C') ? data.chargeTempLimit! : '${data.chargeTempLimit}°C') : 'N/A',
           'Charge Temp Limit'
        )),
        Expanded(child: _buildItemValue(
           data.dischargeTempLimit != null ? (data.dischargeTempLimit!.contains('°C') ? data.dischargeTempLimit! : '${data.dischargeTempLimit}°C') : 'N/A',
           'Discharge Temp Limit'
        )),
      ],
    );
  }

  Widget _buildItemValue(String value, String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(value, style: const TextStyle(fontSize: 14, color: Colors.black87)),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
      ],
    );
  }
}
