import 'package:elios_app/core/styles/app_images.dart';
import 'package:elios_app/core/styles/app_styles.dart';
import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/utils/conversion_utils.dart';
import 'package:elios_app/core/widgets/app_indicator.dart';
import 'package:elios_app/core/widgets/elios_common_card.dart';
import 'package:elios_app/core/widgets/elios_responsiveness.dart';
import 'package:elios_app/core/widgets/no_data_widget.dart';
import 'package:elios_app/presentation/logic/device_detail/device_generator/device_generator_cubit.dart';
import 'package:elios_app/presentation/logic/device_detail/device_generator/device_generator_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/widgets/elios_dropdown.dart';

class GeneratorInfoTab extends StatelessWidget {
  final String goodsId;
  final String email;
  const GeneratorInfoTab({super.key, required this.goodsId, required this.email});

  // Define dropdown options
  static final List<GenForceOption> _genForceOptions = [
    GenForceOption(0, 'Auto'),
    GenForceOption(1, 'On'),
    GenForceOption(2, 'Off'),
  ];

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => DeviceGeneratorCubit(goodsId: goodsId, email: email),
      child: EliosResponsiveness(
        mobile: _buildBody(context),
        desktop: _buildBody(context, isDesktop: true),
      ),
    );
  }

  Widget _buildBody(BuildContext context, {bool isDesktop = false}) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(isDesktop ? 24 : 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildBasicInformation(context),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildBasicInformation(BuildContext context) {
    return BlocBuilder<DeviceGeneratorCubit, DeviceGeneratorState>(
      builder: (context, state) {
        // Loading State
        if (state.isLoading) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(32),
              child: Column(
                children: [
                  AppIndicator(),
                  SizedBox(height: 16),
                  Text('Loading generator data...', style: TextStyle(fontSize: 16)),
                ],
              ),
            ),
          );
        }

        // No Data State
        if (state.generatorDetail == null) {
          return  Center(
            child: NoDataWidget(onTap: (){context.read<DeviceGeneratorCubit>().getDeviceDetailByGoodsId();},)
          );
        }

        // Success State - Safe Access
        final detail = state.generatorDetail!;
        final genForce = detail.genForce;

        // Safely get selected dropdown item
        final selectedOption = _genForceOptions.firstWhere(
          (opt) => opt.value == genForce?.value,
          orElse: () => _genForceOptions[0],
        );

        return EliosCommonCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    StringKeys.basicInformation,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        StringKeys.generatorControl,
                        style: AppStyles.body2(),
                      ),
                      const SizedBox(height: 8),
                      SizedBox(
                        width: 300,
                        child: EliosDropdown<GenForceOption>(
                          items: _genForceOptions,
                          selectedItem: selectedOption,
                          getLabel: (item) => item.label,
                          onItemSelected: (value) {
                            if (value != null) {
                              context.read<DeviceGeneratorCubit>().updateGenForceMode(value.value,context);
                            }
                          },
                          hintText: StringKeys.generatorControl,
                          labelText: '',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 16),
                  
              // Responsive Layout
              LayoutBuilder(
                builder: (context, constraints) {
                  if (constraints.maxWidth < 600) {
                    return _buildMobileLayout(detail);
                  } else {
                    return _buildDesktopLayout(detail);
                  }
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildMobileLayout(dynamic detail) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: Container(
            width: 150,
            height: 150,
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.white),
            ),
            child: Image.asset(AppImages.geninfo, fit: BoxFit.contain),
          ),
        ),
        const SizedBox(height: 16),
        _buildDetailsCard(detail),
        const SizedBox(height: 16),
        _buildStatusCards(detail),
      ],
    );
  }

  Widget _buildDesktopLayout(dynamic detail) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 250,
              height: 200,
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.white),
              ),
              child: Image.asset(AppImages.geninfo, fit: BoxFit.contain),
            ),
          ],
        ),
        const SizedBox(width: 32),
        Expanded(child: _buildDetailsCard(detail)),
        const SizedBox(width: 24),
        _buildStatusCards(detail),
      ],
    );
  }

  Widget _buildDetailsCard(dynamic detail) {
    final basic = detail.basicInfo;
    final soc = detail.socSetting;
    final genForce = detail.genForce;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildInfoRow('Power Output:', ConversionUtils.formatPower(basic?.powerOutput ?? 0)),
          _buildInfoRow('Start When SOC Below', '${soc?.startWhenSOCBelow ?? 0}%'),
          _buildInfoRow('Voltage Output:', '${basic?.voltageOutput ?? 0} V'),
          _buildInfoRow('Capacity:', ConversionUtils.formatPower(basic?.capacity ?? 0)),
          _buildInfoRow('Frequency:', '${basic?.frequency ?? 0} Hz'),
          _buildInfoRow('Generator Status:', genForce?.description ?? 'Unknown'),
        ],
      ),
    );
  }

  Widget _buildStatusCards(dynamic detail) {
    final runtime = detail.runtime;
    final basic = detail.basicInfo;

    return Column(
      children: [
        _buildStatusCard(
          'Today Runtime',
          runtime?.todayRuntime ?? 'N/A',
          AppImages.runtimegenerator,
          Colors.orange,
        ),
        const SizedBox(height: 12),
        _buildStatusCard(
          'Fuel Type',
          basic?.fuelType ?? 'N/A',
          AppImages.fulltimepng,
          Colors.red,
        ),
      ],
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(flex: 2, child: Text(label, style: AppStyles.body())),
              Expanded(
                child: Text(
                  value,
                  style: AppStyles.body(color: AppColors.primary),
                  textAlign: TextAlign.end,
                ),
              ),
            ],
          ),
          Divider(thickness: 0.6, color: AppColors.lightGrey),
        ],
      ),
    );
  }

  Widget _buildStatusCard(String title, String value, String imageAsset, Color color) {
    return Container(
      width: 300,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: color),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          Image.asset(imageAsset, width: 32, height: 32, color: color),
        ],
      ),
    );
  }
}
  // Widget _buildGeneratorChart(BuildContext context) {
  //   return Card(
  //     color: AppColors.white,
  //     child: Padding(
  //       padding: const EdgeInsets.all(16),
  //       child: Column(
  //         crossAxisAlignment: CrossAxisAlignment.start,
  //         children: [
  //           Row(
  //             children: [
  //               Text(
  //                 'Generator Chart',
  //                 style: Theme.of(context).textTheme.titleLarge?.copyWith(
  //                       fontWeight: FontWeight.bold,
  //                     ),
  //               ),
  //               const Spacer(),
  //               Text(
  //                 '19 June 2025',
  //                 style: TextStyle(
  //                   color: Colors.grey.shade600,
  //                   fontSize: 14,
  //                 ),
  //               ),
  //               const SizedBox(width: 8),
  //               Icon(Icons.calendar_today,
  //                   size: 16, color: Colors.grey.shade600),
  //             ],
  //           ),
  //           const SizedBox(height: 24),
  //           Row(
  //             children: [
  //               Text(
  //                 'Output Analysis',
  //                 style: Theme.of(context).textTheme.titleMedium?.copyWith(
  //                       fontWeight: FontWeight.w600,
  //                     ),
  //               ),
  //               const Spacer(),
  //               DropdownButton<String>(
  //                 value: 'GEN (S)',
  //                 items: const [
  //                   DropdownMenuItem(value: 'GEN (S)', child: Text('GEN (S)')),
  //                   DropdownMenuItem(value: 'GEN (M)', child: Text('GEN (M)')),
  //                   DropdownMenuItem(value: 'GEN (L)', child: Text('GEN (L)')),
  //                 ],
  //                 onChanged: (value) {
  //                   // Handle dropdown change
  //                 },
  //               ),
  //             ],
  //           ),
  //           const SizedBox(height: 16),
  //           SizedBox(
  //             height: 300,
  //             child: LineChart(
  //               LineChartData(
  //                 gridData: FlGridData(show: true),
  //                 titlesData: FlTitlesData(
  //                   leftTitles: AxisTitles(
  //                     sideTitles: SideTitles(
  //                       showTitles: true,
  //                       reservedSize: 40,
  //                       getTitlesWidget: (value, meta) {
  //                         return Text(
  //                           value.toInt().toString(),
  //                           style: const TextStyle(fontSize: 12),
  //                         );
  //                       },
  //                     ),
  //                   ),
  //                   bottomTitles: AxisTitles(
  //                     sideTitles: SideTitles(
  //                       showTitles: true,
  //                       getTitlesWidget: (value, meta) {
  //                         const hours = [
  //                           '00:00',
  //                           '01:00',
  //                           '02:00',
  //                           '03:00',
  //                           '04:00',
  //                           '05:00',
  //                           '06:00',
  //                           '07:00',
  //                           '08:00',
  //                           '09:00'
  //                         ];
  //                         if (value.toInt() < hours.length) {
  //                           return Text(
  //                             hours[value.toInt()],
  //                             style: const TextStyle(fontSize: 10),
  //                           );
  //                         }
  //                         return const Text('');
  //                       },
  //                     ),
  //                   ),
  //                   rightTitles: const AxisTitles(
  //                       sideTitles: SideTitles(showTitles: false)),
  //                   topTitles: const AxisTitles(
  //                       sideTitles: SideTitles(showTitles: false)),
  //                 ),
  //                 borderData: FlBorderData(show: false),
  //                 lineBarsData: [
  //                   LineChartBarData(
  //                     spots: _generateChartData(),
  //                     isCurved: true,
  //                     color: Colors.red,
  //                     barWidth: 2,
  //                     belowBarData: BarAreaData(
  //                       show: true,
  //                       color: Colors.red.withOpacity(0.1),
  //                     ),
  //                   ),
  //                   LineChartBarData(
  //                     spots: _generateChartData2(),
  //                     isCurved: true,
  //                     color: Colors.orange,
  //                     barWidth: 2,
  //                     belowBarData: BarAreaData(
  //                       show: true,
  //                       color: Colors.orange.withOpacity(0.1),
  //                     ),
  //                   ),
  //                   LineChartBarData(
  //                     spots: _generateChartData3(),
  //                     isCurved: true,
  //                     color: Colors.green,
  //                     barWidth: 2,
  //                   ),
  //                   LineChartBarData(
  //                     spots: _generateChartData4(),
  //                     isCurved: true,
  //                     color: Colors.blue,
  //                     barWidth: 2,
  //                   ),
  //                 ],
  //               ),
  //             ),
  //           ),
  //           const SizedBox(height: 16),
  //           Row(
  //             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
  //             children: [
  //               _buildLegendItem('AC Voltage', Colors.green),
  //               _buildLegendItem('AC Current', Colors.orange),
  //               _buildLegendItem('Today GEN Yield', Colors.blue),
  //               _buildLegendItem('Total GEN Yield', Colors.red),
  //             ],
  //           ),
  //         ],
  //       ),
  //     ),
  //   );
  // }

  // Widget _buildLegendItem(String label, Color color) {
  //   return Row(
  //     mainAxisSize: MainAxisSize.min,
  //     children: [
  //       Container(
  //         width: 12,
  //         height: 12,
  //         decoration: BoxDecoration(
  //           color: color,
  //           shape: BoxShape.circle,
  //         ),
  //       ),
  //       const SizedBox(width: 4),
  //       Text(
  //         label,
  //         style: const TextStyle(fontSize: 12),
  //       ),
  //     ],
  //   );
  // }

  // List<FlSpot> _generateChartData() {
  //   return List.generate(10, (index) {
  //     return FlSpot(index.toDouble(), 3000 + (index * 100) + (index % 3 * 200));
  //   });
  // }

  // List<FlSpot> _generateChartData2() {
  //   return List.generate(10, (index) {
  //     return FlSpot(index.toDouble(), 2500 + (index * 80) + (index % 2 * 150));
  //   });
  // }

  // List<FlSpot> _generateChartData3() {
  //   return List.generate(10, (index) {
  //     return FlSpot(index.toDouble(), 2000 + (index * 60) + (index % 4 * 100));
  //   });
  // }

  // List<FlSpot> _generateChartData4() {
  //   return List.generate(10, (index) {
  //     return FlSpot(index.toDouble(), 1500 + (index * 90) + (index % 5 * 120));
  //   });
  // }

