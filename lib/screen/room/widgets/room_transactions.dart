import 'package:alma_chat/screen/room/controller/room_transaction_controller.dart';
import 'package:alma_chat/widgets/my_image.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import '../../../Service/Config/widgets.dart';
import '../../../Service/util.dart';
import '../../../widgets/loading_screen.dart';
import '../../../widgets/profile_image_with_gif_fram.dart';
import 'user_badges.dart';
import 'package:intl/intl.dart' as intl;

class RoomTransaction extends GetView<RoomTransactionController> {
  const RoomTransaction({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: Get.width / 4,
          height: Utils.iphoneSize(10, height: true),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30), color: Colors.white24),
        ),
        Row(
          children: [
            const SizedBox(
              width: 10,
            ),
            _button(context, 'day'),
            const SizedBox(
              width: 10,
            ),
            _button(context, 'week')
          ],
        ),
        const SizedBox(
          height: 5,
        ),
        Obx(() => controller.loading
            ? const Center(
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              )
            : Column(
                children: [
                  controller.transactions.isNotEmpty
                      ? Center(
                          child: Column(children: [
                            Container(
                              height: Utils.iphoneSize(100, height: false),
                              width: Utils.iphoneSize(100, height: false),
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  image: DecorationImage(
                                      image: MyImage(
                                        path: controller.transactions[0].donor
                                            ?.profileImage,
                                      ).myImageProvider(),
                                      fit: BoxFit.cover)),
                            ),
                            SizedBox(
                              height: Utils.iphoneSize(10, height: true),
                            ),
                            Text(
                                Utils.fullName(
                                    user: controller.transactions[0].donor),
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold))
                          ]),
                        )
                      : const SizedBox(),
                  SizedBox(
                    height: Utils.iphoneSize(10, height: true),
                  ),
                  SizedBox(
                    height: Get.height / 1.4,
                    child: listTransactionsRefresher(),
                  ),
                ],
              )),
      ],
    );
  }

  listTransactionsRefresher() {
    return SmartRefresher(
      controller: controller.refreshController.value,
      enablePullUp: true,
      enablePullDown: true,
      onLoading: controller.fetchTransactionPaginate,
      onRefresh: () async {
        controller.pageNumber.value = 1;
        controller.loading = true;
        controller.fetchTransactionPaginate();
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
                style:
                    text_style_page_title_smale.copyWith(color: Colors.white70),
                'error loading'.tr);
          } else if (mode == LoadStatus.noMore) {
            body = Text(
                style:
                    text_style_page_title_smale.copyWith(color: Colors.white70),
                'no more transactions'.tr);
          } else {
            body = Text(
                style:
                    text_style_page_title_smale.copyWith(color: Colors.white70),
                'error'.tr);
          }
          return Padding(
            padding: const EdgeInsets.only(bottom: 0, top: 20),
            child: Center(child: body),
          );
        },
      ),
      child: !controller.loading && controller.transactions.isEmpty
          ? Center(
              child: Text('no transaction yet'.tr,
                  style: const TextStyle(color: Colors.white70)),
            )
          : transactionsList(),
    );
  }

  transactionsList() {
    return ListView.separated(
        scrollDirection: Axis.vertical,
        shrinkWrap: true,
        itemBuilder: (context, index) {
          final item = controller.transactions[index];
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Material(
              color: Colors.white30,
              borderRadius: BorderRadius.circular(10),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: Row(children: [
                  ProfileImageWithGifFrame(
                      width: 35, height: 35, user: item.donor, ifEdited: false),
                  const SizedBox(
                    width: 15,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(Utils.fullName(user: item.donor),
                          style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold)),
                      UserBadges(user: item.donor)
                    ],
                  ),
                  const Spacer(),
                  _coinCount(context, item.totalDiamonds)
                ]),
              ),
            ),
          );
        },
        separatorBuilder: (context, index) => const SizedBox(
              height: 5,
            ),
        itemCount: controller.transactions.length);
  }

  _coinCount(BuildContext context, count) {
    return GestureDetector(
      onTap: () {
        // _transactionList(context);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
        child: Row(mainAxisAlignment: MainAxisAlignment.end, children: [
          const SizedBox(
            width: 5,
          ),
          Text(
              intl.NumberFormat.compactCurrency(decimalDigits: 2, symbol: '')
                  .format(count),
              style: const TextStyle(color: Colors.white)),
          const SizedBox(
            width: 5,
          ),
          SizedBox(
            width: 15,
            child: Image.asset('assets/images/coin.png'),
          ),
        ]),
      ),
    );
  }

  _button(BuildContext context, String type) {
    return ElevatedButton(
        onPressed: () async {
          controller.pageNumber.value = 1;
          controller.selectedType.value = type;
          await controller.fetchTransactionPaginate();
        },
        style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(100)),
            backgroundColor: Colors.white30,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10)),
        child: Text(
          type.tr,
          style: const TextStyle(color: Colors.white),
        ));
  }
}
