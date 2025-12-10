import 'package:alma_chat/Service/Config/widgets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SearchAppBar extends StatelessWidget {
   const SearchAppBar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height / 8.4,
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Color.fromRGBO(217, 217, 217, 1),
            offset: Offset(0, 1),
            blurRadius: 20,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(
            height: 30,
          ),
          Directionality(
            textDirection: TextDirection.rtl,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    IconButton(
                      onPressed: () {
                        Get.back();
                      },
                      icon: const Icon(
                        Icons.arrow_back_ios_rounded,
                        color: Color(0XFF7C7C7C),
                      ),
                    ),
                    Stack(
                      children: [
                        Image.asset(
                          'assets/images/البحث الصفحة الداخلية.png',
                          width: 40,
                          height: 40,
                        ),
                        Image.asset(
                          'assets/images/search_icon.png',
                          width: 40,
                          height: 40,
                        ),
                      ],
                    ),
                    Text(
                      'search'.tr,
                      style: text_style_medium_black,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
