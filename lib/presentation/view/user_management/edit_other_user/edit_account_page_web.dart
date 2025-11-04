import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/presentation/logic/settings/user_profile/user_cubit.dart';
import 'package:elios_app/presentation/view/user_management/components/edit_account_tab_web.dart';
import 'package:elios_app/presentation/logic/upload_images/upload_images_cubit.dart';

class EditAccountPageWeb extends StatelessWidget {
  final String userId;
  const EditAccountPageWeb({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => UserProfileCubit(uploadImageCubit: UploadImageCubit()),
      child: Scaffold(
        appBar: AppBar(title: const Text('Edit Account')),
        body: const EditAccountTabWeb(),
      ),
    );
  }
}
