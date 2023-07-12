import 'package:alma_chat/Model/mic_request.dart';
import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/screen/room/controller/room_chat_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MicRequestCard extends StatelessWidget {
  final MicRequest micRequest;
   MicRequestCard({super.key, required this.micRequest});
  final controller = Get.find<RoomChatController>();
  @override
  Widget build(BuildContext context) {
    print(micRequest.user);
    return Container(
      padding:const EdgeInsets.all(10),
      margin:const EdgeInsets.symmetric(horizontal: 20),
      decoration: const BoxDecoration(
        color: Color(0xff6249A1),
        borderRadius: BorderRadius.only(bottomLeft: Radius.circular(12),bottomRight: Radius.circular(12),topLeft: Radius.circular(20),topRight: Radius.circular(20)),

      ),
child: Row(
  children: [
       CircleAvatar(
        radius: 30,),
        // child: ClipOval(child: Image.network(micRequest.user!.profileImage!=null?micRequest.user!.profileImage!:micRequest.user!.coverImage!))),
        const SizedBox(width: 5,),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${micRequest.user!.firstName!} ${micRequest.user!.lastName!} ',style:const TextStyle(color: Colors.white,fontWeight: FontWeight.w600),),
            Text(micRequest.user!.id.toString(),style:const TextStyle(color: Colors.white,fontWeight: FontWeight.w500)),
          ],
        ),
        SizedBox(width: Utils.mySize(context, 30, height: false),),
   if(controller.isAdmin())    buildCustemButton(context: context,icon: Icons.cancel_rounded, color: Colors.white,iconcolor: Colors.red,onTap: () {
       controller.  approveOrDenyRequest(micRequest: micRequest,type: "deny");
       },),
       SizedBox(width: Utils.mySize(context, 15, height: false),),
      if(controller.isAdmin())     buildCustemButton(context: context,icon: Icons.check, color: Colors.green,iconcolor: Colors.white,onTap: () {
         controller.  approveOrDenyRequest(micRequest: micRequest,type: "approve");
       },)
          
  ],
),
    );
  }
  buildCustemButton({required BuildContext context,required IconData icon,required Color color,required Color iconcolor,void Function()? onTap}){
   return InkWell(
    onTap: onTap,
     child: Container(
      width: Utils.mySize(context, 35, height: false),
      height: Utils.mySize(context, 35, height: true),
      decoration: BoxDecoration(
        border: Border.all(width: 2,color: Colors.white),
        borderRadius: BorderRadius.circular(50),
        color: color,
   
      ),
      child: Icon(icon,color: iconcolor,),
          ),
   );

  }
}