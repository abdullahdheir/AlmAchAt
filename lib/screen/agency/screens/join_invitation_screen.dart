import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../Model/invite.dart';
import '../../../Model/request.dart';
import '../../../Service/util.dart';
import '../../../widgets/my_elevated_btn.dart';
import '../../../widgets/my_image.dart';
import '../../private_messages/outer/controller/chats_controller.dart';
import '../controller/agency_controller.dart';
import '../style.dart';
import '../widgets/id_number.dart';

class JoinInvitationsScreen extends GetView<AgencyController> {
  const JoinInvitationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    controller.getMyInvites();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(
            style: TextStyle(
              color: Color.fromRGBO(0, 205, 172, 1),
            ),
            'join invite'.tr),
        leading: BackButton(
          color: Color.fromRGBO(0, 205, 172, 1),
        ),
      ),
      body: Obx(() {
        return  controller.myInvitesFromAdmin.isNotEmpty
            ? ListView.builder(
          padding: EdgeInsets.only(top: 40),
          controller: ScrollController(),
          shrinkWrap: true,
          itemCount: controller.myInvitesFromAdmin.length,
          itemBuilder: (BuildContext context, int index) {
            return _requestJoinContainer(
                invite: controller.myInvitesFromAdmin[index]);
          },
        ):Center(
                child: Text(
                    style: TextStyle(
                      color: Color.fromRGBO(0, 205, 172, 1),
                    ),
                    'no join invite'.tr),
              );
      }),
    );
  }

  _requestJoinContainer({required Invite? invite}) {
    return Container(
      height: Utils.iphoneSize(410, height: true),
      margin: const EdgeInsets.only(left: 15, right: 15, bottom: 15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(19),
        color: const Color.fromRGBO(239, 239, 239, 1),
      ),
      child: Obx(
        () => Column(
          children: [
            Container(
              height: Utils.iphoneSize(170, height: true),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                image: DecorationImage(
                    fit: BoxFit.cover,
                    image: MyImage(
                      path: invite?.agency?.background,
                      defaultPath: 'assets/homecats/join-req-agency.png',
                    ).myImageProvider()),
              ),
            ),
            // _itemJoinRequest(),
            Container(
              height: Utils.iphoneSize(65, height: true),
              margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
              decoration: BoxDecoration(
                color: const Color.fromRGBO(245, 245, 245, 1),
                borderRadius: BorderRadius.circular(11),
                border: Border.all(
                    width: 1, color: const Color.fromRGBO(227, 227, 227, 1)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Container(
                    height: Utils.iphoneSize(51, height: true),
                    width: Utils.iphoneSize(300, height: false),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: Colors.white,
                      boxShadow: const [
                        BoxShadow(
                          offset: Offset(-1, 1),
                          blurRadius: 5,
                          color: Color.fromRGBO(0, 0, 0, 0.29),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        const SizedBox(
                          width: 5,
                        ),

                        // _idNumber(),
                        IdNumber(
                          label: "رقم الوكالة",
                          labelen: "ID NUMBER",
                          color: green,
                        ),
                        Expanded(
                          child: SizedBox(
                            height: Utils.iphoneSize(51, height: true),
                            child: Center(
                              child: Text(
                                textAlign: TextAlign.start,
                                style: numberReqJoin,
                                '${invite?.agency?.uid}',
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(style: idJoinText, 'ID'),
                      Text(
                          style: idJoinText.copyWith(
                              fontSize: 7, fontWeight: FontWeight.w400),
                          'NUMBER'),
                    ],
                  ),
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Checkbox(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                    side: const BorderSide(
                      width: 2,
                      color: Color.fromRGBO(199, 199, 199, 1),
                    ),
                  ),
                  value: controller.agreedJoin[invite?.agency?.uid],
                  onChanged: (_) {
                    controller.agreedJoin[(invite?.agency?.uid)!] =
                        !(controller.agreedJoin[(invite?.agency?.uid)!])!;
                  },
                ),
                Flexible(
                  child: FittedBox(
                    child: Text(
                        style: numberReqJoin.copyWith(
                          fontSize: 15,
                        ),
                        'i am sure I want to announce the agency'.tr),
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: 10,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                MyElevatedButton(
                    onPressed: () {
                      //TODO add chat with owner of agency
                      ChatsController chatCont = Get.find<ChatsController>();
                      chatCont.openOuterChatButton(
                          receiver: invite?.agency?.owner!);
                    },
                    height: Utils.iphoneSize(41, height: false),
                    width: Utils.iphoneSize(170, height: false),
                    borderRadius: BorderRadius.circular(11),
                    gradient: reqButtonRightBG,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(size: 20, Icons.message),
                        const SizedBox(
                          width: 5,
                        ),
                        Flexible(
                            child: FittedBox(
                                child: Text(
                                    style: buttonText, 'message request'.tr))),
                      ],
                    )),
                MyElevatedButton(
                  onPressed: () {
                    controller.validateInviteUser(
                        agencyUid: (invite?.agency?.uid)!);
                  },
                  height: Utils.iphoneSize(41, height: false),
                  width: Utils.iphoneSize(170, height: false),
                  borderRadius: BorderRadius.circular(11),
                  gradient: reqButtonLeftBG,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Image(
                        color: Colors.white,
                        fit: BoxFit.fill,
                        height: 20,
                        width: 20,
                        image: AssetImage('assets/homecats/follow-room.png'),
                      ),
                      const SizedBox(
                        width: 5,
                      ),
                      Flexible(
                          child: FittedBox(
                              child: Text(style: buttonText, 'join now'.tr))),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
