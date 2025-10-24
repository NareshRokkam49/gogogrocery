import 'package:grocery101/helper/commons/base_controller.dart';
import 'package:grocery101/views/my_account_page/data/api/about_api.dart';
import 'package:grocery101/views/my_account_page/data/modals/about_modal.dart';
import '../../../helper/commons/common_model.dart';
import '../../../helper/constants/cString.dart';
import '../../../utils/display_utils.dart';

class AboutController extends BaseController {
  AboutApi aboutApi=AboutApi();
AboutsRes? aboutsRes;
  Future<void> aboutsDataApi() async {
    try {
      updateLoading(value: true);
      var data = await aboutApi.aboutApiData();
      updateLoading(value: false);
      if (data is CommonResponseModel) {
        showGetToustMessage(data.message ?? "Something went wrong.");
      } else if (data is AboutsRes) {
        aboutsRes = data;
        update();
     
      } else {
        showGetToustMessage("Unexpected response type.");
      }
    } catch (e) {
      updateLoading(value: false);
      showGetToustMessage(CStrings.errorOccuredPleaseTryAgain);
    }
  }
@override
  void onInit() {

    aboutsDataApi();
    super.onInit();
  }
}