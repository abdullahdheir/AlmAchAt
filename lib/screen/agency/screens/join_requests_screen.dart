import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../Model/request.dart';
import '../../../Service/util.dart';
import '../../../widgets/my_image.dart';
import '../controller/agency_controller.dart';
import '../style.dart';
import '../widgets/id_number.dart';

class JoinRequestsScreen extends GetView<AgencyController> {
  const JoinRequestsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    controller.getMyRequests();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(
            style: TextStyle(
              color: Color.fromRGBO(0, 205, 172, 1),
            ),
            'join requests'.tr),
        leading: BackButton(
          color: Color.fromRGBO(0, 205, 172, 1),
        ),
      ),
      body: Obx(() {
        return controller.meRequests.isNotEmpty
            ? ListView.builder(
                padding: EdgeInsets.only(top: 40),
                controller: ScrollController(),
                shrinkWrap: true,
                itemCount: controller.meRequests.length,
                itemBuilder: (BuildContext context, int index) {
                  return _requestJoinContainer(
                      request: controller.meRequests[index]);
                },
              )
            : Center(
                child: Text(
                    style: TextStyle(
                      color: Color.fromRGBO(0, 205, 172, 1),
                    ),
                    'no join requests'.tr),
              );
      }),
    );
  }

  _requestJoinContainer({required Request? request}) {
    return Container(
      height: Utils.iphoneSize(480, height: true),
      margin: const EdgeInsets.only(left: 15, right: 15, bottom: 15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(19),
        color: const Color.fromRGBO(239, 239, 239, 1),
      ),
      child: Column(
        children: [
          const SizedBox(
            height: 15,
          ),
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                    width: 5, color: const Color.fromRGBO(116, 224, 205, 1)),
                image: DecorationImage(
                  fit: BoxFit.cover,
                  image: MyImage(
                    path: request!.agency?.profile,
                    defaultPath: 'assets/homecats/default-profile-agency.gif',
                  ).myImageProvider(),
                )),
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
                  height: Utils.iphoneSize(65, height: true),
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
                              '${request?.agency?.uid}',
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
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
                  height: Utils.iphoneSize(65, height: true),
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
                        color: Colors.pink,
                        label: "اسم الوكالة",
                        labelen: "Agency Name",
                      ),
                      Expanded(
                        child: SizedBox(
                          height: Utils.iphoneSize(51, height: true),
                          child: Center(
                            child: Text(
                              textAlign: TextAlign.start,
                              style: numberReqJoin,
                              '${request?.agency?.nameAr}',
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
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
                  height: Utils.iphoneSize(65, height: true),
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
                        color: Colors.amber,
                        label: "حالة الطلب",
                        labelen: "Request Status",
                      ),
                      Expanded(
                        child: SizedBox(
                          height: Utils.iphoneSize(51, height: true),
                          child: Center(
                            child: Text(
                              textAlign: TextAlign.start,
                              style: numberReqJoin,
                              '${request.status?.tr}',
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(
            height: 10,
          ),
        ],
      ),
    );
  }
}
