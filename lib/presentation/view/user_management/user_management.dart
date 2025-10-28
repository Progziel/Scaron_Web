import 'dart:async';
import 'package:elios_app/core/utils/extension.dart';
import 'package:elios_app/data/models/user_model/user_model.dart';
import 'package:elios_app/presentation/logic/users_management/user_state.dart'
    show UserState;
import 'package:elios_app/presentation/view/user_management/components/customuserlist.dart';
import 'package:elios_app/presentation/view/user_management/components/user_overview_section.dart';
import 'package:elios_app/presentation/view/user_management/components/account_overview_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/core/widgets/elios_responsiveness.dart';
import 'package:elios_app/presentation/logic/users_management/user_cubit.dart';
import 'package:gap/gap.dart';

class UserManagement extends StatefulWidget {
  const UserManagement({super.key, required this.userRole});
  final UserRole userRole;

  @override
  State<UserManagement> createState() => _UserManagementState();
}

class _UserManagementState extends State<UserManagement> {
  late Timer _timer;
  String _currentTime = _formatDateTime(DateTime.now());

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  @override
  void dispose() {
    _timer.cancel();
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
    return BlocProvider(
      create: (context) => UserCubit(),
      child: BlocBuilder<UserCubit, UserState>(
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
          if (widget.userRole == UserRole.admin) ...[
            UserOverviewSection(),
            Gap(10),
            SizedBox(
              width: context.width,
              height: context.height * 0.35,
              child: AccountOverviewSection(),
            ),
            Gap(20),
          ],
          SizedBox(
            height: context.height * 0.8,
            child: UserList(userRole: widget.userRole),
          ),
        ],
      ),
    );
  }

  Widget _buildDesktop() {
    return Column(
      children: [
        if (widget.userRole == UserRole.admin)
          Row(
            spacing: 10,
            children: [
              Expanded(flex: 2, child: UserOverviewSection()),
              Expanded(child: AccountOverviewSection()),
            ],
          ),
        Gap(20),
        SizedBox(
          height: context.height * 0.7,
          child: UserList(userRole: widget.userRole),
        ),
      ],
    );
  }
}
