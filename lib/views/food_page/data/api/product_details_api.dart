import 'package:grocery101/helper/api/api_client.dart';
import 'package:grocery101/helper/commons/common_model.dart';
import 'package:grocery101/helper/constants/app_constants.dart';
import 'package:grocery101/helper/constants/endpoints.dart';
import 'package:grocery101/views/food_page/data/modal/product_details_res.dart';

class ProductDetailsApi extends ApiServiceProvider {
     Future<dynamic> categoryProductDetailsApi(productId) async {
    var data = await getMethod('$appBaseUrl$productDetails/$productId');

print(data);
    if (data is CommonResponseModel) {
      return data;
    } else {
      return ProductDetailsRes.fromJson(data);
    }
  }
}