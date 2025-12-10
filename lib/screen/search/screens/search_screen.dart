import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/screen/search/controller/search_controller.dart';
import 'package:alma_chat/screen/search/screens/no_search_results_screen.dart';
import 'package:alma_chat/screen/search/widgets/app_bar.dart';
import 'package:alma_chat/screen/search/widgets/search_user_result_item.dart';
import 'package:alma_chat/screen/search/widgets/search_text_field.dart';
import 'package:flutter/material.dart' hide SearchController;
import 'package:get/get.dart';

import '../../../widgets/my_elevated_btn.dart';
import '../widgets/search_room_result_item.dart';

class SearchResultsScreen extends GetView<SearchPageController> {
  const SearchResultsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(() => Scaffold(
              body: SizedBox(
                width: MediaQuery.of(context).size.width,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SearchAppBar(),
                    const SizedBox(
                      height: 12,
                    ),
                    const SearchTextField(),
                    Padding(
                      padding: const EdgeInsets.only(
                        right: 15.0,
                        top: 8,
                        bottom: 8,
                      ),
                      child: Text(
                        'search history'.tr,
                        textAlign: TextAlign.start,
                        style: const TextStyle(
                            fontSize: 15, fontWeight: FontWeight.w900),
                      ),
                    ),
                    Center(
                      child: Wrap(
                        direction: Axis.horizontal,
                        alignment: WrapAlignment.center,
                        runAlignment: WrapAlignment.center,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 5,
                        children: controller.getSearchHistoryList(),
                      ),
                    ),
                    const Divider(
                      color: Color(0XFFE4E4E4),
                      thickness: 1.5,
                      endIndent: 25,
                      indent: 25,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        MyElevatedButton(
                          height: Utils.iphoneSize(30, height: true),
                          borderRadius:
                              const BorderRadius.all(Radius.circular(10)),
                          color: controller.searchInUser.value
                              ? Colors.black54
                              : const Color(0xFFD9D9D9),
                          child: Text('user'.tr),
                          onPressed: () {
                            controller.searchInUser.value = true;
                            if (controller
                                .searchTextFieldController.text.isNotEmpty) {
                              controller.searchById(
                                  uid: controller
                                      .searchTextFieldController.text);
                            }
                          },
                        ),
                        MyElevatedButton(
                          // width: Utils.iphoneSize(70, height: false),
                          height: Utils.iphoneSize(30, height: true),
                          borderRadius:
                              const BorderRadius.all(Radius.circular(10)),
                          color: !controller.searchInUser.value
                              ? Colors.black54
                              : const Color(0xFFD9D9D9),
                          child: Text('room'.tr),
                          onPressed: () {
                            controller.searchInUser.value = false;
                            if (controller
                                .searchTextFieldController.text.isNotEmpty) {
                              controller.searchById(
                                  uid: controller
                                      .searchTextFieldController.text);
                            }
                          },
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    controller.loading.value == 1
                        ? const Center(
                            child: CircularProgressIndicator(),
                          )
                        : controller.searchInUser.value
                            ? controller.searchedUsers.isNotEmpty
                                ? Expanded(
                                    child: ListView.builder(
                                      itemCount:
                                          controller.searchedUsers.length,
                                      itemBuilder: (context, index) {
                                        return SearchUserResultItem(
                                          user: controller.searchedUsers[index],
                                        );
                                      },
                                    ),
                                  )
                                : controller.loading.value == 2 &&
                                        controller.searchedUsers.isEmpty
                                    ? const Expanded(
                                        child: NoSearchResultsScreen())
                                    : const SizedBox()
                            : controller.searchedRooms.isNotEmpty
                                ? Expanded(
                                    child: ListView.builder(
                                      itemCount:
                                          controller.searchedRooms.length,
                                      itemBuilder: (context, index) {
                                        return SearchRoomResultItem(
                                          room: controller.searchedRooms[index],
                                        );
                                      },
                                    ),
                                  )
                                : controller.loading.value == 2 &&
                                        controller.searchedRooms.isEmpty
                                    ? const Expanded(
                                        child: NoSearchResultsScreen())
                                    : const SizedBox(),
                  ],
                ),
              ),
            )
        // :
        //     ? Scaffold(
        //         body: SizedBox(
        //           width: MediaQuery.of(context).size.width,
        //           child: Column(
        //             crossAxisAlignment: CrossAxisAlignment.start,
        //             children: [
        //               const SearchAppBar(),
        //               const SizedBox(
        //                 height: 12,
        //               ),
        //               const SearchTextField(),
        //               Padding(
        //                 padding: const EdgeInsets.only(
        //                   right: 15.0,
        //                   top: 8,
        //                   bottom: 8,
        //                 ),
        //                 child: Text(
        //                   'search history'.tr,
        //                   textAlign: TextAlign.start,
        //                   style: const TextStyle(
        //                       fontSize: 15, fontWeight: FontWeight.w900),
        //                 ),
        //               ),
        //               Center(
        //                 child: Wrap(
        //                   direction: Axis.horizontal,
        //                   alignment: WrapAlignment.center,
        //                   runAlignment: WrapAlignment.center,
        //                   crossAxisAlignment: WrapCrossAlignment.center,
        //                   spacing: 5,
        //                   children: controller.getSearchHistoryList(),
        //                 ),
        //               ),
        //               const Divider(
        //                 color: Color(0XFFE4E4E4),
        //                 thickness: 1.5,
        //                 endIndent: 25,
        //                 indent: 25,
        //               ),
        //
        //             ],
        //           ),
        //         ),
        //       )
        //     :
        //     controller.loading.value == 2 &&
        // controller.searchedUsers.isEmpty
        //     ? const NoSearchResultsScreen(): Scaffold(
        // body: SizedBox(
        // width: MediaQuery.of(context).size.width,
        // child: Column(
        // crossAxisAlignment: CrossAxisAlignment.start,
        // children: [
        // const SearchAppBar(),
        // const SizedBox(
        // height: 12,
        // ),
        // const SearchTextField(),
        // Padding(
        // padding: const EdgeInsets.only(
        // right: 15.0,
        // top: 8,
        // bottom: 8,
        // ),
        // child: Text(
        // 'search history'.tr,
        // textAlign: TextAlign.start,
        // style: const TextStyle(
        // fontSize: 15, fontWeight: FontWeight.w900),
        // ),
        // ),
        // Center(
        // child: Wrap(
        // direction: Axis.horizontal,
        // alignment: WrapAlignment.center,
        // runAlignment: WrapAlignment.center,
        // crossAxisAlignment: WrapCrossAlignment.center,
        // spacing: 5,
        // children: controller.getSearchHistoryList(),
        // ),
        // ),
        // const Divider(
        // color: Color(0XFFE4E4E4),
        // thickness: 1.5,
        // endIndent: 25,
        // indent: 25,
        // ),
        // ],
        // ),
        // ),
        // ),
        );
  }
}
