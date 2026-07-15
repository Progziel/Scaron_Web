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
              width: MediaQuery.of(context).size.width * 0.44,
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
          if (state.status == BatteryDetailStatus.loading ||
              state.status == BatteryDetailStatus.initial) {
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
              _buildSectionCard(
                  "Basic Information", _buildBasicInfoSection(data)),
              const SizedBox(height: 16),
              _buildSectionCard(
                  "Battery Status", _buildBatteryStatusSection(data)),
              const SizedBox(height: 16),
              _buildSectionCard("Cell", _buildCellVoltageGrid(data)),
              const SizedBox(height: 16),
              _buildSectionCard("Temperature", _buildTempGrid(data)),

              const SizedBox(height: 16),
              _buildSectionCard(
                  "Energy & Power", _buildEnergyPowerSection(data)),
              // const SizedBox(height: 16),
              // _buildSectionCard("Fault Status", _buildFaultSection(data)),
              const SizedBox(height: 16),
              _buildSectionCard(
                  "Main Battery Info", _buildMainBatterySection(data)),
              const SizedBox(height: 16),
              _buildSectionCard(
                  "System Information", _buildSystemInfoSection(data)),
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
                style:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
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
    return LayoutBuilder(builder: (context, constraints) {
      int crossAxisCount = constraints.maxWidth > 600 ? 2 : 1;
      return GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: crossAxisCount,
          childAspectRatio: 4,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
        ),
        itemCount: data.cellVoltages.length,
        itemBuilder: (context, index) {
          String voltage = data.cellVoltages[index].contains('V')
              ? data.cellVoltages[index]
              : '${data.cellVoltages[index]}V';
          String state = index < data.voltageStates.length
              ? data.voltageStates[index]
              : 'N/A';
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Cell ${index + 1}',
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 14)),
              const SizedBox(height: 4),
              Row(
                children: [
                  _buildItemValue(voltage, 'Voltage(V)'),
                  const SizedBox(width: 16),
                  _buildItemValue(state, 'State'),
                ],
              ),
            ],
          );
        },
      );
    });
  }

  Widget _buildTempGrid(DeviceBatteryDetailModel data) {
    if (data.temperatures.isEmpty) return const Text("N/A");
    return LayoutBuilder(builder: (context, constraints) {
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
          String label = 'Temp ${index + 1}(°C)';
          return _buildItemValue(
              data.temperatures[index].contains('°C')
                  ? data.temperatures[index]
                  : '${data.temperatures[index]}°C',
              label);
        },
      );
    });
  }

  Widget _buildBasicInfoSection(DeviceBatteryDetailModel data) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildItemValue(data.sn ?? 'N/A', 'Serial Number'),
        const SizedBox(height: 12),
        _buildItemValue(data.batterySn ?? 'N/A', 'Battery SN'),
        const SizedBox(height: 12),
        _buildItemValue(data.id ?? 'N/A', 'ID'),
        const SizedBox(height: 12),
        _buildItemValue(data.time ?? 'N/A', 'Time'),
        const SizedBox(height: 12),
        _buildItemValue(data.createdAt ?? 'N/A', 'Created At'),
      ],
    );
  }

  Widget _buildBatteryStatusSection(DeviceBatteryDetailModel data) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildItemValue(data.soc ?? 'N/A', 'SOC(%)'),
        const SizedBox(height: 12),
        _buildItemValue(data.soh ?? 'N/A', 'SOH(%)'),
        const SizedBox(height: 12),
        _buildItemValue(data.totalVoltage ?? 'N/A', 'Total Voltage(V)'),
        const SizedBox(height: 12),
        _buildItemValue(data.capacity ?? 'N/A', 'Rated Capacity(Ah)'),
        const SizedBox(height: 12),
        _buildItemValue(data.cycle ?? 'N/A', 'Cycle Count'),
        const SizedBox(height: 12),
        _buildItemValue(data.maxDOD ?? 'N/A', 'Max DOD(%)'),
        const SizedBox(height: 12),
        _buildItemValue(data.protectionStatus ?? 'N/A', 'Protection Status'),
      ],
    );
  }

  Widget _buildEnergyPowerSection(DeviceBatteryDetailModel data) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildItemValue(data.current ?? 'N/A', 'Current(A)'),
        const SizedBox(height: 12),
        _buildItemValue(data.power ?? 'N/A', 'Power(W)'),
        const SizedBox(height: 12),
        _buildItemValue(data.chargeToday ?? 'N/A', 'Charge Today(kWh)'),
        const SizedBox(height: 12),
        _buildItemValue(data.dischargeToday ?? 'N/A', 'Discharge Today(kWh)'),
      ],
    );
  }

  Widget _buildFaultSection(DeviceBatteryDetailModel data) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildItemValue(data.fault1 ?? 'N/A', 'Fault 1'),
        const SizedBox(height: 12),
        _buildItemValue(data.fault2 ?? 'N/A', 'Fault 2'),
        const SizedBox(height: 12),
        _buildItemValue(data.fault3 ?? 'N/A', 'Fault 3'),
        const SizedBox(height: 12),
        _buildItemValue(data.fault4 ?? 'N/A', 'Fault 4'),
        const SizedBox(height: 12),
        _buildItemValue(data.fault5 ?? 'N/A', 'Fault 5'),
        const SizedBox(height: 12),
        _buildItemValue(data.fault6 ?? 'N/A', 'Fault 6'),
      ],
    );
  }

  Widget _buildMainBatterySection(DeviceBatteryDetailModel data) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildItemValue(data.mainATotal ?? 'N/A', 'Main A Total(A)'),
        const SizedBox(height: 12),
        _buildItemValue(data.mainPower ?? 'N/A', 'Main Power(W)'),
        const SizedBox(height: 12),
        _buildItemValue(data.mainSoc ?? 'N/A', 'Main SOC(%)'),
        const SizedBox(height: 12),
        _buildItemValue(data.mainStatus ?? 'N/A', 'Main Status'),
        const SizedBox(height: 12),
        _buildItemValue(data.mainVTotal ?? 'N/A', 'Main V Total(V)'),
      ],
    );
  }

  Widget _buildSystemInfoSection(DeviceBatteryDetailModel data) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildItemValue(
            data.batteryCurrentLimit ?? 'N/A', 'Battery Current Limit(A)'),
        const SizedBox(height: 12),
        _buildItemValue(
            data.chargeTempLimit ?? 'N/A', 'Charge Temperature Limit(°C)'),
        const SizedBox(height: 12),
        _buildItemValue(data.dischargeTempLimit ?? 'N/A',
            'Discharge Temperature Limit(°C)'),
      ],
    );
  }

  Widget _buildItemValue(String value, String label) {
    return Row(
      children: [
        Text('$label: ',
            style: AppStyles.body2(
              color: AppColors.textBlack,
            )),
        Text(
          value,
          style: AppStyles.body2(color: AppColors.textBlack),
        ),
      ],
    );
  }
}
