import 'package:alma_chat/Service/Router/routes.dart';
import 'package:alma_chat/screen/private_messages/inner/screens/chat_screen.dart';
import 'package:alma_chat/screen/private_messages/outer/binding/chats_binding.dart';
import 'package:alma_chat/screen/private_messages/outer/widgets/outer_chat_item.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import '../../../../Service/Config/theme.dart';
import '../../../../Service/Config/widgets.dart';
import '../../../../widgets/loading_screen.dart';
import '../controller/chats_controller.dart';
import '../widgets/outer_app_bar.dart';
import 'no_chats_screen.dart';

class OuterChatsScreen extends GetView<ChatsController> {
  const OuterChatsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    controller.getListChatPagination();
    return Scaffold(
      appBar: outerAppBar(context),
     
    
      body: SizedBox(
        height: Get.height,
        width: Get.width,
        child: Column(
          children: [
            Obx(
              () => Expanded(
                child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    width: Get.width,
                    child: Directionality(
                      textDirection: TextDirection.rtl,
                      child: controller.isLoadingListChats.value
                          ? Center(
                              child: CircularProgressIndicator(
                                color: pink,
                              ),
                            )
                          : SmartRefresher(
                              controller: controller.refreshController.value,
                              enablePullUp: true,
                              enablePullDown: true,
                              onLoading: controller.getListChatPagination,
                              onRefresh: () async {
                                controller.pageNumber.value = 1;
                                controller.isLoadingListChats.value = true;
                                controller.getListChatPagination();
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
                                        'no more chats'.tr);
                                  } else {
                                    body = Text(
                                        style: text_style_page_title_smale,
                                        'error'.tr);
                                  }
                                  return Padding(
                                    padding: const EdgeInsets.only(
                                        bottom: 0, top: 20),
                                    child: Center(child: body),
                                  );
                                },
                              ),
                              child: controller.listChats.isEmpty
                                  ? const NoChatsScreen()
                                  : ListView.builder(
                                      padding:
                                          const EdgeInsets.only(bottom: 10),
                                      shrinkWrap: true,
                                      itemCount: controller.listChats.length,
                                      itemBuilder:
                                          (BuildContext context, int index) {
                                        return InkWell(
                                          onTap: () {
                                            Get.toNamed(AppRoute.INNER_CHAT,
                                                arguments: controller
                                                    .listChats[index]);
                                          },
                                          child: OuterChatItem(
                                              chat:
                                                  controller.listChats[index]!),
                                        );
                                      },
                                    ),
                            ),
                    )),
              ),
            )
          ],
        ),
      ),
    );
  }
}
