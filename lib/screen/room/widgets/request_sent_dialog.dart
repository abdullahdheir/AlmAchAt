import 'package:alma_chat/Service/util.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class InfoDialog extends StatelessWidget {
 final String text;
  const InfoDialog({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
        color: Colors.transparent,
      margin: EdgeInsets.only(
        left: Utils.mySize(context,50, height: false),
        right: Utils.mySize(context,50, height: false),
        bottom: Utils.mySize(context,120, height: true),
        top: Utils.mySize(context,300, height: true),),
      child: Stack(
         alignment: Alignment.center,
        children: [
        
          Card(
             color: Colors.white,
            shadowColor: Colors.white,
            child: Container(
              padding:const EdgeInsets.all(20),
                height: Utils.mySize(context,250, height: true),
              width: Utils.mySize(context,250, height: false),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(32),
               
              ),
              child: Column(
               
                crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                 Center(child: Text("note".tr ,style:const TextStyle(fontSize: 17,fontWeight: FontWeight.w600),)),
              const   SizedBox(height: 5,),
                Center(child: Text(text)),
                SizedBox(height: Utils.mySize(context, 80, height: true),),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    primary: const Color.fromARGB(255, 172, 80, 190),
                  ),
                  onPressed: (){
                   Get.back();
                }, child: Text("ok".tr, style: const TextStyle(color: Colors.white),))
              ],
              
              ),
            ),
          ),
        ],
      ),
    );
  }
}