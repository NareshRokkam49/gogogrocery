import 'package:get/get.dart';
import 'package:grocery101/helper/commons/base_controller.dart';
import 'package:grocery101/helper/commons/common_model.dart';
import 'package:grocery101/helper/constants/cString.dart';
import 'package:grocery101/utils/display_utils.dart';
import 'package:grocery101/views/food_page/data/api/product_details_api.dart';
import 'package:grocery101/views/food_page/data/modal/category_by_product_modal.dart';
import 'package:grocery101/views/food_page/data/modal/product_details_res.dart';

class FoodDetailsController extends BaseController {
    final Products product = Get.arguments ?? Products();

  int quantity = 1;
ProductDetailsApi productDetailsApi=ProductDetailsApi();

  bool showFullDescription = false;

ProductDetailsRes?proproductDetailsRes;


 Future<void> productDetailsDataApi(productId) async {
    try {
      updateLoading(value: true);
      var data = await productDetailsApi.categoryProductDetailsApi(productId);
      updateLoading(value: false);
      if (data is CommonResponseModel) {
        showGetToustMessage(data.message ?? "Something went wrong.");
      } else if (data is ProductDetailsRes) {
        proproductDetailsRes = data;
        update();
     
      } else {
        showGetToustMessage("Unexpected response type.");
      }
    } catch (e) {
      updateLoading(value: false);
      showGetToustMessage(CStrings.errorOccuredPleaseTryAgain);
    }
  }


  void increment() {
    quantity++;
    update();
  }

  void decrement() {
    if (quantity > 1) {
      quantity--;
      update();
    }
  }

  void toggleDescription() {
    showFullDescription = !showFullDescription;
    update();
  }

  @override
  void onInit() {
    productDetailsDataApi(product.id.toString());
    super.onInit();
  }
}
