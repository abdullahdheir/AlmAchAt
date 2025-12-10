import 'package:alma_chat/screen/about/controller/about_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:get/get.dart';

class PrivacyPolicy extends GetView<AboutController> {
  const PrivacyPolicy({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.black,
          elevation: 0,
          centerTitle: true,
          title: Text('privacy policy'.tr),
        ),
        body: SingleChildScrollView(
            child: Column(children: [
          const SizedBox(
            height: 10,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 7),
            child: Obx(() {
              
              return controller.isLoading.value
                  ? const Center(child: CircularProgressIndicator())
                  : Html(
                      data: controller.about?.value ?? '',
                      style: {
                        'p': Style(color: Colors.black, fontSize: FontSize(22), alignment: Alignment.centerRight, textAlign: TextAlign.right),
                        'span': Style(color: Colors.black, fontSize: FontSize(22), alignment: Alignment.centerRight, textAlign: TextAlign.right)
                      },
                    );
            }),
          )
        ])));
  }
}
