import 'package:alma_chat/Model/user.dart';
import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/screen/host_management/controllers/hosts_list_controller.dart';
import 'package:alma_chat/widgets/curved_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart' as intl;
import '../../../Service/host_date_formatter.dart';
import '../../../app_controller.dart';
import '../../user_profile/profile/binding/visit_profile_binding.dart';
import '../../user_profile/profile/screens/visit_user.dart';
import '../style.dart';
import '../widgets/profile_image_with_gender.dart';

class HostActivity extends GetView<HostsListController> {
  double height = Utils.iphoneSize(333, height: false);
  double width = Utils.iphoneSize(274, height: false);
  final User user;
  HostActivity({super.key, required this.user});
  @override
  Widget build(BuildContext context) {
    return GetBuilder<HostsListController>(builder: (controller) {
      final host = controller.host;
      return Directionality(
        textDirection: TextDirection.rtl,
        child: Stack(
          children: [
            Center(
              child: Directionality(
                textDirection: TextDirection.rtl,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ProfileImageWithGender(size: 90, user: user),
                    ClipPath(
                      clipper: ArcClipper(),
                      child: Container(
                        height: height,
                        width: width,
                        decoration: const BoxDecoration(
                          color: Color.fromRGBO(241, 247, 255, 1),
                          borderRadius: BorderRadius.only(
                              bottomLeft: Radius.circular(60.0),
                              bottomRight: Radius.circular(60.0)),
                          boxShadow: [
                            BoxShadow(
                              color: Color.fromRGBO(98, 181, 255, 1),
                              blurRadius: 4,
                              offset: Offset(0, 3),
                            ),
                          ],
                        ),
                        child: controller.loadingDetails
                            ? const Center(
                                child: CircularProgressIndicator(),
                              )
                            : Container(
                                padding: EdgeInsets.only(
                                  top: height / 7.65,
                                  bottom: height / 14,
                                  left: width / 20.4,
                                  right: width / 20.4,
                                ),
                                child: Material(
                                  color: Colors.transparent,
                                  child: Column(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      FittedBox(
                                          child: Text(
                                              style: guestName,
                                              Utils.fullName(
                                                  user: host?.user!))),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text(
                                              style: guestName.copyWith(
                                                  fontSize: 12),
                                              'iD: ${host?.user?.uID}'),
                                          const SizedBox(
                                            width: 5,
                                          ),
                                          Utils.copyId(
                                            text: host?.user?.uID.toString(),
                                            child: Image(
                                                color: gray,
                                                image: const AssetImage(
                                                    'assets/homecats/copy.png')),
                                          ),
                                        ],
                                      ),
                                      Center(
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 10, vertical: 5),
                                          decoration: BoxDecoration(
                                              color:
                                                  host?.user?.status == 'online'
                                                      ? Colors.green
                                                      : Colors.red,
                                              borderRadius:
                                                  BorderRadius.circular(10)),
                                          child: Text(
                                              '${host?.user?.status}'.tr,
                                              style: const TextStyle(
                                                  color: Colors.white)),
                                        ),
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceEvenly,
                                        children: [
                                          _hours(host?.hours),
                                          _workingTime(
                                              name: 'days'.tr,
                                              value: host?.days),
                                          _workingTime(
                                              name: 'diamonds'.tr,
                                              value: host?.user?.diamonds),
                                        ],
                                      ),
                                      Container(
                                        height:
                                            Utils.iphoneSize(24, height: false),
                                        width: MediaQuery.of(Get.context!)
                                            .size
                                            .width,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(10),
                                          color: const Color.fromRGBO(
                                              250, 93, 131, 1),
                                        ),
                                        child: Center(
                                          child: FittedBox(
                                            child: Text(
                                              textDirection: Get.locale ==
                                                      const Locale('ar')
                                                  ? TextDirection.rtl
                                                  : TextDirection.ltr,
                                              style: timeTextContainer.copyWith(
                                                  fontSize: 14),
                                              HostDateFormatter(DateTime.now())
                                                  .getRemainingDays(),
                                            ),
                                          ),
                                        ),
                                      ),
                                      InkWell(
                                          onTap: () {
                                            AppController appController =
                                                Get.find<AppController>();
                                            if (appController.user?.id !=
                                                host?.user?.id) {
                                              Get.off(() => const VisitUser(),
                                                  binding:
                                                      VisitProfileBinding(),
                                                  arguments: host?.user?.id);
                                            }
                                          },
                                          child: Container(
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    const BorderRadius.all(
                                                        Radius.circular(20)),
                                                border: Border.all(width: 1),
                                              ),
                                              padding: const EdgeInsets.all(5),
                                              child: Text(
                                                'visit profile'.tr,
                                              ))),
                                      SizedBox(
                                        height:
                                            Utils.iphoneSize(10, height: true),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Align(
              alignment: Alignment.center,
              child: GestureDetector(
                onTap: () {
                  if(host?.user == null) return;
                  Clipboard.setData(
                      ClipboardData(text: host?.user?.uID.toString()??''));
                  Utils.openSnackBar(
                      title: 'copied'.tr,
                      message: host?.user?.uID.toString() ?? '');
                },
                child: Material(
                  color: Colors.transparent,
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      // GuestWorking(working: host.ifWork == 1),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    });
  }
}

_hours(double? value) {
  return Column(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: const Color.fromRGBO(136, 198, 254, 1),
        ),
        child: Text(
          style: timeTextContainer,
          'hours'.tr,
        ),
      ),
      const SizedBox(
        height: 5,
      ),
      Center(
        child: Text(
          style: timeValue,
          value?.toStringAsFixed(2) ?? '',
        ),
      ),
    ],
  );
}

_workingTime({required String name, int? value}) {
  return Column(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: const Color.fromRGBO(136, 198, 254, 1),
        ),
        child: Text(
          style: timeTextContainer,
          name,
        ),
      ),
      const SizedBox(
        height: 5,
      ),
      Center(
        child: Text(
          style: timeValue,
          intl.NumberFormat.compactCurrency(decimalDigits: 2, symbol: '')
              .format(value),
        ),
      ),
    ],
  );
}
