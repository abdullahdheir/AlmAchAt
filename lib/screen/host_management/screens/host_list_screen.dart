import 'package:alma_chat/Service/Config/widgets.dart';
import 'package:alma_chat/Service/Debug/print.dart';
import 'package:alma_chat/screen/host_management/controllers/hosts_list_controller.dart';
import 'package:alma_chat/screen/host_management/widgets/agency_info.dart';
import 'package:alma_chat/screen/host_management/widgets/confirm_remove_guest.dart';
import 'package:alma_chat/screen/host_management/widgets/guest_activity_details.dart';
import 'package:alma_chat/widgets/loading_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import '../../../Service/util.dart';
import '../../store/widgets/app_bar.dart';
import '../widgets/profile_image_with_gender.dart';

class HostListScreen extends GetView<HostsListController> {
  const HostListScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(() => controller.loading.value
        ? Scaffold(
            body: LoadingScreen(
            message: 'loading...'.tr,
            messageColor: Colors.black87,
            backGroundColor: Colors.transparent,
          ))
        : Scaffold(
            appBar: const PreferredSize(
              preferredSize: Size.fromHeight(200),
              child: AppBarWidget(),
            ),
            body: Column(
              children: [
                AgencyInfo(
                  agency: controller.agency.value,
                  controller: controller,
                ),
                const SizedBox(
                  height: 10,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 15.0,
                  ),
                  child: Container(
                    height: Utils.iphoneSize(
                      47,
                      height: true,
                    ),
                    decoration: BoxDecoration(
                      color: const Color.fromRGBO(
                        25,
                        163,
                        247,
                        1,
                      ),
                      borderRadius: BorderRadius.circular(
                        10,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        'hosts list'.tr,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 15.0,
                  ),
                  child: Directionality(
                    textDirection: TextDirection.rtl,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        InkWell(
                          onTap: () {
                            controller.selectedIndex.value = 0;
                            controller.fetchHosts();
                          },
                          child: Container(
                            width: Utils.iphoneSize(
                              122,
                              height: false,
                            ),
                            height: Utils.iphoneSize(
                              33,
                              height: true,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(
                                9,
                              ),
                              color: Color(
                                controller.selectedIndex.value == 0
                                    ? 0xffC55D76
                                    : 0xffD9DFE3,
                              ),
                            ),
                            child: Center(
                              child: Text(
                                'active'.tr,
                                style: TextStyle(
                                  color: controller.selectedIndex.value == 0
                                      ? Colors.white
                                      : const Color(0xff838383),
                                ),
                              ),
                            ),
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            controller.selectedIndex.value = 1;
                            controller.fetchHosts();
                          },
                          child: Container(
                            width: Utils.iphoneSize(
                              122,
                              height: false,
                            ),
                            height: Utils.iphoneSize(
                              33,
                              height: true,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(
                                9,
                              ),
                              color: Color(
                                controller.selectedIndex.value == 1
                                    ? 0xffC55D76
                                    : 0xffD9DFE3,
                              ),
                            ),
                            child: Center(
                              child: Text(
                                'new'.tr,
                                style: TextStyle(
                                  color: controller.selectedIndex.value == 1
                                      ? Colors.white
                                      : const Color(0xff838383),
                                ),
                              ),
                            ),
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            controller.selectedIndex.value = 2;
                            controller.fetchHosts();
                          },
                          child: Container(
                            width: Utils.iphoneSize(
                              122,
                              height: false,
                            ),
                            height: Utils.iphoneSize(
                              33,
                              height: true,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(
                                9,
                              ),
                              color: Color(
                                controller.selectedIndex.value == 2
                                    ? 0xffC55D76
                                    : 0xffD9DFE3,
                              ),
                            ),
                            child: Center(
                              child: Text(
                                'all'.tr,
                                style: TextStyle(
                                  color: controller.selectedIndex.value == 2
                                      ? Colors.white
                                      : const Color(0xff838383),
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
                  height: 5,
                ),
                const Divider(
                  thickness: 1.5,
                  indent: 15,
                  endIndent: 15,
                ),
                Expanded(
                  child: SmartRefresher(
                    controller: controller.refreshController.value,
                    enablePullUp: true,
                    enablePullDown: true,
                    onLoading: controller.fetchHosts,
                    onRefresh: () {
                      controller.page.value = 1;
                      controller.fetchHosts();
                    },
                    footer: CustomFooter(
                      builder: (context, mode) {
                        Widget body;
                        if (mode == LoadStatus.loading) {
                          body = Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: LoadingScreen(
                              backGroundColor: Colors.transparent,
                              messageColor: Colors.black38,
                              message: 'loading'.tr,
                            ),
                          );
                        } else if (mode == LoadStatus.failed) {
                          body = Text(
                              style: text_style_page_title_smale,
                              'error loading'.tr);
                        } else if (mode == LoadStatus.noMore) {
                          body = Text(
                              style: text_style_page_title_smale,
                              'no more transactions'.tr);
                        } else {
                          body = Text(
                              style: text_style_page_title_smale, 'error'.tr);
                        }
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 0, top: 20),
                          child: Center(child: body),
                        );
                      },
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 18.0),
                      child: SingleChildScrollView(
                        child: ListView.separated(
                          physics: const NeverScrollableScrollPhysics(),
                          scrollDirection: Axis.vertical,
                          shrinkWrap: true,
                          itemBuilder: (context, index) {
                            var item = controller.users[index];
                            return Container(
                              padding: EdgeInsets.only(
                                left: Utils.iphoneSize(
                                  10,
                                  height: false,
                                ),
                              ),
                              width: Utils.iphoneSize(
                                390,
                                height: false,
                              ),
                              height: Utils.iphoneSize(
                                95,
                                height: true,
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(
                                  9,
                                ),
                                color: index % 2 == 0
                                    ? const Color(
                                        0xffF4F4F4,
                                      )
                                    : const Color(
                                        0xffF4F4F4,
                                      ).withOpacity(
                                        0.45,
                                      ),
                              ),
                              child: Directionality(
                                textDirection: TextDirection.rtl,
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    Expanded(
                                      child: InkWell(
                                        onTap: () {
                                          controller.fetchHostDetails(item.id);

                                          Get.dialog(HostActivity(user: item));
                                        },
                                        child: Row(
                                          children: [
                                            SizedBox(
                                              width: MediaQuery.of(context)
                                                      .size
                                                      .width /
                                                  5,
                                              child: Center(
                                                child: Transform.scale(
                                                  scale: 0.7,
                                                  child: ProfileImageWithGender(
                                                      size: 90, user: item),
                                                ),
                                              ),
                                            ),
                                            Expanded(
                                              child: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    '${item.firstName} ${item.lastName}',
                                                    style: const TextStyle(
                                                      color: Color(
                                                        0xff595959,
                                                      ),
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    height: Utils.iphoneSize(4,
                                                        height: true),
                                                  ),
                                                  Text(
                                                    'iD :${item.uID}',
                                                    style: const TextStyle(
                                                      color: Color(
                                                        0xff595959,
                                                      ),
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width:
                                          MediaQuery.of(context).size.width / 5,
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          InkWell(
                                            onTap: () async {
                                              await Get.dialog(
                                                  confirmRemoveGuest(
                                                item,
                                              ));
                                            },
                                            child: Container(
                                              width: Utils.iphoneSize(
                                                84,
                                                height: false,
                                              ),
                                              height: Utils.iphoneSize(
                                                32,
                                                height: true,
                                              ),
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius:
                                                    BorderRadius.circular(
                                                  6,
                                                ),
                                              ),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceEvenly,
                                                children: [
                                                  Flexible(
                                                    child: FittedBox(
                                                      child: Text(
                                                        'remove host'.tr,
                                                        style: const TextStyle(
                                                            color: Color(
                                                              0xff595959,
                                                            ),
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            fontSize: 9),
                                                      ),
                                                    ),
                                                  ),
                                                  Image.asset(
                                                    'assets/images/error.png',
                                                    width: 10,
                                                    height: 10,
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            height: Utils.iphoneSize(4,
                                                height: true),
                                          ),
                                          Text(
                                            item.joinAgencyDate != null
                                                ? controller.formatDate(
                                                    item.joinAgencyDate!)
                                                : '',
                                            style: const TextStyle(
                                                color: Color(
                                                  0xff595959,
                                                ),
                                                fontWeight: FontWeight.w500,
                                                fontSize: 12),
                                          )
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                          separatorBuilder: (context, index) {
                            return const SizedBox(
                              height: 5,
                            );
                          },
                          itemCount: controller.users.length,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ));
  }
}
