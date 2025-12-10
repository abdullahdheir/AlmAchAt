import 'package:alma_chat/screen/agency/controller/agency_controller.dart';
import 'package:alma_chat/widgets/my_elevated_btn.dart';
import 'package:alma_chat/widgets/my_text_field.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../Service/util.dart';
import '../screens/agency_details.dart';
import '../style.dart';

class AgencySearchBar extends GetView<AgencyController> {
  const AgencySearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: Utils.iphoneSize(270, height: false),
      child: Stack(
        children: [
          Container(
            height: Utils.iphoneSize(169, height: false),
            width: MediaQuery.of(Get.context!).size.width,
            decoration: BoxDecoration(
              gradient: searchAgencyContainerBG,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Center(
                child: Container(
                  height: Utils.iphoneSize(60, height: false),
                  width: MediaQuery.of(Get.context!).size.width,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: whiteSearchBar,
                    boxShadow: const [
                      BoxShadow(
                          offset: Offset(0, 4),
                          color: Color.fromRGBO(0, 0, 0, 0.14)),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Text(
                            textAlign: TextAlign.start,
                            style: idSearchText,
                            'ID'),
                        const Image(
                            image: AssetImage(
                                'assets/homecats/search-agency.png')),
                        Expanded(
                          child: Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 10),
                            child: MyTextField(
                              cont: controller.agencyNumberTextEditing,
                              height: Utils.iphoneSize(38, height: true),
                              textInputType: TextInputType.number,
                              hint: 'enter agency id number'.tr,
                            ),
                          ),
                        ),
                        MyElevatedButton(
                          onPressed: () async {
                            if (await controller.validateSearch()) {
                              agencyDetails(
                                  agency: controller.searchedAgency.value,
                                  inAgency: controller.userInAgency.value,
                                  fromSearch: true);
                            }
                          },
                          borderRadius: BorderRadius.circular(11),
                          gradient: searchAgencyButton,
                          height: Utils.iphoneSize(38, height: true),
                          child: Text('search agency'.tr),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: Utils.iphoneSize(140, height: false),
              margin: EdgeInsets.symmetric(
                horizontal: Utils.iphoneSize(
                  15,
                  height: false,
                ),
              ),
              width: MediaQuery.of(Get.context!).size.width,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(
                  11,
                ),
                gradient: joinAgencyContainerBG,
              ),
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(
                    15,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Image(
                        width: Utils.iphoneSize(70, height: false),
                        image: const AssetImage(
                          'assets/homecats/agency-icon.gif',
                        ),
                      ),
                      SizedBox(
                        width: Utils.iphoneSize(
                          30,
                          height: false,
                        ),
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            style: joinAgencyTextArabic,
                            'الإنضمام للوكالات',
                          ),
                          Text(
                            style: joinAgencyTextEnglish,
                            'Joining agencies',
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
