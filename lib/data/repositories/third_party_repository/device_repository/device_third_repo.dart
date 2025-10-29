// import 'package:dartz/dartz.dart';

// import '../../../../exports/index.dart';
// import '../../../model/devicemodel/device_battery_graph_model.dart';
// import '../../../model/devicemodel/device_graph_model.dart';

// class DeviceThirdRepository {
//   Future<Either<String, List<DeviceGraphModel>>> getDeviceGraph({
//     required String memberId,
//     required String goodsId,
//     required String type,
//     required String date,
//     required String sign,
//   }) async {
//     try {
//       final response = await networkRepository.post(
//         url: AppUrls.deviceGraphUrl,
//         baseUrl: thirdPartyBaseUrl,
//         isThirdParty: true,
//         useFormUrlEncoded: true,
//         data: {
//           "MemberID": memberId,
//           "GoodsID": goodsId,
//           "Type": type,
//           "date": date,
//           "Sign": sign,
//         },
//       );

//       AppLogger.info(
//         'API Request: $thirdPartyBaseUrl${AppUrls.plantOverViewGraphUrl}',
//       );

//       AppLogger.error('Response: ${response.data}');

//       if (!response.failed && response.data is List<dynamic>) {
//         final deviceGraph = (response.data as List<dynamic>)
//             .map((e) => DeviceGraphModel.fromJson(e as Map<String, dynamic>))
//             .toList();
//         return right(deviceGraph);
//       }

//       return left(
//         response.message.isNotEmpty
//             ? response.message
//             : "Failed to fetch device graph",
//       );
//     } catch (e, stackTrace) {
//       AppLogger.info('Error in device graph: $e');
//       AppLogger.error('StackTrace: $stackTrace');
//       return left('Unexpected error: $e');
//     }
//   }

 
// }
