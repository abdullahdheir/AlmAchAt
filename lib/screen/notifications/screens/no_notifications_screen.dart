import 'package:alma_chat/Service/Config/widgets.dart';
import 'package:alma_chat/screen/notifications/widgets/app_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NoNotificationsScreen extends StatelessWidget {
  const NoNotificationsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        width: MediaQuery.of(context).size.width,
        child: Column(
          children: [
            const NotificationsAppBar(),
            SizedBox(
              height: MediaQuery.of(context).size.height / 6.5,
            ),
            Image.asset(
              'assets/images/اشعارات-الداخلية.png',
            ),
            Text(
              'no new notifications'.tr,
              style: text_style_page_content_grey,
            ),
          ],
        ),
      ),
    );
  }
}
