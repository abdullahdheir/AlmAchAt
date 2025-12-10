import 'package:alma_chat/screen/settings/widgets/title_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../Service/util.dart';
import '../controller/settings_controller.dart';
class PasswordExpansion extends GetView<SettingsController> {
  const PasswordExpansion({Key? key}):super(key:key);
  @override
  Widget build(BuildContext context) {
    return Container(
      width: Utils.iphoneSize(
        390,
        height: false,
      ),
      height: Utils.iphoneSize(
        442,
        height: true,
      ),
      decoration: const BoxDecoration(
        color: Color.fromRGBO(222, 234, 255, 1,),
      ),
      child: Form(
        key: controller.formKey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            TitleBar(
              'keep your security'.tr,
              color: const Color.fromRGBO(
                250,
                93,
                131,
                1,
              ),
            ),
            SizedBox(
              width: Utils.iphoneSize(
                352,
                height: false,
              ),
              child: TextFormField(
                style: const TextStyle(
                  height: 0.9,
                ),
                showCursor: true,
                controller: controller.oldController,
                textInputAction: TextInputAction.next,
                keyboardType: TextInputType.visiblePassword,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                validator: (String? text) {
                  if (text == null || text == '' || text.isEmpty) {
                    return 'Can\'t be empty'.tr;
                  }
                  if (text.length < 6) {
                    return 'too short'.tr;
                  }
                  return null;
                },
                decoration: InputDecoration(
                  hintText: 'current password'.tr,
                  hintStyle: const TextStyle(
                    color: Color.fromRGBO(
                      83,
                      83,
                      83,
                      1,
                    ),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(
                      10,
                    ),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(
                      10,
                    ),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(
                      10,
                    ),
                    borderSide: BorderSide.none,
                  ),
                  disabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(
                      10,
                    ),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            SizedBox(
              width: Utils.iphoneSize(
                352,
                height: false,
              ),
              child: Obx(
                    () =>
                    TextFormField(
                      obscureText: controller.newVisible.value,
                      obscuringCharacter: '*',
                      style: const TextStyle(
                        height: 0.9,
                      ),
                      showCursor: true,
                      controller: controller.newController,
                      textInputAction: TextInputAction.next,
                      keyboardType: TextInputType.visiblePassword,
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      validator: (String? text) {
                        if (text == null || text == '' || text.isEmpty) {
                          return 'Can\'t be empty'.tr;
                        }
                        if (text.length < 2) {
                          return 'too short'.tr;
                        }
                        return null;
                      },
                      decoration: InputDecoration(
                        suffixIcon: IconButton(
                          icon: Icon(
                            controller.newVisible.value
                                ? Icons.remove_red_eye_rounded
                                : Icons.remove_red_eye_outlined,
                            color: const Color.fromRGBO(
                              83,
                              83,
                              83,
                              1,
                            ),
                          ),
                          onPressed: () {
                            controller.newVisible.value =
                            !controller.newVisible.value;
                          },
                        ),
                        hintText: 'new password'.tr,
                        hintStyle: const TextStyle(
                          color: Color.fromRGBO(
                            83,
                            83,
                            83,
                            1,
                          ),
                        ),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                            10,
                          ),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                            10,
                          ),
                          borderSide: BorderSide.none,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                            10,
                          ),
                          borderSide: BorderSide.none,
                        ),
                        disabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                            10,
                          ),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
              ),
            ),
            SizedBox(
              width: Utils.iphoneSize(
                352,
                height: false,
              ),
              child: Obx(() =>
                  TextFormField(
                    obscureText: controller.confirmVisible.value,
                    obscuringCharacter: '*',
                    style: const TextStyle(
                      height: 0.9,
                    ),
                    showCursor: true,
                    controller: controller.confirmController,
                    textInputAction: TextInputAction.next,
                    keyboardType: TextInputType.visiblePassword,
                    autovalidateMode: AutovalidateMode.disabled,
                    validator: (String? text) {
                      if (text == null || text == '' || text.isEmpty) {
                        return 'Can\'t be empty'.tr;
                      }
                      if (text.length < 2) {
                        return 'too short'.tr;
                      }
                      if(text != controller.newController.text){
                        return 'password doesn\'t match'.tr;
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      suffixIcon: IconButton(
                        icon: Icon(
                          controller.confirmVisible.value
                              ? Icons.remove_red_eye_rounded
                              : Icons.remove_red_eye_outlined,
                          color: const Color.fromRGBO(
                            83,
                            83,
                            83,
                            1,
                          ),
                        ),
                        onPressed: () {
                          controller.confirmVisible.value =
                          !controller.confirmVisible.value;
                        },
                      ),
                      hintText: 'confirm password'.tr,
                      hintStyle: const TextStyle(
                        color: Color.fromRGBO(
                          83,
                          83,
                          83,
                          1,
                        ),
                      ),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          10,
                        ),
                        borderSide: BorderSide.none,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          10,
                        ),
                        borderSide: BorderSide.none,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          10,
                        ),
                        borderSide: BorderSide.none,
                      ),
                      disabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          10,
                        ),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Text(
                'strong password'.tr,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color.fromRGBO(
                    83,
                    83,
                    83,
                    1,
                  ),
                ),
              ),
            ),
            InkWell(
              onTap: () {
                if (controller.formKey.currentState!.validate()){
                  controller.changePassword();
                }
              },
              child: TitleBar(
                'verify change password'.tr,
                color: const Color.fromRGBO(
                  30,
                  191,
                  46,
                  1,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}