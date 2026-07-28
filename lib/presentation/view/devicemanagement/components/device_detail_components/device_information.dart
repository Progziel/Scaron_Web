import 'package:elios_app/core/styles/app_styles.dart';
import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/data/models/remote_settings/remote_settings_model.dart';
import 'package:elios_app/data/repositories/remote_settings_repository/remote_settings_repository.dart';
import 'package:elios_app/presentation/logic/device_detail/device_detail_cubit.dart';
import 'package:elios_app/presentation/logic/device_detail/device_detail_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../device_graph/battery_module_side_sheet.dart';

class DeviceInformation extends StatefulWidget {
  final String goodsId;
  final String? email;
  final String? status;

  const DeviceInformation({
    super.key,
    required this.goodsId,
    this.email,
    this.status,
  });

  @override
  State<DeviceInformation> createState() => _DeviceInformationState();
}

class _DeviceInformationState extends State<DeviceInformation> {
  // final RemoteSettingsRepository _remoteSettingsRepo =
  //     RemoteSettingsRepository();
  // RemoteSettingsModel? _registerData;
  // bool _isLoadingRegisters = false;

  // final List<String> _targetRegisters = ['0003', '000F', '0011', '001B'];

  // @override
  // void initState() {
  //   super.initState();
  //   _fetchRegisters();
  // }

  // Future<void> _fetchRegisters() async {
  //   if (widget.email == null || widget.email!.isEmpty) return;

  //   setState(() {
  //     _isLoadingRegisters = true;
  //   });

  //   try {
  //     final registersParam = _targetRegisters.join(',');
  //     final response = await _remoteSettingsRepo.getRemoteSettingsValues(
  //       serialNumber: widget.goodsId,
  //       memberId: widget.email!,
  //       registers: registersParam,
  //     );

  //     response.fold(
  //       (error) {
  //         if (mounted) {
  //           setState(() {
  //             _isLoadingRegisters = false;
  //           });
  //         }
  //       },
  //       (data) {
  //         if (mounted) {
  //           setState(() {
  //             _registerData = data;
  //             _isLoadingRegisters = false;
  //           });
  //         }
  //       },
  //     );
  //   } catch (e) {
  //     if (mounted) {
  //       setState(() {
  //         _isLoadingRegisters = false;
  //       });
  //     }
  //   }
  // }

  // String _normalizeRegister(String register) {
  //   String normalized = register.toUpperCase().trim();
  //   if (normalized.startsWith('0X')) {
  //     normalized = normalized.substring(2);
  //   }
  //   while (normalized.length < 4) {
  //     normalized = '0$normalized';
  //   }
  //   return normalized;
  // }

  // Map<String, Map<String, dynamic>>? _getRegisterValues() {
  //   if (_registerData == null) return null;

  //   final Map<String, Map<String, dynamic>> registerMap = {};
  //   final normalizedTargetRegisters =
  //       _targetRegisters.map((r) => _normalizeRegister(r)).toList();

  //   _registerData!.sections.forEach((sectionName, fields) {
  //     for (var field in fields) {
  //       final normalizedRegister = _normalizeRegister(field.register);
  //       if (normalizedTargetRegisters.contains(normalizedRegister)) {
  //         final targetKey = _targetRegisters.firstWhere(
  //           (r) => _normalizeRegister(r) == normalizedRegister,
  //           orElse: () => normalizedRegister,
  //         );
  //         registerMap[targetKey] = {
  //           'value': field.value != null ? field.value : (field.raw ?? '--'),
  //           'unit': field.unit,
  //           'field': field.field,
  //         };
  //       }
  //     }
  //   });

