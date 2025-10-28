import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/presentation/logic/category_management/plant_management_cubit.dart';
import 'package:elios_app/presentation/logic/category_management/plant_management_state.dart'
    show PlantManagementState;
import 'package:elios_app/presentation/logic/users_management/user_cubit.dart';
import 'package:elios_app/presentation/view/plantmanagement/basic_info.dart';
import 'package:elios_app/presentation/view/plantmanagement/components/stab_tab_indicator.dart';
import 'package:elios_app/presentation/view/plantmanagement/components/step_connector.dart';
import 'package:elios_app/presentation/view/plantmanagement/more_info.dart'
    show  MoreInfoTabScreen;
import 'package:elios_app/presentation/view/plantmanagement/assign_user.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddPlantScreen extends StatefulWidget {
  const AddPlantScreen({super.key});

  @override
  State<AddPlantScreen> createState() => _AddPlantScreenState();
}

class _AddPlantScreenState extends State<AddPlantScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _nextTab() {
    if (_tabController.index < 2) {
      _tabController.animateTo(_tabController.index + 1);
    }
  }

  void _previousTab() {
    if (_tabController.index > 0) {
      _tabController.animateTo(_tabController.index - 1);
    }
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<PlantManagementCubit>(
          create: (context) => PlantManagementCubit(),
        ),
        BlocProvider<UserCubit>(
          create: (context) => UserCubit(),
        ),
      ],
      child: Scaffold(
        backgroundColor: Colors.grey[50],
        body: BlocBuilder<PlantManagementCubit, PlantManagementState>(
          builder: (context, state) {
            return Column(
              children: [
                /// Stepper / Tab Indicators
                Container(
                  padding: const EdgeInsets.all(24.0),
                  child: Center(
                    child: Container(
                      padding: const EdgeInsets.all(20.0),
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
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          StepTabIndicator(
                            tabController: _tabController,
                            index: 0,
                            number: StringKeys.number1,
                            title: StringKeys.basicInfoText,
                            subtitle: StringKeys.plantinfosectionText,
                          ),
                          StepConnector(
                              tabController: _tabController, index: 0),
                          StepTabIndicator(
                            tabController: _tabController,
                            index: 1,
                            number: StringKeys.number2,
                            title: StringKeys.assignUserText,
                            subtitle: StringKeys.linkAccount,
                          ),
                          StepConnector(
                              tabController: _tabController, index: 1),
                          StepTabIndicator(
                            tabController: _tabController,
                            index: 2,
                            number: StringKeys.number3,
                            title: StringKeys.moreInfoText,
                            subtitle:StringKeys.installerDetailsText,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                /// Tab Content
                Expanded(
                  child: TabBarView(
                    controller: _tabController,
                    physics: const NeverScrollableScrollPhysics(),
                    children: [
                      BasicInfoTabScreen(nextTab: _nextTab),
                      AssignUserTab(
                        nextTab: _nextTab,
                        previousTab: _previousTab,
                      ),
                      MoreInfoTabScreen(previousTab: _previousTab),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
