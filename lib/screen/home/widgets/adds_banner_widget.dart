import 'package:alma_chat/screen/home/screens/party/controller/party_controller.dart';
import 'package:alma_chat/widgets/my_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

Widget addsBanner() {
  
  PartyController partyController = Get.find<PartyController>();
  
  return Obx(() => partyController.allAddsBanner.isNotEmpty
      ? Container(
        height: 120,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15)
        ),
        child: CarouselSlider.builder(
            itemCount: partyController.allAddsBanner.length,
            itemBuilder: (BuildContext context, int index, int pageViewIndex) =>
                SizedBox(
                    width: Get.width*0.95,
                    child: GestureDetector(
                      onTap: () async => await partyController.bannerActions(
                          banner: partyController.allAddsBanner[index]),
                      child: Container(
                         decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15)
        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(15),
                          child: MyImage(
                            path: partyController.allAddsBanner[index]!.image!,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    )),
            options: CarouselOptions(
              viewportFraction: 1,
              autoPlay: true,
            ),
          ),
      )
      : const SizedBox());
}
