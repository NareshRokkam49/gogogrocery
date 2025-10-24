import 'package:grocery101/helper/commons/base_controller.dart';
import 'package:grocery101/helper/commons/common_model.dart';
import 'package:grocery101/helper/constants/cString.dart';
import 'package:grocery101/utils/display_utils.dart';
import 'package:grocery101/views/food_page/data/api/category_product_api.dart';
import 'package:grocery101/views/food_page/data/modal/category_by_product_modal.dart';
import 'package:get/get.dart';

class FoodController extends BaseController {
  final CategoryProductApi categoryProductApi = CategoryProductApi();

  CategoryByProductRes? categoryByProductRes;

  List<Products> nonVegList = [];
  List<Products> vegList = [];

  List<int> nonVegQuantities = [];
  List<int> vegQuantities = [];

  RxString selectedCategory = 'Non Vegetarian'.obs;

  @override
  void onInit() {
    super.onInit();
    fetchCategoryProducts();
  }

  Future<void> fetchCategoryProducts() async {
    try {
      updateLoading(value: true);
      var data = await categoryProductApi.categoryProductDataApi();
      updateLoading(value: false);

      if (data is CommonResponseModel) {
        showGetToustMessage(data.message ?? "Something went wrong.");
      } else if (data is CategoryByProductRes) {
        categoryByProductRes = data;
        nonVegList.clear();
        vegList.clear();

        if (categoryByProductRes?.status == 400) {
          showGetToustMessage(categoryByProductRes?.errors ?? "");
        }

        if (categoryByProductRes?.result != null &&
            categoryByProductRes!.result!.isNotEmpty) {
          for (var category in categoryByProductRes!.result!) {
            final catName = category.categoryName ?? "";

            if (catName.contains('Non Vegetarian')) {
              if (category.products != null) {
                nonVegList.addAll(category.products!);
              }
            } else if (catName.contains('Vegetarian')) {
              if (category.products != null) {
                vegList.addAll(category.products!);
              }
            }
          }
        }

        nonVegQuantities = List.filled(nonVegList.length, 0);
        vegQuantities = List.filled(vegList.length, 0);

        update();
      } else {
        showGetToustMessage("Unexpected response type.");
      }
    } catch (e) {
      updateLoading(value: false);
      showGetToustMessage(CStrings.errorOccuredPleaseTryAgain);
    }
  }

  void setCategory(String category) {
    selectedCategory.value = category;
    update();
  }

  void addItem(int index) {
    if (selectedCategory.value == "Vegetarian") {
      vegQuantities[index] = 1;
    } else {
      nonVegQuantities[index] = 1;
    }
    update();
  }

  void increment(int index) {
    if (selectedCategory.value == "Vegetarian") {
      vegQuantities[index]++;
    } else {
      nonVegQuantities[index]++;
    }
    update();
  }

  void decrement(int index) {
    if (selectedCategory.value == "Vegetarian") {
      if (vegQuantities[index] > 1) {
        vegQuantities[index]--;
      } else {
        vegQuantities[index] = 0;
      }
    } else {
      if (nonVegQuantities[index] > 1) {
        nonVegQuantities[index]--;
      } else {
        nonVegQuantities[index] = 0;
      }
    }
    update();
  }
}