  //   return registerMap.isEmpty ? null : registerMap;
  // }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DeviceDetailCubit, DeviceDetailState>(
      builder: (context, state) {
        final device = state.deviceDetail;
        // final registerValues = _getRegisterValues();

        return Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.withOpacity(0.3)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 4,
                        height: 24,
                        color: AppColors.primary,
                      ),
                      const SizedBox(width: 8),
                      Text('Device Information', style: AppStyles.subHeading()),
                      const SizedBox(width: 10),
                      InkWell(
                        onTap: () {
                          BatteryModuleSideSheet.show(context, widget.goodsId);
                        },
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'More',
                              style: TextStyle(
                                color: AppColors.primary,
                                fontWeight: FontWeight.w500,
                                fontSize: 18,
                              ),
                            ),
                            const SizedBox(width: 4),
                            Icon(
                              Icons.arrow_forward_ios,
                              size: 18,
                              color: AppColors.primary,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  _buildStatusBadge(widget.status ?? device?.status ?? '--'),
                ],
              ),
              const SizedBox(height: 24),
              if (state.isLoading)
                const SizedBox(
                  height: 200,
                  child: Center(child: CircularProgressIndicator()),
                )
              else if (device == null)
                const SizedBox(
                  height: 100,
                  child: Center(child: Text('No device data available')),
                )
              else
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: _buildSection(
                            'Device Details',
                            [
                              _buildInfoRow(
                                  'Device Name',
                                  (device.deviceName?.isNotEmpty == true)
                                      ? device.deviceName!
                                      : '--'),
                              _buildInfoRow('Serial Number', device.sn ?? '--'),
                              _buildInfoRow(
                                  'Device Type', device.deviceType ?? '--'),
                              _buildInfoRow('Status',
                                  widget.status ?? device.status ?? '--'),
                            ],
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _buildSection(
                            'Plant Information',
                            [
                              _buildInfoRow(
                                  'Plant Name', device.plantName ?? '--'),
                              _buildInfoRow(
                                  'Plant Type', device.plantType ?? '--'),
                              _buildInfoRow(
                                  'Plant Region', device.plantRegion ?? '--'),
                              _buildInfoRow('Location',
                                  '${device.plantLat ?? '--'}, ${device.plantLong ?? '--'}'),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Builder(builder: (context) {
                      final isBattery =
                          (device.deviceType ?? '').toUpperCase() == 'BATTERY';
                      if (isBattery) {
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Expanded(
                            //   child: _buildSection(
                            //     'Battery Information',
                            //     [
                            //       _buildInfoRow(
                            //           'SOC', '${device.soc ?? '--'}%'),
                            //       _buildInfoRow(
                            //           'SOH', '${device.soh ?? '--'}%'),
                            //       _buildInfoRow(
                            //           'Cycles', '${device.cycles ?? '--'}'),
                            //       _buildInfoRow(
                            //           'Version',
                            //           device.version?.isNotEmpty == true
                            //               ? device.version!
                            //               : '--'),
                            //       _buildInfoRow('Alarm Level',
                            //           '${device.highestAlarmLevel ?? '--'}'),
                            //       _buildInfoRow(
                            //           'mStatus', device.mStatus ?? '--'),
                            //       _buildInfoRow('Fault Status',
                            //           device.faultStatus ?? '--'),
                            //       _buildInfoRow(
                            //           'Cell Voltages',
                            //           (device.cellVoltages != null &&
                            //                   device.cellVoltages!.isNotEmpty)
                            //               ? device.cellVoltages!.join(', ')
                            //               : '--'),
                            //       _buildInfoRow(
                            //           'Temperatures',
                            //           (device.temperatures != null &&
                            //                   device.temperatures!.isNotEmpty)
                            //               ? device.temperatures!.join(', ')
                            //               : '--'),
                            //     ],
                            //     trailing: InkWell(
                            //       onTap: () {
                            //         BatteryModuleSideSheet.show(
                            //             context, widget.goodsId);
                            //       },
                            //       child: Row(
                            //         mainAxisSize: MainAxisSize.min,
                            //         children: [
                            //           Text(
                            //             'More',
                            //             style: TextStyle(
                            //               color: AppColors.primary,
                            //               fontWeight: FontWeight.w500,
                            //             ),
                            //           ),
                            //           const SizedBox(width: 4),
                            //           Icon(
                            //             Icons.arrow_forward_ios,
                            //             size: 14,
                            //             color: AppColors.primary,
                            //           ),
                            //         ],
                            //       ),
                            //     ),
                            //   ),
                            // ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: _buildSection(
                                'Customer Information',
                                [
                                  _buildInfoRow('Customer Name',
                                      device.customerName ?? '--'),
                                  _buildInfoRow(
                                      'Email', device.customerEmail ?? '--'),
                                  _buildInfoRow(
                                      'Phone', device.customerPhone ?? '--'),
                                ],
                              ),
                            ),
                          ],
                        );
                      }

                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Expanded(
                          //   child: registerValues != null &&
                          //           registerValues.isNotEmpty
                          //       ? _buildSection(
                          //           'Register Values',
                          //           _targetRegisters.map((register) {
                          //             final registerData =
                          //                 registerValues[register] ??
                          //                     registerValues[
                          //                         register.toUpperCase()];
                          //             if (registerData == null) {
                          //               return _buildInfoRow(register, '--');
                          //             }
                          //             final value =
                          //                 registerData['value'] ?? '--';
                          //             final unit =
                          //                 registerData['unit'] as String? ?? '';
                          //             final fieldName =
                          //                 registerData['field'] as String? ??
                          //                     register;
                          //             final displayValue = unit.isNotEmpty
                          //                 ? '$value $unit'
                          //                 : value.toString();
                          //             return _buildInfoRow(
                          //                 fieldName, displayValue);
                          //           }).toList(),
                          //         )
                          //       : _isLoadingRegisters
                          //           ? _buildSection(
                          //               'Register Values',
                          //               [
                          //                 const Padding(
                          //                   padding: EdgeInsets.symmetric(
                          //                       vertical: 20),
                          //                   child: Center(
                          //                     child: SizedBox(
                          //                       width: 20,
                          //                       height: 20,
                          //                       child:
                          //                           CircularProgressIndicator(
                          //                               strokeWidth: 2),
                          //                     ),
                          //                   ),
                          //                 ),
                          //               ],
                          //             )
                          //           : _buildSection(
                          //               'Register Values',
                          //               [
                          //                 _buildInfoRow('No Data', '--'),
                          //               ],
                          //             ),
                          // ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _buildSection(
                              'Customer Information',
                              [
                                _buildInfoRow('Customer Name',
                                    device.customerName ?? '--'),
                                _buildInfoRow(
                                    'Email', device.customerEmail ?? '--'),
                                _buildInfoRow(
                                    'Phone', device.customerPhone ?? '--'),
                              ],
                            ),
                          ),
                        ],
                      );
                    }),
                    if (device.detail != null && device.detail!.isNotEmpty) ...[
                      const SizedBox(height: 16),
                      _buildDynamicSection('Detail', device.detail!),
                    ],
                    if (device.hybridInfo != null &&
                        device.hybridInfo!.isNotEmpty) ...[
                      const SizedBox(height: 16),
                      _buildDynamicSection('Hybrid Info', device.hybridInfo!),
                    ],
                    if (device.hybridDetailInfo != null &&
                        device.hybridDetailInfo!.isNotEmpty) ...[
                      const SizedBox(height: 16),
                      _buildDynamicSection(
                          'Hybrid Detail Info', device.hybridDetailInfo!),
                    ],
                  ],
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDynamicSection(String title, Map<String, dynamic> data) {
    if (data.isEmpty) return const SizedBox.shrink();
    return _buildSection(
      title,
      _buildDynamicFields(data),
    );
  }

  List<Widget> _buildDynamicFields(Map<String, dynamic> data, {int depth = 0}) {
    List<Widget> children = [];
    data.forEach((key, value) {
      if (value is Map) {
        children.add(
          Padding(
            padding: EdgeInsets.only(left: depth * 16.0, top: 8.0, bottom: 4.0),
            child: Text(
              key,
              style: AppStyles.body1().copyWith(fontWeight: FontWeight.bold),
            ),
          ),
        );
        children.addAll(_buildDynamicFields(Map<String, dynamic>.from(value),
            depth: depth + 1));
      } else {
        String displayValue;
        if (value is List) {
          displayValue = value.join(', ');
        } else {
          displayValue =
              (value?.toString().isNotEmpty == true) ? value!.toString() : '--';
        }

        children.add(
          Padding(
            padding: EdgeInsets.only(left: depth * 16.0, top: 5.0, bottom: 5.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 3,
                  child: Text(key,
                      style: AppStyles.body1().copyWith(
                        fontWeight:
                            depth == 0 ? FontWeight.w500 : FontWeight.normal,
                      )),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 4,
                  child: Text(
                    displayValue,
                    textAlign: TextAlign.right,
                    style: AppStyles.body1(color: AppColors.textBlack),
                  ),
                ),
              ],
            ),
          ),
        );
      }
    });
    return children;
  }

  Widget _buildSection(String title, List<Widget> children,
      {Widget? trailing}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: AppStyles.subHeading2()),
              if (trailing != null) trailing,
            ],
          ),
          const SizedBox(height: 10),
          ...children,
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: AppStyles.body1()),
          const SizedBox(width: 12),
          Expanded(
            child: Text(value,
                textAlign: TextAlign.right,
                style: AppStyles.body1(color: AppColors.textBlack)),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusBadge(String status) {
    Color bgColor;
    Color textColor;
    IconData icon;

    switch (status.toUpperCase()) {
      case 'ONLINE':
        bgColor = Colors.green.withOpacity(0.1);
        textColor = Colors.green;
        icon = Icons.check_circle;
        break;
      case 'OFFLINE':
        bgColor = Colors.red.withOpacity(0.1);
        textColor = Colors.red;
        icon = Icons.cancel;
        break;
      case 'MAINTENANCE':
        bgColor = Colors.orange.withOpacity(0.1);
        textColor = Colors.orange;
        icon = Icons.build_circle;
        break;
      default:
        bgColor = Colors.grey.withOpacity(0.1);
        textColor = Colors.grey;
        icon = Icons.help_outline;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: textColor.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Icon(icon, size: 14, color: textColor),
          const SizedBox(width: 4),
          Text(status, style: AppStyles.body2(color: textColor)),
        ],
      ),
    );
  }
}
