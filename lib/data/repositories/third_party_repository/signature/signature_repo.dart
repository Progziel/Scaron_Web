import 'package:dartz/dartz.dart';
import 'package:elios_app/core/constants/app_constants.dart';
import '../../../../core/constants/app_urls.dart';
import '../../../../initializer.dart';

class SignatureRepository {
  //signature method

  Future<Either<String, String>> signatureLogin({required String email}) async {
    final response = await networkRepository.post(
      url: AppUrls.signatureUrl,
      baseUrl: thirdPartyBaseUrl,
      isThirdParty: true,
      useFormUrlEncoded: true,
      // data: {"progziel01": "email", "Password": '123456'},
      data: {"MemberID": email, "Password": 'Solar123456'},
    );

    // Print getSign API response
    print('========== GET SIGN API RESPONSE ==========');
    print('Failed: ${response.failed}');
    print('Success: ${response.success}');
    print('Message: ${response.message}');
    print('Data Type: ${response.data.runtimeType}');
    print('Data: ${response.data}');
    print('===========================================');

    if (!response.failed && response.data is String) {
      return right(response.data as String);
    }
    return left(
      response.message.isNotEmpty ? response.message : "Signature failed",
    );
  }
}
