import 'dart:async';
import 'package:elios_app/core/utils/extension.dart';
import 'package:elios_app/data/models/user_model/user_model.dart';
import 'package:elios_app/initializer.dart';
import 'package:elios_app/presentation/logic/users_management/user_management_state.dart'
    show UserManagementState;
import 'package:elios_app/presentation/view/user_management/components/customuserlist.dart';
import 'package:elios_app/presentation/view/user_management/components/user_overview_section.dart';
import 'package:elios_app/presentation/view/user_management/components/account_overview_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/core/widgets/elios_responsiveness.dart';
import 'package:elios_app/presentation/logic/users_management/user_management_cubit.dart';
import 'package:elios_app/presentation/logic/users_management/add_user/add_user_event.dart';
import 'package:gap/gap.dart';
import 'package:elios_app/presentation/logic/dashboard/dashboard_cubit.dart';

class UserManagement extends StatefulWidget {
  const UserManagement({super.key, });


  @override
  State<UserManagement> createState() => _UserManagementState();
}

class _UserManagementState extends State<UserManagement> {
  late Timer _timer;
  String _currentTime = _formatDateTime(DateTime.now());

  void _onUserCreated(UserCreatedEvent event) {
    // Refresh user list when a user is created
    if (mounted) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          final cubit = context.read<UserManagementCubit>();
          cubit.refresh();
        }
      });
    }
  }

  @override
  void initState() {
    super.initState();
    _startTimer();
    // Listen for user creation event
    EventBus().on<UserCreatedEvent>(_onUserCreated);
  }

  @override
  void dispose() {
    _timer.cancel();
    // Remove event listener
    EventBus().off<UserCreatedEvent>(_onUserCreated);
    super.dispose();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) {
        setState(() {
          _currentTime = _formatDateTime(DateTime.now());
        });
      }
    });
  }

  static String _formatDateTime(DateTime dateTime) {
    return "${dateTime.toLocal()}".split('.')[0]; // Adjust format as needed
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<UserManagementCubit>(
          create: (context) => UserManagementCubit(),
        ),
        BlocProvider<DashboardCubit>(
          create: (context) => DashboardCubit(),
        ),
      ],
      child: BlocBuilder<UserManagementCubit, UserManagementState>(
        builder: (context, state) {
          return EliosResponsiveness(
            mobile: _buildMobile(),
            desktop: _buildDesktop(),
          );
        },
      ),
    );
  }

  Widget _buildMobile() {
    return SingleChildScrollView(
      child: Column(
        children: [
          if (localStorage.getUser()?.role != UserRole.endUser) ...[
            SizedBox(
              height: 300,
              child: UserOverviewSection(),
            ),
            Gap(10),
            BlocBuilder<UserManagementCubit, UserManagementState>(
              builder: (context, state) {
                return SizedBox(
                  width: context.width,
                  height: 300,
                  child: AccountOverviewSection(active: state.activeUserCount, inactive: state.inactiveUserCount),
                );
              },
            ),
            Gap(20),
          ],
          SizedBox(
            height: context.height * 0.8,
            child: UserList(),
          ),
        ],
      ),
    );
  }

  Widget _buildDesktop() {
    return SingleChildScrollView(
      child: Column(
        children: [
          if (localStorage.getUser()?.role != UserRole.endUser)
            Row(
              spacing: 10,
              children: [
                Expanded(
                  flex: 2,
                  child: SizedBox(
                    height: 300,
                    child: UserOverviewSection(),
                  ),
                ),
                Expanded(
                  child: BlocBuilder<UserManagementCubit, UserManagementState>(
                    builder: (context, state) {
                      return SizedBox(
                        height: 300,
                        child: AccountOverviewSection(active: state.activeUserCount, inactive: state.inactiveUserCount),
                      );
                    },
                  ),
                ),
              ],
            ),
          Gap(20),
          SizedBox(
            height: context.height * 1,
            child: UserList(),
          ),
        ],
      ),
    );
  }
}
