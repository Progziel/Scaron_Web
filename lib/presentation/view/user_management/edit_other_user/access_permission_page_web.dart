import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../logic/edit_user_management/edit_user_cubit.dart';
import '../components/access_permission_tab_web.dart';

class AccessPermissionPageWeb extends StatelessWidget {
  final String userId;
  const AccessPermissionPageWeb({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => UpdateUserCubit(userId: userId),
      child: Scaffold(
        appBar: AppBar(title: const Text('Access & Permission')),
        body: const AccessPermissionTabWeb(),
      ),
    );
  }
}
