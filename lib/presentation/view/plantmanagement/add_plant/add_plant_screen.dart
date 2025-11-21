import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/utils/utils.dart';
import 'package:elios_app/presentation/logic/plant_management/add_plant/add_plant_cubit.dart';
import 'package:elios_app/presentation/view/plantmanagement/add_plant/basic_info.dart';
import 'package:elios_app/presentation/view/plantmanagement/components/stab_tab_indicator.dart';
import 'package:elios_app/presentation/view/plantmanagement/components/step_connector.dart';
import 'package:elios_app/presentation/view/plantmanagement/add_plant/more_info.dart'
    show MoreInfoTabScreen;
import 'package:elios_app/presentation/view/plantmanagement/add_plant/assign_user.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../logic/plant_management/add_plant/add_plant_state.dart';
import '../../../logic/upload_images/upload_images_cubit.dart';
import '../../../logic/users_management/add_user/add_user_event.dart';
import 'package:elios_app/initializer.dart';

class AddPlantScreen extends StatefulWidget {
  const AddPlantScreen({super.key});

  @override
  State<AddPlantScreen> createState() => _AddPlantScreenState();
}

class _AddPlantScreenState extends State<AddPlantScreen>
    with TickerProviderStateMixin {
  late final TabController _tabController;
  final _formKeys = List.generate(3, (_) => GlobalKey<FormState>());

  void _onUserCreated(UserCreatedEvent event) {
    // Switch to tab index 1 (Assign User tab) when user is created
    if (mounted) {
      _tabController.animateTo(1);
      // Refresh user list in AddPlantCubit after a small delay to ensure context is available
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          final cubit = context.read<AddPlantCubit>();
          cubit.fetchUserList(showLoading: false);
        }
      });
    }
  }

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    // Listen for user creation event
    EventBus().on<UserCreatedEvent>(_onUserCreated);
  }

  @override
  void dispose() {
    // Remove event listener
    EventBus().off<UserCreatedEvent>(_onUserCreated);
    _tabController.dispose();
    super.dispose();
  }

  void _nextTab(AddPlantCubit cubit, AddPlantState state) {
    final current = _tabController.index;

    if (!_formKeys[current].currentState!.validate()) {
      showCustomSnackbar(
          context: context,
          message: StringKeys.allFieldsRequired,
          type: SnackbarType.error);

      return;
    }

    // Page 1: Assign User - extra check
    if (current == 1 && (state.plantModel.customerId?.isEmpty ?? true)) {
      showCustomSnackbar(
          context: context,
          message: StringKeys.plantOwnerRequired,
          type: SnackbarType.error);

      return;
    }

    if (_tabController.index < 2) {
      _tabController.animateTo(_tabController.index + 1);
    }
  }

  void _previousTab() {
    if (_tabController.index > 0) {
      _tabController.animateTo(_tabController.index - 1);
    }
  }

  void _onTabTap(AddPlantCubit cubit, AddPlantState state, int targetIndex) {
    final currentIndex = _tabController.index;
    
    // If clicking on the same tab, do nothing
    if (targetIndex == currentIndex) {
      return;
    }
    
    // If going backward, allow it without validation
    if (targetIndex < currentIndex) {
      _tabController.animateTo(targetIndex);
      return;
    }
    
    // If going forward, validate all intermediate tabs
    if (targetIndex > currentIndex) {
      // Validate all tabs from current to target-1
      for (int i = currentIndex; i < targetIndex; i++) {
        // Validate form
        if (!_formKeys[i].currentState!.validate()) {
          showCustomSnackbar(
            context: context,
            message: StringKeys.allFieldsRequired,
            type: SnackbarType.error,
          );
          return;
        }
        
        // Tab 1 (Assign User) - extra check for customerId
        if (i == 1 && (state.plantModel.customerId?.isEmpty ?? true)) {
          showCustomSnackbar(
            context: context,
            message: StringKeys.plantOwnerRequired,
            type: SnackbarType.error,
          );
          return;
        }
      }
      
      // If all validations pass, move to target tab
      _tabController.animateTo(targetIndex);
    }
  }

  @override
  Widget build(BuildContext context) {
    // ✅ CHECK PERMISSION FROM LOCALSTORAGE
    final bool allowPlantCreation = localStorage.getUser()?.allowPlantCreation ?? false;
    
    // If no permission, show error and pop back
    if (!allowPlantCreation) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        showCustomSnackbar(
          context: context,
          message: 'You do not have permission to create plants.',
          type: SnackbarType.error,
        );
        Navigator.of(context).pop();
      });
      return Scaffold(
        appBar: AppBar(title: const Text('Add Plant')),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => UploadImageCubit(),
        ),
        BlocProvider(create: (context) => AddPlantCubit())
      ],
      child: BlocBuilder<AddPlantCubit, AddPlantState>(
        builder: (context, state) {
          // Now `context` here is INSIDE the BlocProvider
          final cubit = context.read<AddPlantCubit>();

          return Scaffold(
            backgroundColor: Colors.grey[50],
            body: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(24),
                  child: Center(
                    child: Container(
                      padding: const EdgeInsets.all(20),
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
                            onTabTap: () => _onTabTap(cubit, state, 0),
                          ),
                          StepConnector(
                              tabController: _tabController, index: 0),
                          StepTabIndicator(
                            tabController: _tabController,
                            index: 1,
                            number: StringKeys.number2,
                            title: StringKeys.assignUserText,
                            subtitle: StringKeys.linkAccount,
                            onTabTap: () => _onTabTap(cubit, state, 1),
                          ),
                          StepConnector(
                              tabController: _tabController, index: 1),
                          StepTabIndicator(
                            tabController: _tabController,
                            index: 2,
                            number: StringKeys.number3,
                            title: StringKeys.moreInfoText,
                            subtitle: StringKeys.installerDetailsText,
                            onTabTap: () => _onTabTap(cubit, state, 2),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // Tabs
                Expanded(
                  child: TabBarView(
                    controller: _tabController,
                    physics: const NeverScrollableScrollPhysics(),
                    children: [
                      BasicInfoTabScreen(
                        formKey: _formKeys[0],
                        nextTab: () => _nextTab(cubit, state),
                      ),
                      AssignUserTab(
                        formKey: _formKeys[1],
                        nextTab: () => _nextTab(cubit, state),
                        previousTab: _previousTab,
                      ),
                      MoreInfoTabScreen(
                        formKey: _formKeys[2],
                        previousTab: _previousTab,
                        onCreate: () =>
                            cubit.createPlant(context, _formKeys[2]),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
