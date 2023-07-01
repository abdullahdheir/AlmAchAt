import 'package:alma_chat/app_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class GameScreen extends StatelessWidget {
  GameScreen({super.key});
  final controller = Get.find<AppController>();
  
  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      // appBar: homeAppBar(context, controller.user!),
      body: Column(
        children: [
          Expanded(
            child: Container(
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/homecats/coming-soon3.png'),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
