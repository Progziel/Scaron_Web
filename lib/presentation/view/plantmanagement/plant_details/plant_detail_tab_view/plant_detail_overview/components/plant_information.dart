import 'package:elios_app/core/styles/app_images.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/widgets/elios_container_layout.dart';
import 'package:elios_app/core/widgets/elios_png_asset.dart';
import 'package:elios_app/core/widgets/media_widgets/show_image_widget.dart';
import 'package:elios_app/presentation/logic/plant_management/plant_detail/plant_detail_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../../../core/styles/theme/app_color.dart';
import '../../../../../../logic/plant_management/plant_detail/plant_detail_state.dart';

class PlantInformation extends StatelessWidget {
  const PlantInformation({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PlantDetailCubit,PlantDetailState >(
      builder: (context,state) {
        final cubit = context.read<PlantDetailCubit>();
        final state = cubit.state;
        return EliosContainerLayout(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(StringKeys.plantInormationText,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: Color(0xff4A4A68),
                      )),
                  const Spacer(),
                  Icon(
                    Icons.more_vert_rounded,
                    color: AppColors.primary,
                  ),
                ],
              ),
              const Divider(),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 20),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // EliosPngAsset(image: AppImages.plantBody),
                    CustomCircularImage(
                    height: 300,
                    width: 250,
                    radius: 10,
                    isBorder: false,path: state.plantInfo?.plantProfile ?? '',),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        children: [
                          _infoCard(
                            child: _infoRow(
                              leftIcon: AppImages.plantOwner,
                              leftTitle:  StringKeys.plantOwner,
                              leftValue: state.plantInfo?.customer?.fullName ?? '',
                              rightIcon: AppImages.plantType,
                              rightTitle:  StringKeys.plantType,
                              rightValue: state.plantInfo?.plantType ?? '',
                            ),
                          ),
                          const SizedBox(height: 12),
                          _infoCard(
                            child: _infoRow(
                              leftIcon: AppImages.plantName,
                              leftTitle:  StringKeys.plantNameText,
                              leftValue: state.plantInfo?.name ?? '',
                              rightIcon: AppImages.plantCapacity,
                              rightTitle:  StringKeys.capacity,
                              rightValue: state.plantInfo?.capacity?.toStringAsFixed(2) ?? '',
                            ),
                          ),
                          const SizedBox(height: 12),
                          _infoCard(
                            child: _singleInfoRow(
                              icon: AppImages.plantLocation,
                              title: StringKeys.location,
                              value: state.plantInfo?.address ?? '',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }
    );
  }

  Widget _infoCard({required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
      ),
      child: child,
    );
  }

  Widget _infoRow({
    required String leftIcon,
    required String leftTitle,
    required String leftValue,
    required String rightIcon,
    required String rightTitle,
    required String rightValue,
  }) {
    return Row(
      children: [
        Expanded(
          child: _infoTile(
            icon: leftIcon,
            title: leftTitle,
            value: leftValue,
          ),
        ),
        Container(width: 1, height: 40, color: Colors.grey.shade300),
        Expanded(
          child: _infoTile(
            icon: rightIcon,
            title: rightTitle,
            value: rightValue,
          ),
        ),
      ],
    );
  }

  Widget _singleInfoRow({
    required String icon,
    required String title,
    required String value,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        EliosPngAsset(image: icon),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Color(0xff7F7FA2),
                  )),
              const SizedBox(height: 4),
              Text(value,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Color(0xffADADB4),
                  )),
            ],
          ),
        ),
      ],
    );
  }

  Widget _infoTile({
    required String icon,
    required String title,
    required String value,
  }) {
    return Row(
      children: [
        EliosPngAsset(image: icon),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Color(0xff7F7FA2),
                )),
            const SizedBox(height: 4),
            Text(value,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: Color(0xffADADB4),
                )),
          ],
        ),
      ],
    );
  }
}
