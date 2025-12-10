import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../Service/Router/routes.dart';
import '../../../Service/util.dart';

class HostManagementBanner extends StatelessWidget {
  const HostManagementBanner({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
       Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/hosts performance.gif'),
              fit: BoxFit.cover,
            ),
          ),
          width: Get.width,
          height: 200,

          padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 50),

      ),
        Positioned(
          top: 170,
          right: 50,
          child: GestureDetector(
            onTap: () {
              Get.toNamed(
                AppRoute.HostList,
              );
            },
            child:  Container(
              width: 151,
              height: 28,
              decoration: ShapeDecoration(
                color: Color(0xFF50BA9F),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(7),
                ),
              ),
              child: Align(
                alignment: AlignmentDirectional.center,
                child: Text(
                    'click to show host\'s list'.tr,
                    style: TextStyle(color: Colors.white,fontSize: 11,)
                ),
              ),
            ),
          ),
        )

      ],);
  }
}
