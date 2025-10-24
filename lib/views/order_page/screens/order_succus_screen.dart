import 'package:flutter/material.dart';
import 'package:grocery101/helper/constants/image_constants.dart';
import 'package:grocery101/utils/display_utils.dart';
import 'package:grocery101/utils/text_styles.dart';

class OrderSuccusScreen extends StatelessWidget {
  const OrderSuccusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(


   

      body: Container(
        width: getWidth(context),
        height: getHeight(context),
        decoration: BoxDecoration(image: DecorationImage(image: AssetImage(ImageConstants.orderSuccusBgPng,),fit: BoxFit.fill),
        
        
        ),child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Column(
            mainAxisAlignment:MainAxisAlignment.start,crossAxisAlignment: CrossAxisAlignment.center,
            children: [
          vGap(getHeight(context)/5),
            Center(child: Image.asset(ImageConstants.succusTickPng,height: 200,)),
          Text("Your Order has been accepted",
          
          textAlign: TextAlign.center,
          style: TextStyles.getHeadline28(fontWeight: FontWeight.w600),),
          vGap(10),  Text("Your items has been placcd and is on it’s way to being processed",
          
          textAlign: TextAlign.center,
          style: TextStyles.getSubTital16(fontWeight: FontWeight.w400),),      ],),
        ),),
   
   
  
    );
  }
}