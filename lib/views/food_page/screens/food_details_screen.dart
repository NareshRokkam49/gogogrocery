import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grocery101/helper/constants/colors.dart';
import 'package:grocery101/helper/constants/modalprogressHUD.dart';
import 'package:grocery101/utils/display_utils.dart';
import 'package:grocery101/views/food_page/controller/food_details_controller.dart';

class FoodDetailsScreen extends StatelessWidget {
  final FoodDetailsController controller = Get.put(FoodDetailsController());
  @override
  Widget build(BuildContext context) {
    return GetBuilder<FoodDetailsController>(
      builder: (controller) => ModalProgressHUD(
        inAsyncCall: controller.loading,
        child: Scaffold(
          appBar: AppBar(
            title: Text("Food Details", style: TextStyle(color: Colors.black)),
            backgroundColor: cWhiteColor,
            iconTheme: IconThemeData(color: Colors.black),
            elevation: 0,
          ),
          body: controller.loading
              ? Container()
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: GetBuilder<FoodDetailsController>(
                    builder: (controller) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Images
                          CachedNetworkImage(
                            imageUrl: controller
                                    .proproductDetailsRes?.result?.image ??
                                "",
                            width: getWidth(context),
                            fit: BoxFit.cover,
                            placeholder: (context, url) =>
                                const CupertinoActivityIndicator(),
                            errorWidget: (context, url, error) => Center(
                              child: const Icon(
                                Icons.image,
                                size: 150,
                                color: cGreyColor,
                              ),
                            ),
                          ),

                          vGap(30),

                          Text(
                              controller.proproductDetailsRes?.result?.title ??
                                  "",
                              style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold)),
                          vGap(6),

                          // Price & Quantity
                          Row(
                            children: [
                              Text(
                                  "\$${controller.proproductDetailsRes?.result?.actualPrice ?? ""}",
                                  style: TextStyle(
                                      decoration: TextDecoration.lineThrough,
                                      color: Colors.grey)),
                              SizedBox(width: 10),
                              Text(
                                  "\$${controller.proproductDetailsRes?.result?.discountPrice ?? ""}",
                                  style:
                                      TextStyle(fontWeight: FontWeight.bold)),
                              Spacer(),
                              _buildQuantitySelector(controller, context),
                            ],
                          ),

vGap(8),
Text(
  "${controller.proproductDetailsRes?.result?.description ?? ""}",
  maxLines: controller.showFullDescription ? null : 3,
  overflow: controller.showFullDescription
      ? TextOverflow.visible
      : TextOverflow.ellipsis,
  style: TextStyle(fontSize: 14),
),

// Toggle link
vGap(4),
GestureDetector(
  onTap: controller.toggleDescription,
  child: Text(
    controller.showFullDescription ? "less details..." : "more details...",
    style: TextStyle(
      color: cRedColor,
      fontWeight: FontWeight.w500,
    ),
  ),
),
Divider(height: 30),

                        ],
                      );
                    },
                  ),
                ),
        ),
      ),
    );
  }

  Widget _buildQuantitySelector(
      FoodDetailsController controller, BuildContext context) {
    return Container(
      width: getWidth(context) / 3,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade400),
        borderRadius: BorderRadius.circular(4),
      ),
      padding: EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          GestureDetector(
            onTap: controller.increment,
            child: Icon(Icons.add, size: 16),
          ),
          hGap(6),
          Text(controller.quantity.toString().padLeft(2, '0')),
          SizedBox(width: 6),
          GestureDetector(
            onTap: controller.decrement,
            child: Icon(Icons.remove, size: 16),
          ),
        ],
      ),
    );
  }
}
