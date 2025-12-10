import 'package:alma_chat/screen/user_profile/create%20room/controller/create_room_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';

class MicsNumberRow extends GetView<CreateRoomController> {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
   return Obx(
     ()=>Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            InkWell(
                              onTap: () {
                                controller.selectedMics.value = 6;
                                controller.room.value!.mics =
                                    controller.selectedMics.value - 1;
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  color: controller.selectedMics.value == 6
                                      ? Colors.white
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(
                                    20,
                                  ),
                                ),
                                child: Image.asset(
                                  'assets/images/mics6.png',
                                ),
                              ),
                            ),
                            InkWell(
                              onTap: () {
                                controller.selectedMics.value = 9;
                                controller.room.value!.mics =
                                    controller.selectedMics.value - 1;
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  color: controller.selectedMics.value == 9
                                      ? Colors.white
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(
                                    20,
                                  ),
                                ),
                                child: Image.asset(
                                  'assets/images/mics9.png',
                                ),
                              ),
                            ),
                              InkWell(
                              onTap: () {
                                controller.selectedMics.value = 15;
                                controller.room.value!.mics =
                                    controller.selectedMics.value - 1;
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  color: controller.selectedMics.value == 15
                                      ? Colors.white
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(
                                    20,
                                  ),
                                ),
                                child: Image.asset(
                                  'assets/images/mics15.png',
                                ),
                              ),
                            ),
                          ],
                        ),
   );
                    
  }
   
}