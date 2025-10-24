import 'package:grocery101/helper/api/api_client.dart';
import 'package:grocery101/helper/commons/common_model.dart';
import 'package:grocery101/helper/constants/app_constants.dart';
import 'package:grocery101/helper/constants/endpoints.dart';
import 'package:grocery101/views/my_account_page/data/modals/userid_req.dart';
import 'package:grocery101/views/subcribe_page/data/modal/subcription_history_modal.dart';

class SubcriptionHistoryApi extends ApiServiceProvider {


  
  Future<dynamic> subcribeHistApi(UserIdReq body) async {
    var data = await postMethod(
        '$appBaseUrl$historySubscriptions',body.toJson());

    if (data is CommonResponseModel) {
      return data;
    } else {
      return SubcriptionHistoryRes.fromJson(data);
    }
  
}
}