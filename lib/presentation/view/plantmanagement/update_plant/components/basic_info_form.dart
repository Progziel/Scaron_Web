import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/utils/validation_util.dart';
import 'package:elios_app/core/widgets/custom_button.dart';
import 'package:elios_app/core/widgets/date_field_widget.dart';
import 'package:elios_app/core/widgets/elios_dropdown.dart';
import 'package:elios_app/core/widgets/text_field_widget.dart';
import 'package:elios_app/presentation/logic/plant_management/update_plant/update_plant_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/styles/app_styles.dart';
import '../../../../../core/utils/common_util.dart';
import '../../../../../core/utils/spaces_util.dart';
import '../../../../../core/widgets/google_map_places/places_cubit.dart';
import '../../../../../core/widgets/google_map_places/places_text_field.dart';
import '../../../../../data/app_data/currency_list.dart';
import '../../../../../data/app_data/plant_data_list.dart';
import '../../../../logic/plant_management/update_plant/update_plant_state.dart';

class UpdateBasicInfoForm extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final VoidCallback nextTab;
  final bool rowLayout;

  const UpdateBasicInfoForm({
    super.key,
    required this.formKey,
    required this.nextTab,
    this.rowLayout = false,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UpdatePlantCubit, UpdatePlantState>(
      builder: (context, state) {
        final cubit = context.read<UpdatePlantCubit>();

        return Form(
          key: formKey,
          child: Container(
            color: Colors.grey[50],
            child: Center(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 24),
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      spreadRadius: 2,
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _header(StringKeys.basicInfoText),
                    const SizedBox(height: 24),

                    // ────── Plant name + type ──────
                    _rowOrColumn(rowLayout, [
                      TextFieldWidget(
                        controller: cubit.plantNameController,
                        onChanged: cubit.updateName,
                        labelText: StringKeys.plantName,
                        hintText: StringKeys.plantName,
                        maxLength: 25,
                        validator: (v) =>
                            v?.isEmpty ?? true ? 'Required' : null,
                      ),
                      EliosDropdown<String>(
                        labelText: StringKeys.selectType,
                        hintText: StringKeys.selectType,
                        selectedItem: state.plantModel.plantType,
                        items: plantTypeList,
                        onItemSelected: cubit.updatePlantType,
                        getLabel: (l) => l,
                        validator: (v) =>
                            v?.isEmpty ?? true ? 'Required' : null,
                      ),
                    ]),
                    const SizedBox(height: 16),

                    // ────── ADDRESS + GOOGLE PLACES ──────
                    _rowOrColumn(rowLayout, [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(StringKeys.address, style: AppStyles.body()),
                          BlocProvider<GooglePlacesCubit>(
                            create: (_) => GooglePlacesCubit(),
                            child: Builder(builder: (context) {
                              return GooglePlacesSearchFieldWeb(
                                labelText: StringKeys.address,
                                hintText: StringKeys.address,
                                controller: cubit.addressController,
                                validator: (v) => v?.isEmpty ?? true
                                    ? 'Please enter address'
                                    : null,
                                onPlaceSelected:
                                    (address, lat, lng, timezone, region) {
                                  // UI
                                  cubit.addressController.text = address;
                                  cubit.regionController.text = region;
                                  cubit.timeZoneController.text = timezone;
                                  cubit.latController.text = lat.toString();
                                  cubit.longController.text = lng.toString();

                                  // Model
                                  cubit.updateAddress(address);
                                  cubit.updateRegion(region);
                                  cubit.updateTimeZone(timezone);
                                  cubit.updateLatitude(lat.toString());
                                  cubit.updateLongitude(lng.toString());
                                },
                              );
                            }),
                          ),
                        ],
                      ),
                      const SizedBox(),
                    ]),
                    SpaceH10(),

                    // ────── Capacity + Region ──────
                    _rowOrColumn(rowLayout, [
                      TextFieldWidget(
                        controller: cubit.capacityController,
                        onChanged: cubit.updateCapacity,
                        labelText: StringKeys.capacity,
                        keyboardType: TextInputType.number,
                        inputFormatters: CommonUtil.decimalNumberFormatter,
                        validator: (v) {
                          if (v?.isEmpty ?? true) return 'Required';
                          if (!Validators.isValidNumber(v!))
                            return 'Invalid number';
                          return null;
                        },
                      ),
                      TextFieldWidget(
                        controller: cubit.regionController,
                        onChanged: cubit.updateRegion,
                        labelText: StringKeys.region,
                        readOnly: true,
                        validator: (v) =>
                            v?.isEmpty ?? true ? 'Required' : null,
                      ),
                    ]),
                    const SizedBox(height: 16),

                    // ────── Tariff (traffic) ──────
                    _rowOrColumn(rowLayout, [
                      TextFieldWidget(
                        controller: cubit.traiffController,
                        onChanged: cubit.updateTariff,
                        labelText: StringKeys.traffic,
                        keyboardType: TextInputType.number,
                        inputFormatters: CommonUtil.decimalNumberFormatter,
                        validator: (v) {
                          if (v?.isEmpty ?? true) return 'Required';
                          if (!Validators.isValidNumber(v!))
                            return 'Invalid number';
                          return null;
                        },
                      ),
                      const SizedBox(),
                    ]),
                    const SizedBox(height: 16),

                    // ────── Timezone + Installation Date ──────
                    _rowOrColumn(rowLayout, [
                      TextFieldWidget(
                        controller: cubit.timeZoneController,
                        onChanged: cubit.updateTimeZone,
                        labelText: StringKeys.timezone,
                        readOnly: true,
                        validator: (v) =>
                            v?.isEmpty ?? true ? 'Required' : null,
                      ),
                      EliosDateField(
                        labelText: StringKeys.installationDate,
                        hintText: StringKeys.installationDateHint,
                        preFilledDate: state.plantModel.installationDate !=
                                    null &&
                                DateTime.tryParse(
                                        state.plantModel.installationDate!) !=
                                    null
                            ? DateTime.parse(state.plantModel.installationDate!)
                            : null,
                        firstDate: DateTime(2014),
                        allowPast: true,
                        onChanged: cubit.updateInstallationDate,
                      ),
                    ]),
                    const SizedBox(height: 16),

                    // ────── Currency ──────
                    _rowOrColumn(rowLayout, [
                      EliosDropdown<String>(
                        labelText: StringKeys.currency,
                        selectedItem: state.plantModel.currency,
                        items: currencyList,
                        onItemSelected: cubit.updateCurrency,
                        getLabel: (l) => l,
                        hintText: StringKeys.selectCurrency,
                        validator: (v) =>
                            v?.isEmpty ?? true ? 'Required' : null,
                      ),
                      const SizedBox(),
                    ]),
                    const SizedBox(height: 32),

                    // ────── Buttons ──────
                    Row(
                      children: [
                        CustomButton(
                          width: 160,
                          height: 50,
                          title: StringKeys.back,
                          textColor: AppColors.black,
                          borderColor: AppColors.grey,
                          backgroundColor: AppColors.white,
                          borderRadius: 10,
                          onTap: () => Navigator.pop(context),
                        ),
                        const SizedBox(width: 16),
                        CustomButton(
                          width: 160,
                          height: 50,
                          title: StringKeys.next,
                          backgroundColor: AppColors.primary,
                          borderRadius: 10,
                          onTap: nextTab,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  // ────── Helper widgets ──────
  Widget _header(String title) {
    return Row(
      children: [
        Container(width: 4, height: 24, color: Colors.orange),
        const SizedBox(width: 8),
        Text(
          title,
          style: const TextStyle(
              fontSize: 20, fontWeight: FontWeight.bold, color: Colors.orange),
        ),
      ],
    );
  }

  Widget _rowOrColumn(bool row, List<Widget> children) {
    final filtered = children.whereType<Widget>().toList();
    if (row) {
      return Row(
        children: filtered
            .expand((w) => [Expanded(child: w), const SizedBox(width: 16)])
            .toList()
          ..removeLast(),
      );
    }
    return Column(
      children: filtered.expand((w) => [w, const SizedBox(height: 16)]).toList()
        ..removeLast(),
    );
  }
}
