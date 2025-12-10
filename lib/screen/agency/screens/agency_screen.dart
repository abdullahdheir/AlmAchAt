import 'package:alma_chat/Model/agency.dart';
import 'package:alma_chat/Model/request.dart';
import 'package:alma_chat/Service/Router/routes.dart';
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
                  SizedBox(height: 60,),
                  Row(
                    children: [
                      InkWell(
                          onTap: () {
                          Get.toNamed( AppRoute.joinRequsts);
                        },
                        child: Container(
                          margin: const EdgeInsets.all(15),
                          height: Utils.iphoneSize(50, height: false),
                          width: MediaQuery.of(Get.context!).size.width / 2.5,
                          decoration: BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                color: const Color.fromARGB(255, 50, 50, 50).withOpacity(0.5),
                                spreadRadius: 3,
                                blurRadius: 7,
                                offset: Offset(0, 7), // changes position of
                              )
                            ],
                            borderRadius: BorderRadius.circular(11),
                            gradient: reqJoinAgencyContainerBG,
                          ),
                          child: Center(
                            child: Text(
                                style:
                                    TextStyle(color: Colors.white, fontSize: 14),
                                'join requests'.tr),
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          Get.toNamed( AppRoute.joinInvites);
                        },
                        child: Container(
                          
                          margin: const EdgeInsets.all(15),
                          height: Utils.iphoneSize(50, height: false),
                          width: MediaQuery.of(Get.context!).size.width / 2.5,
                          decoration: BoxDecoration(
                              boxShadow: [
                              BoxShadow(
                                color: const Color.fromARGB(255, 50, 50, 50).withOpacity(0.5),
                                spreadRadius: 3,
                                blurRadius: 7,
                                offset: Offset(0, 7), // changes position of
                              )
                            ],
                            borderRadius: BorderRadius.circular(11),
                            gradient: reqJoinAgencyContainerBG,
                          ),
                          child: Center(
                            child: Text(
                                style:
                                    TextStyle(color: Colors.white, fontSize: 14),
                                'join invite'.tr),
                          ),
                        ),
                      ),
                    ],
                  ),

                  // Obx(() {
                  //   return  SizedBox(
                  //     height: Get.height/3,
                  //     child: ListView.builder(
                  //       controller: ScrollController(),
                  //       shrinkWrap: true,
                  //       itemCount: controller.meRequests.length,
                  //       itemBuilder: (BuildContext context, int index) {
                  //         return _requestJoinContainer(
                  //             request: controller.meRequests[index]);
                  //       },
                  //     ),
                  //   );
                  // }),

                  // _requestJoinContainer(),
                  // _requestJoinContainer(),
                ],
              ),
            ),
          ));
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
