import 'package:alma_chat/screen/search/controller/search_controller.dart';
import 'package:flutter/material.dart' hide SearchController;
import 'package:get/get.dart';

class SearchTextField extends GetView<SearchPageController> {
  const SearchTextField({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextField(
        textInputAction: TextInputAction.done,
        style: const TextStyle(
          color: Color(
            0XFF8C8C8C,
          ),
          fontSize: 16,
        ),
        onChanged: (textController) {
          if (textController.isEmpty) {
            controller.assetName.value = 'File_dock_search.png';
          } else {
            controller.assetName.value = 'close_ring_light.png';
          }
        },
        onSubmitted: (text) {
          controller.searchById(uid: text);
        },
        controller: controller.searchTextFieldController,
        decoration: InputDecoration(
          floatingLabelBehavior: FloatingLabelBehavior.always,
          suffixIcon: Obx(
            () => InkWell(
              onTap: () {
                if (controller.assetName.value == 'File_dock_search.png') {
                } else {
                  controller.searchTextFieldController.text = '';
                  controller.loading.value = 0;
                  controller.assetName.value = 'File_dock_search.png';
                }
              },
              child: Image.asset(
                'assets/images/${controller.assetName.value}',
                width: 18,
                height: 23,
              ),
            ),
          ),
          contentPadding: const EdgeInsets.only(
            right: 15,
            left: 10,
          ),
          hintText: 'please enter id'.tr,
          filled: true,
          fillColor: const Color(0XFFD6D6D6).withOpacity(0.48),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(25),
            borderSide: BorderSide(
              width: 1,
              color: const Color(0XFFD6D6D6).withOpacity(0.48),
            ),
          ),
          disabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(25),
            borderSide: BorderSide(
              width: 1,
              color: const Color(0XFFD6D6D6).withOpacity(0.48),
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(25),
            borderSide: BorderSide(
              width: 1,
              color: const Color(0XFFD6D6D6).withOpacity(0.48),
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(25),
            borderSide: BorderSide(
              width: 1,
              color: const Color(0XFFD6D6D6).withOpacity(0.48),
            ),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(25),
            borderSide: BorderSide(
              width: 1,
              color: const Color(0XFFD6D6D6).withOpacity(0.48),
            ),
          ),
        ),
      ),
    );
  }
}
