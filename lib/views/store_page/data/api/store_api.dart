import 'package:grocery101/helper/api/api_client.dart';
import 'package:grocery101/helper/commons/common_model.dart';
import 'package:grocery101/helper/constants/app_constants.dart';
import 'package:grocery101/helper/constants/endpoints.dart';
import 'package:grocery101/views/store_page/data/modal/storeDataRes.dart';

class StoreApi extends ApiServiceProvider {
    Future<dynamic> storeDataApi() async {
    var data = await postMethod(
        '$appBaseUrl$storeList',"");
print(data);
    if (data is CommonResponseModel) {
      return data;
    } else {
      return StoreListRes.fromJson(data);
    }
  }
}