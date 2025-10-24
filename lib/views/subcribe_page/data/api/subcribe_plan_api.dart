import 'package:grocery101/helper/api/api_client.dart';
import 'package:grocery101/helper/constants/endpoints.dart';
import 'package:grocery101/views/subcribe_page/data/modal/subcribe_plan_modal.dart';
import 'package:grocery101/views/subcribe_page/data/modal/submit_subscribe_plan_modal.dart';
import '../../../../helper/commons/common_model.dart';
import '../../../../helper/constants/app_constants.dart';

class SubcribePlanApi extends ApiServiceProvider {
  Future<dynamic> subcribePlanApi() async {
    var data = await getMethod('$appBaseUrl$subscribePlans');

    if (data is CommonResponseModel) {
      return data;
    } else {
      return SubcribePlanRes.fromJson(data);
    }
  }

  Future<dynamic> submitSubcribePlanApi(SubmitSubscriptionReq body) async {
    var data =
        await postMethod('$appBaseUrl$submitSubscriptions', body.toJson());
print(data);
print(body.toJson());

    if (data is CommonResponseModel) {
      return data;
    } else {
      return SubmitSubscriptionRes.fromJson(data);
    }
  }
}
