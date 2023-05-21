import 'package:alma_chat/Model/agency.dart';
import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/screen/agency/controller/agency_controller.dart';
import 'package:alma_chat/screen/agency/screens/agency_details.dart';
import 'package:alma_chat/screen/store/widgets/app_bar.dart';
import 'package:alma_chat/widgets/my_elevated_btn.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../Model/invite.dart';
import '../../../Service/Debug/print.dart';
import '../../../widgets/loading_screen.dart';
import '../../../widgets/my_image.dart';
import '../../private_messages/outer/controller/chats_controller.dart';
import '../style.dart';
import '../widgets/agency_cart.dart';
import '../widgets/agency_search_bar.dart';
import '../widgets/id_number.dart';

class AgencyScreen extends GetView<AgencyController> {
  const AgencyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() => controller.loadingAllAgencies.value
        ? Scaffold(
            body: LoadingScreen(
              message: 'loading...'.tr,
              messageColor: Colors.black87,
              backGroundColor: Colors.transparent,
            ),
          )
        : Scaffold(
            appBar: const PreferredSize(
              preferredSize: Size.fromHeight(
                250,
              ),
              child: AppBarWidget(),
            ),
            body: SingleChildScrollView(
              child: Column(
                children: [
                  const AgencySearchBar(),
                  Container(
                    margin: const EdgeInsets.all(15),
                    height: Utils.iphoneSize(50, height: false),
                    width: MediaQuery.of(Get.context!).size.width,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(11),
                      gradient: bestAgencyContainerBG,
                    ),
                    child: Center(
                      child:
                          Text(style: joinAgencyTextArabic, 'best agencies'.tr),
                    ),
                  ),
                  _bestAgencies(),
                  Container(
                    margin: const EdgeInsets.all(15),
                    height: Utils.iphoneSize(50, height: false),
                    width: MediaQuery.of(Get.context!).size.width,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(11),
                      gradient: reqJoinAgencyContainerBG,
                    ),
                    child: Center(
                      child:
                          Text(style: joinAgencyTextArabic, 'join requests'.tr),
                    ),
                  ),
                  SizedBox(
                    // height: Get.height/3,
                    child: ListView.builder(
                      controller: ScrollController(),
                      shrinkWrap: true,
                      itemCount: controller.myInvitesFromAdmin.length,
                      itemBuilder: (BuildContext context, int index) {
                        return _requestJoinContainer(
                            invite: controller.myInvitesFromAdmin[index]);
                      },
                    ),
                  ),

                  // _requestJoinContainer(),
                  // _requestJoinContainer(),
                ],
              ),
            ),
          ));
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

  _bestAgencies() {
    List<Agency?> agencies = controller.allAgencies;
    return SizedBox(
        height: Utils.iphoneSize(270, height: false),
        width: MediaQuery.of(Get.context!).size.width,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: agencies.length,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                log(agencies[index]?.uid);
                agencyDetails(
                    agency: agencies[index],
                    inAgency: controller.userInAgency.value,
                    fromSearch: false);
              },
              child: AgencyCart(
                agency: agencies[index],
                inAgency: controller.userInAgency.value,
              ),
            );
          },
        ));
  }

// _searchAgencyBar() {
//   return SizedBox(
//     height: Utils.iphoneSize(270, height: false),
//     child: Stack(
//       children: [
//         Container(
//           height: Utils.iphoneSize(169, height: false),
//           width: MediaQuery.of(Get.context!).size.width,
//           decoration: BoxDecoration(
//             gradient: searchAgencyContainerBG,
//           ),
//           child: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 15),
//             child: Center(
//               child: Container(
//                 height: Utils.iphoneSize(60, height: false),
//                 width: MediaQuery.of(Get.context!).size.width,
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(12),
//                   color: whiteSearchBar,
//                   boxShadow: const [
//                     BoxShadow(
//                         offset: Offset(0, 4),
//                         color: Color.fromRGBO(0, 0, 0, 0.14)),
//                   ],
//                 ),
//                 child: Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 10),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceAround,
//                     children: [
//                       Text(
//                           textAlign: TextAlign.start,
//                           style: idSearchText,
//                           'ID'),
//                       const Image(
//                           image: AssetImage(
//                               'assets/homecats/search-agency.png')),
//                       Expanded(
//                         child: Padding(
//                           padding: const EdgeInsets.symmetric(horizontal: 10),
//                           child: MyTextField(
//                             cont: controller.agencyNumberTextEditing,
//                             height: Utils.iphoneSize(38, height: true),
//                             textInputType: TextInputType.number,
//                             hint: 'enter agency id number'.tr,
//                           ),
//                         ),
//                       ),
//                       MyElevatedButton(
//                         onPressed: () {
//
//                           agencyDetails(agency: null, fromSearch: true);
//                         },
//                         borderRadius: BorderRadius.circular(11),
//                         gradient: searchAgencyButton,
//                         height: Utils.iphoneSize(38, height: true),
//                         child: Text('search agency'.tr),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ),
//         Align(
//           alignment: Alignment.bottomCenter,
//           child: Container(
//             height: Utils.iphoneSize(140, height: false),
//             margin: EdgeInsets.symmetric(
//               horizontal: Utils.iphoneSize(
//                 15,
//                 height: false,
//               ),
//             ),
//             width: MediaQuery.of(Get.context!).size.width,
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(
//                 11,
//               ),
//               gradient: joinAgencyContainerBG,
//             ),
//             child: Center(
//               child: Padding(
//                 padding: const EdgeInsets.all(
//                   15,
//                 ),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   children: [
//                     Image(
//                       width: Utils.iphoneSize(70, height: false),
//                       image: const AssetImage(
//                         'assets/homecats/agency-icon.gif',
//                       ),
//                     ),
//                     SizedBox(
//                       width: Utils.iphoneSize(
//                         30,
//                         height: false,
//                       ),
//                     ),
//                     Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       crossAxisAlignment: CrossAxisAlignment.center,
//                       children: [
//                         Text(
//                           style: joinAgencyTextArabic,
//                           'الإنضمام للوكالات',
//                         ),
//                         Text(
//                           style: joinAgencyTextEnglish,
//                           'Joining agencies',
//                         ),
//                       ],
//                     )
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ],
//     ),
//   );
// }
//
// _idNumber() {
//   return Row(
//     children: [
//       Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Text(style: agencyNumberText, 'رقم الوكالة'),
//           const SizedBox(
//             height: 5,
//           ),
//           Text(style: agencyNumberText.copyWith(fontSize: 10), 'ID NUMBER'),
//         ],
//       ),
//       VerticalDivider(
//         color: greenTwo,
//         thickness: 1.2,
//         indent: 5,
//         endIndent: 5,
//       ),
//     ],
//   );
// }
}
