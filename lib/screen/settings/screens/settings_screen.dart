import 'package:alma_chat/Service/Router/routes.dart';
import 'package:alma_chat/screen/settings/controller/settings_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../Service/Debug/print.dart';
import '../../../Service/util.dart';
import '../../store/widgets/app_bar.dart';
import '../model/expansion_data.dart';
import '../widgets/container_widget.dart';
import '../widgets/log-out-confirm.dart';
import '../widgets/title_bar.dart';

class SettingsScreen extends GetView<SettingsController> {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        appBar: const PreferredSize(
          preferredSize: Size.fromHeight(
            200,
          ),
          child: AppBarWidget(),
        ),
        body: Column(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.only(
                bottomRight: Radius.circular(
                  20,
                ),
                bottomLeft: Radius.circular(
                  20,
                ),
              ),
              child: Image.asset(
                'assets/images/settings.png',
                fit: BoxFit.cover,
                height: Utils.iphoneSize(
                  258,
                  height: true,
                ),
                width: double.infinity,
              ),
            ),
            Flexible(
              child: ListView(
                children: [
                  TitleBar(
                    'General settings'.tr,
                  ),
                  ContainerWidget(
                    _getLocale(context),
                  ),
                  ContainerWidget(
                    _getVersion(true, context),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                      top: 20,
                    ),
                    child: TitleBar(
                      'Linked accounts'.tr,
                    ),
                  ),
                  GestureDetector(
                    onTap: () async {
                      if (!controller.googleConnected.value) {
                        log('link to google');
                        await controller.linkSocialAccount(
                            socialProvider: 'google');
                      } else {
                        log('unlink to google');
                        await controller.unlinkSocialAccount(
                            socialProvider: 'google');
                      }
                    },
                    child: Obx(
                      () => ContainerWidget(
                        _getGoogleAccount(
                            controller.googleConnected.value, context),
                      ),
                    ),
                  ),
                  // GestureDetector(
                  //   onTap: () async {
                  //     if (!controller.facebookConnected.value) {
                  //       log('facebook link');
                  //       await controller.linkSocialAccount(
                  //           socialProvider: 'facebook');
                  //     } else {
                  //       log('facebook unlink');
                  //       await controller.unlinkSocialAccount(
                  //           socialProvider: 'facebook');
                  //     }
                  //   },
                  //   child: Obx(
                  //     () => ContainerWidget(
                  //       _getFacebookAccount(
                  //           controller.facebookConnected.value, context),
                  //     ),
                  //   ),
                  // ),
                  Padding(
                    padding: const EdgeInsets.only(
                      top: 20,
                    ),
                    child: TitleBar(
                      'Security'.tr,
                    ),
                  ),
                  const SizedBox(
                    height: 8,
                  ),
                  _getExpansionPanel(),
                  Padding(
                    padding: const EdgeInsets.only(
                      top: 20,
                    ),
                    child: TitleBar(
                      'Account'.tr,
                    ),
                  ),
                  InkWell(
                    onTap: () async {
                      await controller.getBlockedUsers();
                      Get.toNamed(AppRoute.BlackList);
                    },
                    child: ContainerWidget(
                      _getAccount(
                        'assets/images/block_list.png',
                        'block list'.tr,
                        const Color.fromRGBO(
                          115,
                          115,
                          115,
                          1,
                        ),
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      Get.dialog(logOutConfirm(controller.appController.user));
                    },
                    child: ContainerWidget(
                      _getAccount(
                        'assets/images/log_out.png',
                        'log out'.tr,
                        const Color.fromRGBO(
                          115,
                          115,
                          115,
                          1,
                        ),
                      ),
                    ),
                  ),
                  // InkWell(
                  //   onTap: () {
                  //     showDialog(
                  //         context: context,
                  //         builder: (context) {
                  //           return AlertDialog(
                  //             title: Text(
                  //               'delete account warning'.tr,
                  //             ),
                  //             content: Text(
                  //               'are you sure you want to delete this account?'
                  //                   .tr,
                  //             ),
                  //             actions: [
                  //               TextButton(
                  //                 onPressed: () {
                  //                   Get.back();
                  //                 },
                  //                 child: Text(
                  //                   'No'.tr,
                  //                   style: const TextStyle(
                  //                     color: Colors.black38,
                  //                   ),
                  //                 ),
                  //               ),
                  //               TextButton(
                  //                 onPressed: () {
                  //                   controller.deleteAccount();
                  //                 },
                  //                 child: Text(
                  //                   'Yes'.tr,
                  //                   style: const TextStyle(
                  //                     color: Colors.red,
                  //                   ),
                  //                 ),
                  //               ),
                  //             ],
                  //           );
                  //         });
                  //   },
                  //   child: ContainerWidget(
                  //     _getAccount(
                  //       'assets/images/trash_bin.png',
                  //       'delete account'.tr,
                  //       const Color.fromRGBO(
                  //         234,
                  //         0,
                  //         0,
                  //         1,
                  //       ),
                  //     ),
                  //   ),
                  // ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  _getLocale(context) {
    return Padding(
      padding: const EdgeInsets.all(6.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Flexible(
            child: FittedBox(
              child: SizedBox(
                width: MediaQuery.of(context).size.width / 3,
                child: Text(
                  'app language'.tr,
                  style: const TextStyle(
                    color: Color.fromRGBO(
                      115,
                      115,
                      115,
                      1,
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(
            width: 15,
          ),
          Container(
            width: Utils.iphoneSize(200, height: false),
            height: Utils.iphoneSize(
              55,
              height: true,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(
                9,
              ),
            ),
            padding: const EdgeInsets.symmetric(
              horizontal: 8,
              vertical: 2,
            ),
            child: DropdownButton<String>(
              isExpanded: true,
              underline: const SizedBox(),
              value: controller.language.value,
              items: [
                DropdownMenuItem(
                  value: 'ar',
                  child: Text(
                    'arabic'.tr,
                  ),
                ),
                DropdownMenuItem(
                  value: 'en',
                  child: Text(
                    'english'.tr,
                  ),
                ),
              ],
              icon: Container(
                decoration: BoxDecoration(
                  color: const Color.fromRGBO(
                    85,
                    149,
                    255,
                    1,
                  ),
                  borderRadius: BorderRadius.circular(
                    8,
                  ),
                ),
                child: const Icon(
                  Icons.arrow_drop_down_sharp,
                  color: Colors.white,
                ),
              ),
              onChanged: (String? value) {
                if (value != null) {
                  controller.changeLocale(value);
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  _getVersion(bool isUpdated, context) {
    return Padding(
      padding: const EdgeInsets.all(6.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Flexible(
            child: FittedBox(
              child: SizedBox(
                width: MediaQuery.of(context).size.width / 3,
                child: Text(
                  'version details'.tr,
                  style: const TextStyle(
                    color: Color.fromRGBO(
                      115,
                      115,
                      115,
                      1,
                    ),
                  ),
                ),
              ),
            ),
          ),
          Container(
            width: 15,
          ),
          Container(
            width: Utils.iphoneSize(240, height: false),
            height: Utils.iphoneSize(
              55,
              height: true,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(
                9,
              ),
            ),
            padding: const EdgeInsets.symmetric(
              horizontal: 8,
              vertical: 2,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    'version'.tr,
                  ),
                ),
                Container(
                  width: Utils.iphoneSize(
                    82,
                    height: false,
                  ),
                  height: Utils.iphoneSize(
                    27,
                    height: true,
                  ),
                  decoration: BoxDecoration(
                    color: isUpdated
                        ? const Color.fromRGBO(
                            30,
                            191,
                            46,
                            1,
                          )
                        : const Color.fromRGBO(
                            212,
                            19,
                            19,
                            1,
                          ),
                    borderRadius: BorderRadius.circular(
                      7,
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(4.0),
                    child: FittedBox(
                      child: Text(
                        !isUpdated ? 'request update'.tr : 'latest update'.tr,
                        style: const TextStyle(
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  _getSwitchWidget(
    String title,
    value,
  ) {
    return Padding(
      padding: const EdgeInsets.all(
        6,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Color.fromRGBO(
                94,
                94,
                94,
                1,
              ),
              fontWeight: FontWeight.bold,
            ),
          ),
          Row(
            children: [
              value.value
                  ? Text(
                      'active'.tr,
                    )
                  : Text(
                      'inactive'.tr,
                    ),
              Switch(
                activeColor: const Color.fromRGBO(
                  85,
                  149,
                  255,
                  1,
                ),
                value: value.value,
                onChanged: (val) {
                  value.value = val;
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  _getGoogleAccount(bool isLinked, context) {
    return Padding(
      padding: const EdgeInsets.all(
        6,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            width: MediaQuery.of(context).size.width * 2 / 3,
            child: Row(
              children: [
                Image.asset(
                  "assets/images/google.png",
                  width: 25,
                ),
                const SizedBox(
                  width: 4,
                ),
                Expanded(
                  child: Text(
                    'link with google'.tr,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: Utils.iphoneSize(
              70,
              height: false,
            ),
            height: Utils.iphoneSize(
              27,
              height: true,
            ),
            decoration: BoxDecoration(
              color: isLinked
                  ? const Color.fromRGBO(
                      30,
                      191,
                      46,
                      1,
                    )
                  : const Color.fromRGBO(
                      212,
                      19,
                      19,
                      1,
                    ),
              borderRadius: BorderRadius.circular(
                9,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(5.0),
              child: FittedBox(
                child: Text(
                  isLinked ? 'linked'.tr : 'link now'.tr,
                  style: const TextStyle(
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  _getFacebookAccount(bool isLinked, context) {
    return Padding(
      padding: const EdgeInsets.all(
        6,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            width: MediaQuery.of(context).size.width * 2 / 3,
            child: Row(
              children: [
                Image.asset(
                  "assets/images/facebook.png",
                  width: 25,
                ),
                const SizedBox(
                  width: 4,
                ),
                Expanded(
                  child: Text(
                    'link with facebook'.tr,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: Utils.iphoneSize(
              70,
              height: false,
            ),
            height: Utils.iphoneSize(
              27,
              height: true,
            ),
            decoration: BoxDecoration(
              color: isLinked
                  ? const Color.fromRGBO(
                      30,
                      191,
                      46,
                      1,
                    )
                  : const Color.fromRGBO(
                      212,
                      19,
                      19,
                      1,
                    ),
              borderRadius: BorderRadius.circular(
                9,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(5.0),
              child: FittedBox(
                child: Text(
                  isLinked ? 'linked'.tr : 'link now'.tr,
                  style: const TextStyle(
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  _getAccount(
    String path,
    String title,
    Color textColor,
  ) {
    return Padding(
      padding: const EdgeInsets.all(
        6,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Image.asset(
            path,
          ),
          const SizedBox(
            width: 4,
          ),
          Text(
            title.tr,
            style: TextStyle(
              color: textColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  _getExpansionPanel() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: ExpansionPanelList(
          expansionCallback: (index, isExpanded) {
            controller.expansionItems[index].isExpanded.value = !isExpanded;
          },
          children: controller.expansionItems
              .map<ExpansionPanel>((ExpansionData item) {
            return ExpansionPanel(
              canTapOnHeader: true,
              backgroundColor: const Color.fromRGBO(
                234,
                234,
                234,
                1,
              ),
              headerBuilder: ((context, isExpanded) {
                return item.main;
              }),
              body: item.body,
              isExpanded: item.isExpanded.value,
            );
          }).toList()),
    );
  }
}
