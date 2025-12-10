import 'package:alma_chat/screen/host_management/controllers/show_orders_controller.dart';
import 'package:alma_chat/screen/host_management/widgets/agency_info.dart';
import 'package:alma_chat/screen/host_management/widgets/order_item.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../Service/util.dart';
import '../../../widgets/loading_screen.dart';
import '../../store/widgets/app_bar.dart';
import '../widgets/host_management_banner.dart';

class ShowOrdersScreen extends GetView<ShowOrdersController> {
  const ShowOrdersScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.loading.value
          ? Scaffold(
              body: LoadingScreen(
                message: 'loading...'.tr,
                messageColor: Colors.black87,
                backGroundColor: Colors.transparent,
              ),
            )
          : Scaffold(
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
                          Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 15.0),
                            child: SizedBox(
                              width: MediaQuery.of(context).size.width,
                              child: Column(
                                children: [
                                  Container(
                                    // width: Utils.iphoneSize(
                                    //   190,
                                    //   height: false,
                                    // ),
                                    height: Utils.iphoneSize(
                                      46,
                                      height: true,
                                    ),
                                    decoration: BoxDecoration(
                                      color: const Color(
                                        0xFFF58943,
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
                                          'orders list'.tr,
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
                                  controller.requests.isEmpty
                                      ? Image.asset(
                                          'assets/images/no_invite.gif',
                                        )
                                      : const SizedBox(),
                                  controller.requests.isEmpty
                                      ? Text(
                                          'there are no pending orders'.tr,
                                          style: const TextStyle(
                                            color: Color(
                                              0xffB7B7B7,
                                            ),
                                          ),
                                        )
                                      : const SizedBox(),
                                  controller.requests.isNotEmpty
                                      ? ListView.separated(
                                          physics:
                                              const NeverScrollableScrollPhysics(),
                                          shrinkWrap: true,
                                          itemCount: controller.requests.length,
                                          itemBuilder: (context, index) {
                                            return OrderItem(
                                                controller: controller,
                                                request:
                                                    controller.requests[index]);
                                          },
                                          separatorBuilder:
                                              (BuildContext context,
                                                  int index) {
                                            return const SizedBox(
                                              height: 10,
                                            );
                                          },
                                        )
                                      : const SizedBox(),
                                  const SizedBox(
                                    height: 20,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
