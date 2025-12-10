import 'package:alma_chat/screen/host_management/controllers/invite_host_controller.dart';
import 'package:alma_chat/screen/host_management/widgets/agency_info.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../Service/util.dart';
import '../../store/widgets/app_bar.dart';
import '../widgets/host_management_banner.dart';

class InviteHostScreen extends GetView<InviteHostController> {
  const InviteHostScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(200),
        child: AppBarWidget(),
      ),
      body: Column(
        children: [
          AgencyInfo(
            agency: controller.mainController.agency.value,
            controller: controller.mainController,
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const HostManagementBanner(),
                  const SizedBox(
                    height: 10,
                  ),
                  SizedBox(
                    width: MediaQuery.of(context).size.width,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15.0),
                      child: Column(
                        children: [
                          Image.asset(
                            'assets/images/host_banner.png',
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          Container(
                            height: Utils.iphoneSize(
                              46,
                              height: true,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(
                                0xFF4CCB59,
                              ),
                              borderRadius: BorderRadius.circular(
                                10,
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Text(
                                  'invite host'.tr,
                                  style: const TextStyle(
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(
                            height: 30,
                          ),
                          Container(
                            height: Utils.iphoneSize(
                              38,
                              height: true,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(
                                0xFF5D7AFA,
                              ),
                              borderRadius: BorderRadius.circular(
                                10,
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Text(
                                  'enter the user\'s id'.tr,
                                  style: const TextStyle(
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          Container(
                            height: Utils.iphoneSize(
                              47,
                              height: true,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(
                                0xFF5D7AFA,
                              ),
                              borderRadius: BorderRadius.circular(
                                10,
                              ),
                            ),
                            child: Directionality(
                              textDirection: TextDirection.rtl,
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  const SizedBox(
                                    width: 5,
                                  ),
                                  const Text(
                                    'ID',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 10,
                                    ),
                                  ),
                                  const SizedBox(
                                    width: 2,
                                  ),
                                  Container(
                                    width: Utils.iphoneSize(
                                      350,
                                      height: false,
                                    ),
                                    decoration: BoxDecoration(
                                        color: const Color(
                                          0xfff1f1f1,
                                        ),
                                        borderRadius:
                                            BorderRadius.circular(10)),
                                    child: TextField(
                                      controller: controller.uidController,
                                      inputFormatters: [
                                        FilteringTextInputFormatter.digitsOnly,
                                      ],
                                      cursorColor: const Color(
                                        0xFF5D7AFA,
                                      ),
                                      decoration: InputDecoration(
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                          borderSide: const BorderSide(
                                            color: Color(
                                              0xFF5D7AFA,
                                            ),
                                          ),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                          borderSide: const BorderSide(
                                            color: Color(
                                              0xFF5D7AFA,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Obx(
                                () => Checkbox(
                                  value: controller.checked.value,
                                  onChanged: (v) {
                                    controller.checked.value = v!;
                                  },
                                ),
                              ),
                              Text(
                                'Are you sure of the number above'.tr,
                                style: const TextStyle(
                                  fontSize: 10,
                                  color: Color(
                                    0xff535353,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          InkWell(
                            onTap: () async {
                              if (controller.checked.value &&
                                  controller.uidController.text.isNotEmpty) {
                                await controller.sendInvitation();
                              } else {
                                Utils.openSnackBar(
                                    message:
                                        'You need to check the box & enter the uid'
                                            .tr);
                              }
                            },
                            child: Container(
                              height: Utils.iphoneSize(
                                38,
                                height: true,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(
                                  0xFF5D7AFA,
                                ),
                                borderRadius: BorderRadius.circular(
                                  10,
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  Text(
                                    'send invitation'.tr,
                                    style: const TextStyle(
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(
                                Icons.question_mark_outlined,
                                size: 15,
                              ),
                              Flexible(
                                child: FittedBox(
                                  child: Text(
                                    'when the user confirms the invitation he will join your agency'
                                        .tr,
                                    style: const TextStyle(
                                      color: Color(0xff535353),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
