import 'package:dio/dio.dart';
import 'package:gold/core/networking/dio_helper.dart';
import '../../../../core/networking/api_constants.dart';
import '../models/gold_model.dart';

class GoldRepo {
  Future<GoldModel> getGoldPrice() async {
    print(
      '${ApiConstants.baseUrl}${ApiConstants.goldEndpoint}',
    );

    Response response = await DioHelper.getData(
      endPoint: ApiConstants.goldEndpoint,
    );

    print(response.data);

    return GoldModel.fromJson(response.data);
  }
}
