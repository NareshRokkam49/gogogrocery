import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:grocery101/helper/constants/colors.dart';
import 'package:grocery101/helper/constants/image_constants.dart';
import 'package:grocery101/helper/constants/modalprogressHUD.dart';
import 'package:grocery101/routes/app_routes.dart';
import 'package:grocery101/utils/display_utils.dart';
import 'package:grocery101/utils/text_styles.dart';
import 'package:grocery101/views/food_page/controller/food_controller.dart';

class FoodScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final FoodController controller = Get.put(FoodController());

    return GetBuilder<FoodController>(
      builder: (controller) => ModalProgressHUD(
        inAsyncCall: controller.loading,
        child: Scaffold(
          appBar: AppBar(
            title: Text("Food",
                style:
                    TextStyle(color: cBlackColor, fontWeight: FontWeight.bold)),
            backgroundColor: Colors.white,
            elevation: 0,
            actions: [
              TextButton.icon(
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.vertical(top: Radius.circular(20)),
                    ),
                    builder: (context) => FilterBottomSheet(controller),
                  );
                },
                icon: SvgPicture.asset(
                  ImageConstants.filtterIconSvg,
                  color: cBlackColor,
                ),
                label: Text("Filter", style: TextStyle(color: cBlackColor)),
              ),
            ],
          ),
          body: controller.loading
              ? Container()
              : Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(controller.selectedCategory.value,
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold)),
                      vGap(10),
                      Expanded(
                        child:
                            GetBuilder<FoodController>(builder: (controller) {
                          final productList =
                              controller.selectedCategory.value == 'Vegetarian'
                                  ? controller.vegList
                                  : controller.nonVegList;
                          final quantities =
                              controller.selectedCategory.value == 'Vegetarian'
                                  ? controller.vegQuantities
                                  : controller.nonVegQuantities;

                          if (productList.isEmpty) {
                            return Center(
                              child: Image.asset(
                                ImageConstants.noHistoryFound,
                                height: 200,
                              ),
                            );
                          }

                          return GridView.builder(
                            itemCount: productList.length,
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              childAspectRatio: 0.7,
                              crossAxisSpacing: 10,
                              mainAxisSpacing: 12,
                            ),
                            itemBuilder: (context, index) {
                              final product = productList[index];
                              final qty = quantities[index];

                              return Container(
                                padding: EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  border:
                                      Border.all(color: Colors.grey.shade200),
                                  borderRadius: BorderRadius.circular(12),
                                  color: cWhiteColor,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    InkWell(
                                      onTap: () {
                                        Get.toNamed(
                                            AppRoutes.foodDetailsScreen,arguments: product);
                                      },
                                      child: CachedNetworkImage(
                                        imageUrl: product.image ?? "",
                                        height: 100,
                                        fit: BoxFit.cover,
                                        placeholder: (context, url) =>
                                            const CupertinoActivityIndicator(),
                                        errorWidget: (context, url, error) =>
                                            const Icon(
                                          Icons.image,
                                          size: 40,
                                          color: cGreyColor,
                                        ),
                                      ),
                                    ),
                                    vGap(10),
                                    Text(product.title ?? "",
                                        style: TextStyle(
                                            fontWeight: FontWeight.w600)),
                                    Text(product.description ?? "",
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                            color: Colors.grey, fontSize: 12)),
                                    vGap(10),
                                    Row(
                                      children: [
                                        Text(
                                          "\$${product.actualPrice ?? ""}",
                                          style: TextStyle(
                                            decoration:
                                                TextDecoration.lineThrough,
                                            color: Colors.grey,
                                          ),
                                        ),
                                        hGap(5),
                                        Text("\$${product.discountPrice ?? ""}",
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold)),
                                        Spacer(),
                                        qty == 0
                                            ? SizedBox(
                                                height: 30,
                                                child: TextButton(
                                                  onPressed: () =>
                                                      controller.addItem(index),
                                                  style: TextButton.styleFrom(
                                                    backgroundColor:
                                                        cBlackColor,
                                                    shape:
                                                        RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              6),
                                                    ),
                                                    padding:
                                                        EdgeInsets.symmetric(
                                                            horizontal: 12,
                                                            vertical: 0),
                                                  ),
                                                  child: Text(
                                                    "ADD",
                                                    style: TextStyle(
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color: cWhiteColor),
                                                  ),
                                                ),
                                              )
                                            : Row(
                                                children: [
                                                  InkWell(
                                                    onTap: () => controller
                                                        .decrement(index),
                                                    child: Icon(Icons.remove,
                                                        size: 18),
                                                  ),
                                                  Padding(
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                        horizontal: 6),
                                                    child: Text("$qty"),
                                                  ),
                                                  InkWell(
                                                    onTap: () => controller
                                                        .increment(index),
                                                    child: Icon(Icons.add,
                                                        size: 18),
                                                  ),
                                                ],
                                              ),
                                      ],
                                    ),
                                  ],
                                ),
                              );
                            },
                          );
                        }),
                      ),
                    ],
                  ),
                ),
        ),
      ),
    );
  }
}

class FilterBottomSheet extends StatelessWidget {
  final FoodController controller;
  FilterBottomSheet(this.controller);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text("Filter by Category",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          SizedBox(height: 20),
          ListTile(
            leading: Icon(Icons.food_bank_outlined, color: Colors.green),
            title: Text("Vegetarian"),
            onTap: () {
              controller.setCategory("Vegetarian");
              Get.back();
            },
          ),
          ListTile(
            leading: Icon(Icons.set_meal_outlined, color: Colors.red),
            title: Text("Non Vegetarian"),
            onTap: () {
              controller.setCategory("Non Vegetarian");
              Get.back();
            },
          ),
        ],
      ),
    );
  }
}
