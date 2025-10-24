import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../../utils/display_utils.dart';

class PostShimmerWidget extends StatelessWidget {
  const PostShimmerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: getWidth(context),
      height: getHeight(context),
      child: Column(
        children: [
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      vGap(20),
                      Row(
                        children: [
                          hGap(10),
                          SizedBox(
                            height: 50,
                            width: 50,
                            child: CircleAvatar(
                              backgroundColor: Colors.grey[300],
                              radius: 25,
                            ),
                          ),
                          hGap(10),
                          Shimmer.fromColors(
                            baseColor: const Color.fromARGB(255, 224, 224, 224),
                            highlightColor: Colors.white,
                            child: Container(
                              width: 100,
                              height: 20,
                              color: Colors.grey,
                            ),
                          ),
                          Spacer(),
                          Container(
                            height: 35,
                            width: 100,
                            decoration: BoxDecoration(
                              color: Colors.transparent,
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          hGap(10),
                          Shimmer.fromColors(
                            baseColor: const Color.fromARGB(255, 224, 224, 224),
                            highlightColor: Colors.white,
                            child: Container(
                              //   width: 50,
                              height: 20,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                      vGap(10),
                    ]),
                Shimmer.fromColors(
                  baseColor: const Color.fromARGB(255, 224, 224, 224),
                  highlightColor: Colors.white,
                  child: Container(
                    color: Colors.white,
                    height: 200,
                    width: getWidth(context),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: 200.0,
                      height: 40.0,
                      padding: const EdgeInsets.all(10),
                      color: Colors.white,
                      child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Shimmer.fromColors(
                              baseColor:
                                  const Color.fromARGB(255, 224, 224, 224),
                              highlightColor: Colors.white,
                              child: Container(
                                width: 70,
                                height: 15,
                                color: Colors.grey,
                              ),
                            ),
                            Shimmer.fromColors(
                              baseColor:
                                  const Color.fromARGB(255, 224, 224, 224),
                              highlightColor: Colors.white,
                              child: Container(
                                width: 60,
                                height: 15,
                                color: Colors.grey,
                              ),
                            )
                          ]),
                    ),
                    Container(
                      width: 50.0,
                      height: 40.0,
                      padding: const EdgeInsets.all(10),
                      color: Colors.white,
                      child: Shimmer.fromColors(
                        baseColor: const Color.fromARGB(255, 224, 224, 224),
                        highlightColor: Colors.white,
                        child: Container(
                          width: 50,
                          height: 15,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Shimmer.fromColors(
            baseColor: Color.fromARGB(255, 224, 224, 224),
            highlightColor: Colors.white,
            child: Container(
              width: getWidth(context),
              height: 55,
              color: Colors.grey,
            ),
          )
        ],
      ),
    );
  }
}
