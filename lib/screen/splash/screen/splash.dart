import 'package:alma_chat/screen/splash/controller/splash_controller.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Splash extends GetView<SplashController> {
  const Splash({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    controller.run;
    return Scaffold(
      body:  Obx(() => controller.imgPath.value!=""? SizedBox(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        child: CachedNetworkImage(
          fit: BoxFit.cover,
          
           
          imageUrl: controller.imgPath.value),
       ): Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/imageregister.gif"),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 200,height: 200,
              margin: const EdgeInsets.only(top: 0.0),
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(  "assets/images/img_8.png",),
                  fit: BoxFit.cover,
                ),
              ),
            ),
       const SizedBox(
         height: 60,
       ),
       Image.asset(
        "assets/images/img_7.png",
            fit: BoxFit.cover
        )
          ],
        ),
      ))
      ,
    );
  }
}
