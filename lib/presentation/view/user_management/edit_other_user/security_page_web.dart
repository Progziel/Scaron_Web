import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../logic/edit_user_management/edit_user_cubit.dart';
import '../components/security_tab_web.dart';

class SecurityPageWeb extends StatelessWidget {
  final String userId;
  const SecurityPageWeb({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => UpdateUserCubit(userId: userId),
      child: Scaffold(
        appBar: AppBar(title: const Text('Security')),
        body: SecurityTabWeb(userId: userId),
      ),
    );
  }
}
