import 'package:grocery101/helper/api/api_client.dart';
import 'package:grocery101/helper/constants/endpoints.dart';
import 'package:grocery101/views/login_page/data/modal/signin_modal.dart';
import '../../../../helper/commons/common_model.dart';
import '../../../../helper/constants/app_constants.dart';


class SigninApi extends ApiServiceProvider {


  Future<dynamic> signinApi(SigninReq body) async {
    var data = await postMethod(
        '$appBaseUrl$login',body.toJson());
print(data);

    if (data is CommonResponseModel) {
      return data;
    } else {
      return SigninRes.fromJson(data);
    }
  }
  
}