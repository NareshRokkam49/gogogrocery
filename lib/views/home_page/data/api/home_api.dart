import 'package:grocery101/helper/api/api_client.dart';
import 'package:grocery101/helper/commons/common_model.dart';
import 'package:grocery101/helper/constants/app_constants.dart';
import 'package:grocery101/helper/constants/endpoints.dart';
import 'package:grocery101/views/home_page/data/modal/home_modal.dart';

class HomeApi extends ApiServiceProvider {
  Future<dynamic> homeDataApi(HomeReq body) async {
    var data = await postMethod('$appBaseUrl$dashboard', body.toJson());


    if (data is CommonResponseModel) {
      return data;
    } else {
      return HomeRes.fromJson(data);
    }
  }
}
