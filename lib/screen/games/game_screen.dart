import 'package:alma_chat/app_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../game/screens/gameScreen.dart';

class GamesScreen extends StatelessWidget {
  GamesScreen({super.key});
  final controller = Get.find<AppController>();

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      // appBar: homeAppBar(context, controller.user!),
      body:  SafeArea(
        child: 
         Column(
           children: [
InkWell(
                onTap: () {
                  Get.to( ()=> GameScreen());
                },
                child: Container(
                  padding: EdgeInsets.all(20),
                  alignment: Alignment.center,
                 width: double.infinity,
                  margin:const EdgeInsets.symmetric(horizontal: 12),
                  height: 200,
                  decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 170, 70, 204),
                      borderRadius: BorderRadius.circular(20)
                      // image: DecorationImage(
                      //   image: AssetImage('assets/homecats/coming-soon3.png'),
                      // ),
                      ),
                      child:Column(
                        children: [
                       Image.asset("assets/images/box.png",width: 100,height: 100 ,),
                     const SizedBox(
                  height: 10,
                ),
                         const   Text(
                  "لعبة صناديق الحظ",
                  style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Colors.white),
                )  
                        ],
                      )
                ),
              ),
             Center(
               child:     Text(
                   "قريبا سيتم اضافة قسم الالعاب",
                      style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: Color.fromARGB(255, 170, 70, 204)),textAlign: TextAlign.center,
                    ),
             ),
           ],
         ),
        
        
     
      ),
    );
  }
}
