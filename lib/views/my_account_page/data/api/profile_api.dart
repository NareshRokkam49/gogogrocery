import 'package:grocery101/helper/api/api_client.dart';
import 'package:grocery101/helper/commons/common_model.dart';
import 'package:grocery101/helper/constants/app_constants.dart';
import 'package:grocery101/helper/constants/endpoints.dart';
import 'package:grocery101/views/my_account_page/data/modals/delete_account_modal.dart';
import 'package:grocery101/views/my_account_page/data/modals/profile_res.dart';
import 'package:grocery101/views/my_account_page/data/modals/userid_req.dart';

class ProfileApi extends ApiServiceProvider {
  

  Future<dynamic> profileViewApi(UserIdReq body) async {
    var data = await postMethod('$appBaseUrl$getProfile', body.toJson());

print(">>>>>>>>...${data}");
print(">>..{$appBaseUrl$getProfile}");
print(body.toJson());
    if (data is CommonResponseModel) {
      return data;
    } else {
      return MyProfileRes.fromJson(data);
    }
  }
 Future<dynamic> deleteAccountApi(UserIdReq body) async {
    var data = await postMethod('$appBaseUrl$accountDelete', body.toJson());

print(">>>>>>>>...${data}");
print(">>..{$appBaseUrl$accountDelete}");
print(body.toJson());
    if (data is CommonResponseModel) {
      return data;
    } else {
      return DeleteAccountRes.fromJson(data);
    }
  }
}