// lib/data/repository/multi_user_repository.dart
import 'package:dartz/dartz.dart';
import 'package:elios_app/initializer.dart';
import '../../../core/constants/app_urls.dart';
import 'package:elios_app/data/models/multi_user_model/multi_user_model.dart';

class MultiUserRepository {


  Future<Either<String, MultiUserModel>> createMultiUser({
    required String email,
    required String password,
    required String fullName,
    required String phone,
    required String role,
    required String parentId,
    required String imageUrl,
  }) async {
    final response = await networkRepository.post(

      url: AppUrls.register,
      data: {
        "email": email.trim(),
        "password": password.trim(),
        "fullName": fullName.trim(),
        "phoneNumber": phone.trim(),
        "role": role.trim(),
        "parentId": parentId.trim(),
         "language":"EN",
        "imageUrl":imageUrl
      },
    );
    
    if (!response.failed) {
      return right(MultiUserModel.fromJson(response.data));
    }
    return left(response.message);
  }
}