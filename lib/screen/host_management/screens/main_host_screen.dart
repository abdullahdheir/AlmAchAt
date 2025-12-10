
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import '../../../Model/host.dart';
import '../../../Service/Config/widgets.dart';
import '../../../Service/Router/routes.dart';
import '../../../Service/util.dart';
import '../../../widgets/loading_screen.dart';
import '../../store/widgets/app_bar.dart';
import '../controllers/main_host_controller.dart';
import '../widgets/agency_info.dart';
import '../widgets/host_management_banner.dart';
import 'package:intl/intl.dart' as intl;

class MainHostScreen extends GetView<MainHostController> {
  const MainHostScreen({Key? key}) : super(key: key);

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
                    agency: controller.agency.value,
                    controller: controller,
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
                            child: Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 15.0,
                                  ),
                                  child:   Container(
                                    decoration: BoxDecoration(
                                        image: DecorationImage(
                                          image: AssetImage('assets/images/host.gif'),
                                          fit: BoxFit.cover,
                                        ),
                                        borderRadius: BorderRadius.circular(15)
                                    ),
                                    width: Get.width,
                                    height: 150,
                                  ),

                                ),
                                const SizedBox(height: 10),
                                Directionality(
                                  textDirection: TextDirection.rtl,
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: [
                                      inviteHost(),
                                      showOrders(),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    color:
                                        const Color.fromRGBO(231, 244, 255, 1),
                                  ),
                                  child: Column(
                                    children: [
                                      Container(
                                        height:
                                            Utils.iphoneSize(46, height: true),
                                        decoration: BoxDecoration(
                                          color: const Color.fromRGBO(
                                              25, 163, 247, 1),
                                          borderRadius:
                                              BorderRadius.circular(10),
                                        ),
                                        child: Center(
                                          child: Text(
                                            'hosts performance'.tr,
                                            style: const TextStyle(
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                      ),
                                      SizedBox(
                                        width:
                                            MediaQuery.of(context).size.width,
                                        child: showHostsRecords(),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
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

  inviteHost() {
    return InkWell(
      onTap: () {
        Get.toNamed(AppRoute.InviteHost);
      },
      child: Container(
        width: Utils.iphoneSize(
          190,
          height: false,
        ),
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
    );
  }

  showOrders() {
    return InkWell(
      onTap: () {
        Get.toNamed(AppRoute.ShowOrders);
      },
      child: Container(
        width: Utils.iphoneSize(
          190,
          height: false,
        ),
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
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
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
    );
  }

  showHostsRecords() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _textBox('user data'.tr),
            _textBox('hours'.tr),
            _textBox('days'.tr),
            _textBox('diamonds'.tr)
          ],
        ),
        Container(
          width: MediaQuery.of(Get.context!).size.width,
          height: Get.height / 2.2,
          decoration: BoxDecoration(
            color: const Color.fromRGBO(57, 145, 255, 1.0),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 18),
            child: controller.loadingHosts
                ? const Center(
                    child: CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  ))
                : listHostsRecords(),
          ),
        )
      ],
    );
  }

  listHostsRecords() {
    return SmartRefresher(
      controller: controller.refreshController.value,
      enablePullUp: true,
      enablePullDown: true,
      onLoading: controller.getHostsRecordsPagination,
      onRefresh: () async {
        controller.pageNumber.value = 1;
        controller.loadingHosts = true;
        controller.getHostsRecordsPagination();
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
            body = Text(style: text_style_page_title_smale, 'error loading'.tr);
          } else if (mode == LoadStatus.noMore) {
            body = Text(
                style: text_style_page_title_smale, 'no more transactions'.tr);
          } else {
            body = Text(style: text_style_page_title_smale, 'error'.tr);
          }
          return Padding(
            padding: const EdgeInsets.only(bottom: 0, top: 20),
            child: Center(child: body),
          );
        },
      ),
      child: !controller.loadingHosts && controller.hosts.isEmpty
          ? Center(
              child: Text('no transaction yet'.tr),
            )
          : SingleChildScrollView(
              child: ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: controller.hosts.length,
                itemBuilder: (context, index) {
                  final host = controller.hosts[index];
                  return _item(context, host);
                },
              ),
            ),
    );
  }

  _item(BuildContext context, Host host) {
    return Container(
      margin: const EdgeInsets.only(
        bottom: 15,
      ),
      height: Utils.iphoneSize(
        64,
        height: true,
      ),
      decoration: BoxDecoration(
        color: const Color(
          0xffF2FBFF,
        ),
        borderRadius: BorderRadius.circular(
          7,
        ),
      ),
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            SizedBox(
              width: MediaQuery.of(context).size.width * 2 / 5 - 5,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text(
                    '${host.user?.firstName} ${host.user?.lastName}',
                    style: const TextStyle(
                      color: Color(
                        0xff505050,
                      ),
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'ID: ${host.user?.uID}',
                    style: const TextStyle(
                      color: Color(
                        0xff505050,
                      ),
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              width: MediaQuery.of(context).size.width / 5 - 5,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '${host.hours?.toStringAsFixed(2) ?? 0}',
                    style: const TextStyle(
                      color: Color(
                        0xff505050,
                      ),
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: 2,
              height: 30,
              color: const Color(
                0xffCCD9FB,
              ),
            ),
            SizedBox(
              width: MediaQuery.of(context).size.width / 5 - 5,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '${host.days}',
                    style: const TextStyle(
                      color: Color(
                        0xff505050,
                      ),
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: 2,
              height: 30,
              color: const Color(
                0xffCCD9FB,
              ),
            ),
            SizedBox(
              width: MediaQuery.of(context).size.width / 5 - 5,
              child: Center(
                child: Text(
                  intl.NumberFormat.compactCurrency(
                          decimalDigits: 2, symbol: '')
                      .format(host.user?.diamonds),
                  style: const TextStyle(
                    color: Color(
                      0xff505050,
                    ),
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  _textBox(String text) {
    return Container(
      padding: const EdgeInsets.all(
        10,
      ),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: Utils.iphoneSize(
            10,
            height: false,
          ),
        ),
        height: Utils.iphoneSize(
          40,
          height: true,
        ),
        decoration: BoxDecoration(
          color: const Color.fromRGBO(
            222,
            234,
            255,
            1,
          ),
          borderRadius: BorderRadius.circular(
            7,
          ),
        ),
        child: Center(
          child: FittedBox(
            child: Text(
              text,
              style: const TextStyle(
                color: Color.fromRGBO(
                  136,
                  136,
                  136,
                  1,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
