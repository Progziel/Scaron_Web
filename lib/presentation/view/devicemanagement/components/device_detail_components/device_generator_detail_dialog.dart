import 'package:elios_app/core/styles/app_styles.dart';
import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/utils/conversion_utils.dart';
import 'package:elios_app/core/utils/spaces_util.dart';
import 'package:elios_app/core/widgets/app_indicator.dart';
import 'package:elios_app/core/widgets/no_data_widget.dart';
import 'package:elios_app/presentation/logic/device_detail/device_generator/device_generator_cubit.dart';
import 'package:elios_app/presentation/logic/device_detail/device_generator/device_generator_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/translation/string_keys.dart';

class GeneratorQuickDetailDialog extends StatelessWidget {
  final String goodsId;
  final String email;
  final VoidCallback onViewFull;

  const GeneratorQuickDetailDialog({
    super.key,
    required this.goodsId,
    required this.email,
    required this.onViewFull,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: BlocProvider(
          create: (_) => DeviceGeneratorCubit(goodsId: goodsId, email: email),
          child: _DialogBody(onViewFull: onViewFull),
        ),
      ),
    );
  }
}

class _DialogBody extends StatelessWidget {
  final VoidCallback onViewFull;
  const _DialogBody({required this.onViewFull});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 400,
      height: 500,
      color: AppColors.white,
      padding: EdgeInsets.all(10),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(StringKeys.generatorDetails,
                    style: AppStyles.subHeading(color: AppColors.textPrimary)),
                IconButton(
                  icon: const Icon(
                    Icons.close,
                  ),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
            ),
          ),
          Divider(
            color: AppColors.lightGrey,
          ),
          Flexible(
            child: BlocBuilder<DeviceGeneratorCubit, DeviceGeneratorState>(
              builder: (context, state) {
                // ----- Loading -----
                if (state.isLoading) {
                  return const Center(child: AppIndicator());
                }

                // ----- No Data -----
                if (state.generatorDetail == null) {
                  return NoDataWidget(
                    showRefresh: false,
                  );
                }

                final detail = state.generatorDetail!;
                final basic = detail.basicInfo;
                final genForce = detail.genForce;

                // Status color / text
                final statusText = genForce?.description ?? 'Unknown';
                final statusColor = switch (genForce?.value) {
                  0 => Colors.grey, // Auto
                  1 => Colors.green, // On
                  2 => Colors.red, // Off
                  _ => Colors.grey,
                };

                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SpaceH20(),
                      Row(
                        children: [
                          Text(StringKeys.generatorStatus,
                              style: AppStyles.body()),
                          const Spacer(),
                          Icon(Icons.circle, color: statusColor, size: 20),
                          const SizedBox(width: 6),
                          Text(statusText, style: AppStyles.body()),
                        ],
                      ),
                      SpaceH10(),
                      // Data rows
                      _row(StringKeys.powerOutput,
                          ConversionUtils.formatPower(basic?.powerOutput ?? 0)),
                      _row(StringKeys.voltageOutput,
                          '${basic?.voltageOutput ?? 0} V'),

                      _row(StringKeys.capacity,
                          ConversionUtils.formatPower(basic?.capacity ?? 0)),
                      _row(StringKeys.frequency, '${basic?.frequency ?? 0} Hz'),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            StringKeys.generatorInfo,
                            style: AppStyles.body2(),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.of(context).pop(); // close dialog
                              onViewFull();
                            },
                            child: Text(
                              StringKeys.viewAll,
                              style: AppStyles.body2(color: AppColors.primary),
                            ),
                            style: TextButton.styleFrom(
                              backgroundColor:
                                  AppColors.primary.withOpacity(0.1),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8)),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 8),
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _row(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(flex: 2, child: Text(label, style: AppStyles.body1())),
          Expanded(
            child: Text(
              value,
              style: AppStyles.body1(color: AppColors.textPrimary),
              textAlign: TextAlign.end,
            ),
          ),
        ],
      ),
    );
  }
}
