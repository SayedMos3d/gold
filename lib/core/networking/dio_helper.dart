import 'package:dio/dio.dart';

import 'api_constants.dart';

class DioHelper {
  static final Dio dio = Dio(
    BaseOptions(
      baseUrl: ApiConstants.baseUrl,
    ),
  );

  static Future<Response> getData({
    required String endPoint,
  }) async {
    return await dio.get(endPoint);
  }
}