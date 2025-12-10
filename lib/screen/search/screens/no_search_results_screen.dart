import 'package:alma_chat/Service/Config/widgets.dart';
import 'package:alma_chat/screen/search/widgets/app_bar.dart';
import 'package:alma_chat/screen/search/widgets/search_text_field.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NoSearchResultsScreen extends StatelessWidget {
  const NoSearchResultsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      child: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(
              height: 12,
            ),
            Opacity(
              opacity: 0.25,
              child: Image.asset(
                'assets/images/لا يوجد أي نتائج للبحث.gif',
                width: Get.width / 4,
              ),
            ),
            const SizedBox(
              height: 15,
            ),
            Text(
              'no search results'.tr,
              style: text_style_page_content_grey,
            ),
          ],
        ),
      ),
    );
  }
}
