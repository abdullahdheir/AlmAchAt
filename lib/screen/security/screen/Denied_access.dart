import 'package:alma_chat/screen/security/controller/security_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DeniedAccess extends GetView<SecurityController> {
  const DeniedAccess({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: 
         Center(
           child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  "assets/images/accessde.gif",
                ),
                const SizedBox(
                  height: 30,
                ),
                Text(controller.commonNote)
              ],
            ),
         )
       
      ),
    );
  }
}
