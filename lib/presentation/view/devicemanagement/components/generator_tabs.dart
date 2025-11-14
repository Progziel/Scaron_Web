import 'package:elios_app/core/styles/app_images.dart';
import 'package:elios_app/core/styles/app_styles.dart';
import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/utils/conversion_utils.dart';
import 'package:elios_app/core/widgets/elios_responsiveness.dart';
import 'package:elios_app/presentation/logic/device_detail/device_generator/device_generator_cubit.dart';
import 'package:elios_app/presentation/logic/device_detail/device_generator/device_generator_state.dart';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class GeneratorInfoTab extends StatelessWidget {
  final String goodsId;
  final String email;
  const GeneratorInfoTab({super.key, required this.goodsId, required this.email});

  @override
  Widget build(BuildContext context) {
    return  BlocProvider(
      create: (context)=> DeviceGeneratorCubit( goodsId: goodsId, email: email, ),
      child: EliosResponsiveness(
            mobile: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildBasicInformation(context),
                  const SizedBox(height: 16),
                  // _buildGeneratorChart(context),
                ],
              ),
            ),
            desktop: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildBasicInformation(context),
                  const SizedBox(height: 24),
                  // Expanded(
                  //   child: _buildGeneratorChart(context),
                  // ),
                ],
              ),
            ),
          ),
    );
    
    
  }

  Widget  _buildBasicInformation(BuildContext context) {
    return BlocBuilder<DeviceGeneratorCubit , DeviceGeneratorState>(
      
      builder: (context,state) {
        final cubit = context.read<DeviceGeneratorCubit>().state.generatorDetail;
        return Card(
          color: Colors.white,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                 Text(
                      StringKeys.basicInformation,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                // Row(
                //   children: [
                //     Text(
                //       StringKeys.basicInformation,
                //       style: Theme.of(context).textTheme.titleLarge?.copyWith(
                //             fontWeight: FontWeight.bold,
                //           ),
                //     ),
                //     const Spacer(),
                //     IconButton(
                //       icon: const Icon(Icons.settings, color: Colors.orange),
                //       onPressed: () {
                //         // Handle settings
                //       },
                //     ),
                //   ],
                // ),
                const SizedBox(height: 16),
                LayoutBuilder(
                  builder: (context, constraints) {
                    // For mobile, stack image and details vertically
                    if (constraints.maxWidth < 600) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Generator Image with size label
                          Center(
                            child: Column(
                              children: [
                                Container(
                                  width: 150, // Smaller for mobile
                                  height: 150, // Fixed typo from 00
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(color: Colors.white,),
                                  ),
                                  child: Image.asset(
                                    AppImages.geninfo,
                                    fit: BoxFit.contain,
                                  ),
                                ),
                                const SizedBox(height: 4),
                              
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),
                          // Generator Details
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey.shade300),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildInfoRow('Power Output:', ConversionUtils.formatPower(cubit?.basicInfo?.powerOutput ?? 0 )),
                                _buildInfoRow('Start When SOC Below', cubit?.socSetting?.startWhenSOCBelow.toString() ?? ''),
                                _buildInfoRow('Voltage Output:', '${cubit?.basicInfo?.voltageOutput} V'),
                                _buildInfoRow('Capacity:', ConversionUtils.formatPower(cubit?.basicInfo?.capacity ?? 0 )),
                                _buildInfoRow('Frequency:', '${cubit?.basicInfo?.frequency} Hz'),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),
                          // Status Cards
                          Column(
                            children: [
                              _buildStatusCard(
                                'Today Runtime',
                                cubit?.runtime?.todayRuntime ?? '',
                                AppImages.runtimegenerator,
                                Colors.orange,
                              ),
                              const SizedBox(height: 12),
                              _buildStatusCard(
                                'Fuel Type',
                                cubit?.basicInfo?.fuelType ?? '',
                                AppImages.fulltimepng,
                                Colors.red,
                              ),
                            ],
                          ),
                        ],
                      );
                    } else {
                      // For desktop, use horizontal layout
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Generator Image with size label
                          Column(
                            children: [
                              Container(
                                width: 250,
                                height: 200, // Larger for desktop
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: Colors.white,),
                                ),
                                child: Image.asset(
                                  AppImages.geninfo,
                                  fit: BoxFit.contain,
                                ),
                              ),
                              const SizedBox(height: 4),
                              // Container(
                              //   padding: const EdgeInsets.symmetric(
                              //       horizontal: 8, vertical: 2),
                              //   decoration: BoxDecoration(
                              //     color: Colors.blue,
                              //     borderRadius: BorderRadius.circular(4),
                              //   ),
                              //   child: const Text(
                              //     '154 x 143',
                              //     style: TextStyle(
                              //       color: Colors.white,
                              //       fontSize: 10,
                              //       fontWeight: FontWeight.w500,
                              //     ),
                              //   ),
                              // ),
                            ],
                          ),
                          const SizedBox(width: 32),
                          // Generator Details
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey.shade300),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                _buildInfoRow('Power Output:', ConversionUtils.formatPower(cubit?.basicInfo?.powerOutput ?? 0 )),
                                _buildInfoRow('Start When SOC Below', cubit?.socSetting?.startWhenSOCBelow.toString() ?? ''),
                                _buildInfoRow('Voltage Output:', '${cubit?.basicInfo?.voltageOutput} V'),
                                _buildInfoRow('Capacity:', ConversionUtils.formatPower(cubit?.basicInfo?.capacity ?? 0 )),
                                _buildInfoRow('Frequency:', '${cubit?.basicInfo?.frequency} Hz'),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 24),
                          // Status Cards
                          Column(
                            children: [
                            _buildStatusCard(
                                'Today Runtime',
                                cubit?.runtime?.todayRuntime ?? '',
                                AppImages.runtimegenerator,
                                Colors.orange,
                              ),
                              const SizedBox(height: 12),
                              _buildStatusCard(
                                'Fuel Type',
                                cubit?.basicInfo?.fuelType ?? '',
                                AppImages.fulltimepng,
                                Colors.red,
                              ),
                            ],
                          ),
                        ],
                      );
                    }
                  },
                ),
              ],
            ),
          ),
        );
      }
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                flex: 2,
                child: Text(
                  label,
                  style: AppStyles.body()
                ),
              ),
              Expanded(
                child: Text(
                  value,
                  style: AppStyles.body(color: AppColors.primary)
                  // const TextStyle(
                  //   fontWeight: FontWeight.w600,
                  //   fontSize: 14,
                  //   color: Colors.orange,
                  // ),
                ),
              ),
            ],
          ),
          Divider(
            thickness: 0.6,
            color: AppColors.lightGrey,
          ),
        ],
      ),
    );
  }

  Widget _buildStatusCard(
    String title,
    String value,
    String imageAsset,
    Color color,
  ) {
    return Container(
      width: 300,

      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        // color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(

        children: [
          Row(
          
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            // mainAxisSize: MainAxisSize.min,
            children: [
             
            
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: color,
            ),
          ),
                ],
              ),
                const SizedBox(width: 8),
               Image.asset(
                imageAsset,
                // width: 20,
                // height: 20,
                color: color,
              ),
            ],
          ),
          
        ],
      ),
    );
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

  Widget _buildLegendItem(String label, Color color) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 4),
        Text(
          label,
          style: const TextStyle(fontSize: 12),
        ),
      ],
    );
  }

  List<FlSpot> _generateChartData() {
    return List.generate(10, (index) {
      return FlSpot(index.toDouble(), 3000 + (index * 100) + (index % 3 * 200));
    });
  }

  List<FlSpot> _generateChartData2() {
    return List.generate(10, (index) {
      return FlSpot(index.toDouble(), 2500 + (index * 80) + (index % 2 * 150));
    });
  }

  List<FlSpot> _generateChartData3() {
    return List.generate(10, (index) {
      return FlSpot(index.toDouble(), 2000 + (index * 60) + (index % 4 * 100));
    });
  }

  List<FlSpot> _generateChartData4() {
    return List.generate(10, (index) {
      return FlSpot(index.toDouble(), 1500 + (index * 90) + (index % 5 * 120));
    });
  }
}
