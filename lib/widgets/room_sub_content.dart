import 'package:alma_chat/Service/util.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../screen/room/widgets/room_image.dart';



class RommContectPage extends StatefulWidget {
 final String lable ;
 final String imgPath ;
 final Widget child ;
  final double? childToRight ;
  final double? hight ;
  final bool useRoomImage ;
  final double? childToTop ;
  const RommContectPage({
    this.hight,
     this.useRoomImage = false,
    required this.childToRight,
    required this.childToTop,
    required this.lable,required this.imgPath,required this.child,super.key});

  @override
  State<RommContectPage> createState() => _RommContectScreenState();
}

class _RommContectScreenState extends State<RommContectPage> {
  
  @override
  void initState() {
   
    super.initState();
  }
  
  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Stack(
          children: [
            Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,
              decoration: BoxDecoration(
                image: DecorationImage(image: AssetImage("assets/images/pagebcak.png",),fit: BoxFit.cover)
              ),
             
                
            ),
            Positioned(
                top: 40,
                right: Get.locale == const Locale('ar')
                    ? .33 * MediaQuery.of(context).size.width
                    : null,
                left: Get.locale != const Locale('ar')
                    ? .33 * MediaQuery.of(context).size.width
                    : null,
                child: Text(
              widget.  lable,
                  style: TextStyle(color: Colors.white),
                  textAlign: TextAlign.center,
                )),
            Positioned(
                top: 60,
                right: Get.locale == const Locale('ar')
                    ? .13 * MediaQuery.of(context).size.width
                    : null,
                left: Get.locale != const Locale('ar')
                    ? .13 * MediaQuery.of(context).size.width
                    : null,
                child: IconButton(
                    onPressed: () {
                      Get.back();
                    },
                    icon: const Icon(
                      Icons.arrow_back,
                      color: Colors.white,
                    ))),
            Positioned(
                top: 100,
                right: Get.locale == const Locale('ar')
                    ? .15 * MediaQuery.of(context).size.width
                    : null,
                left: Get.locale != const Locale('ar')
                    ? .15 * MediaQuery.of(context).size.width
                    : null,
                child: Text(
                  "back".tr,
                  style: const TextStyle(color: Colors.white, fontSize: 10),
                  textDirection: Get.locale == const Locale('ar')
                      ? TextDirection.rtl
                      : TextDirection.ltr,
                )),
            Positioned(
                top: 90,
                right: .34 * MediaQuery.of(context).size.width,
                child: Container(
                    width: Utils.mySize(context, 130, height: false),
                    height: Utils.mySize(context, 130, height: true),
                    decoration: BoxDecoration(
                        // border: Border.all(width: 5,color: const Color(0xffDA55B5)),
                        borderRadius: BorderRadius.circular(100),
                        shape: BoxShape.rectangle),
                    child: ClipOval(
                      child:widget.useRoomImage?RoomImage(): Image.asset(widget.imgPath,
                          fit: BoxFit.cover),
                    ))),
            Positioned(
                top: 90,
                right: .34 * MediaQuery.of(context).size.width,
                child: Container(
                  width: Utils.mySize(context, 130, height: false),
                  height: Utils.mySize(context, 130, height: true),
                  decoration: BoxDecoration(
                      border:
                          Border.all(width: 5, color: const Color(0xffffffff)),
                      borderRadius: BorderRadius.circular(100),
                      shape: BoxShape.rectangle),
                )),
            Positioned(
                top: 85,
                right: .33 * MediaQuery.of(context).size.width,
                child: Container(
                  width: Utils.mySize(context, 140, height: false),
                  height: Utils.mySize(context, 140, height: true),
                  decoration: BoxDecoration(
                      border:
                          Border.all(width: 5, color: const Color(0xffDA55B5)),
                      borderRadius: BorderRadius.circular(100),
                      shape: BoxShape.rectangle),
                )),
                  
                 
                     Positioned(
                top: widget.childToTop,
                right: widget.childToRight,
               
                child: Container(
                      width: Utils.mySize(context, 380, height: false),
                      height: Utils.mySize(context,widget.hight!=null?widget.hight!: 500, height: true),
                      decoration: BoxDecoration(
                        ),
                          child: widget.child,
                ))
                    
                  ,

          ],
        ),
      );
  }
}
