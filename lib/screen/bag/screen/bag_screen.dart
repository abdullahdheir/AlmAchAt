import 'package:alma_chat/Model/bag_product.dart';
import 'package:alma_chat/Model/store_category.dart';
import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/screen/bag/controller/bag_controller.dart';
import 'package:alma_chat/screen/bag/widgets/send_product_from_bag.dart';
import 'package:alma_chat/widgets/my_image.dart';
import 'package:alma_chat/widgets/profile_image_with_gif_fram.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../Model/user_settings.dart';
import '../../../app_controller.dart';
import '../../store/widgets/app_bar.dart';

class BagScreen extends GetView<BagController> {
  const BagScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(50, 34, 100, 1),
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(200),
        child: AppBarWidget(),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _getTopSection(context),
            const SizedBox(height: 15),
            Obx(
              () => controller.loading
                  ? const Center(
                      child: CircularProgressIndicator(),
                    )
                  : Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _getUsedFrame(context),
                        const SizedBox(height: 15),
                        _categories(context),
                        const SizedBox(height: 15),
                        _products(context),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }

  _categories(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      height: MediaQuery.of(context).size.height / 20,
      child: Row(
        children: [
          const SizedBox(width: 5),
          SizedBox(
            width: 25,
            height: 25,
            child: Image.asset(
              'assets/images/swipe_right.gif',
            ),
          ),
          Expanded(
            child: ListView.builder(
              primary: true,
              scrollDirection: Axis.horizontal,
              shrinkWrap: true,
              itemCount: controller.categories.length,
              itemBuilder: (context, index) {
                StoreCategory? item = controller.categories[index];
                return GestureDetector(
                  onTap: () async {
                    controller.selectedCategory = item.id;
                    await controller.fetchProduct();
                    if (item.id == -1) {
                      controller.selectedCategory = 0;
                    }
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: Utils.iphoneSize(20, height: false),
                      vertical: Utils.iphoneSize(10, height: true),
                    ),
                    margin: const EdgeInsets.symmetric(horizontal: 5),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: controller.selectedCategory == item!.id
                          ? const Color.fromRGBO(139, 68, 230, 1)
                          : Colors.white,
                    ),
                    child: Text(
                      Get.locale == const Locale('ar')
                          ? (item.nameAr!).tr
                          : (item.nameEn!).tr,
                      style: TextStyle(
                        color: controller.selectedCategory == item.id
                            ? const Color(0xFFFFFFFF)
                            : const Color.fromRGBO(120, 120, 120, 1),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  _getTopSection(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      height: Utils.iphoneSize(180, height: true),
      child: ClipRRect(
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(28),
          bottomRight: Radius.circular(28),
        ),
        child: Image.asset(
          'assets/images/bag_banner.gif',
          fit: BoxFit.cover,
          alignment: Alignment.bottomCenter,
        ),
      ),
    );
  }

  _products(BuildContext context) {
    return controller.loadingProducts
        ? SizedBox(
            height: MediaQuery.of(context).size.height / 3,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Center(
                  child: CircularProgressIndicator(),
                ),
              ],
            ),
          )
        : controller.products.isNotEmpty
            ? Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 10,
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: Utils.iphoneSize(
                        15,
                        height: true,
                      ),
                    ),
                    child: Align(
                      alignment: Alignment.center,
                      child: SingleChildScrollView(
                        child: Container(
                          width: MediaQuery.of(context).size.width,
                          // height: MediaQuery.of(context).size.height,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(
                              38,
                            ),
                            color: const Color.fromRGBO(30, 32, 71, 1),
                          ),
                          child: controller.products.isEmpty
                              ? SizedBox(
                                  height:
                                      MediaQuery.of(context).size.height / 3,
                                  child: Center(
                                    child: Text(
                                      'no products available'.tr,
                                      style: const TextStyle(
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                )
                              : Column(
                                  children: [
                                    SizedBox(
                                      height:
                                          Utils.iphoneSize(50, height: true),
                                    ),
                                    GridView.builder(
                                      scrollDirection: Axis.vertical,
                                      shrinkWrap: true,
                                      physics:
                                          const NeverScrollableScrollPhysics(),
                                      gridDelegate:
                                          const SliverGridDelegateWithFixedCrossAxisCount(
                                        crossAxisCount: 2,
                                        mainAxisExtent: 250,
                                      ),
                                      itemCount: controller.products.length,
                                      itemBuilder: (context, index) {
                                        return _productDetails(index: index);
                                      },
                                    ),
                                  ],
                                ),
                        ),
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment.topCenter,
                    child: Container(
                      width: Utils.iphoneSize(
                        279,
                        height: false,
                      ),
                      height: Utils.iphoneSize(
                        40,
                        height: true,
                      ),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Color.fromRGBO(78, 58, 159, 1),
                            Color.fromRGBO(68, 38, 118, 1),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(
                          12,
                        ),
                      ),
                      child: Center(
                        child: controller.products.isEmpty
                            ? const SizedBox()
                            : Text(
                                Get.locale == const Locale('ar')
                                    ? controller
                                        .getSelectedCategory(
                                            controller.selectedCategory)
                                        .nameAr
                                    : controller
                                        .getSelectedCategory(
                                            controller.selectedCategory)
                                        .nameEn,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                ),
                              ),
                      ),
                    ),
                  ),
                ],
              )
            : SizedBox(
                height: Utils.iphoneSize(
                  200,
                  height: true,
                ),
                child: Center(
                  child: Text(
                    'no products available'.tr,
                    style: const TextStyle(
                      color: Colors.white,
                    ),
                  ),
                ),
              );
  }

  _productDetails({required int index}) {
    BagProduct? item = controller.products[index];
    // log(item!.product!.id.toString(), name: 'product id');
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 10,
      ),
      margin: EdgeInsets.only(
        left: index % 2 == 0 ? 0 : 10,
        right: index % 2 == 0 ? 10 : 0,
      ),
      decoration: BoxDecoration(
        border: Border(
          bottom: const BorderSide(
            width: 1,
            color: Color.fromRGBO(97, 109, 212, 1),
          ),
          right: BorderSide(
            width: index % 2 == 0 ? 0 : 1,
            color: index % 2 == 0
                ? Colors.transparent
                : const Color.fromRGBO(97, 109, 212, 1),
          ),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: MediaQuery.of(Get.context!).size.width / 3,
            height: 30,
            decoration: BoxDecoration(
              color: const Color.fromRGBO(77, 75, 161, 1),
              borderRadius: BorderRadius.circular(
                8,
              ),
            ),
            child: Center(
                child: Text(
              Utils.crossLang(
                  ar: item?.product?.nameAr, en: item?.product?.nameEn),
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            )),
          ),
          Row(
            children: [
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: 'duration'.tr,
                      style: const TextStyle(
                        color: Color.fromRGBO(97, 109, 212, 1),
                      ),
                    ),
                    TextSpan(
                      text: item!.expireAt != null
                          ? Utils.durationsInDays(date: item.expireAt)
                          : item.product?.period?.toString() ?? '∞',
                      style: const TextStyle(
                        color: Color.fromRGBO(97, 109, 212, 1),
                      ),
                    ),
                    TextSpan(
                      text: ' ${'day'.tr}',
                      style: const TextStyle(
                        color: Color.fromRGBO(97, 109, 212, 1),
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              Text(
                '${item.product?.price ?? 0}',
                style: const TextStyle(
                  color: Color.fromRGBO(97, 109, 212, 1),
                ),
              ),
            ],
          ),
          Container(
            height: 100,
            width: 100,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: MyImage(path: item.product!.icon).myImageProvider(),
                fit: BoxFit.fill,
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                width: MediaQuery.of(Get.context!).size.width / 6,
                child: ElevatedButton(
                  onPressed: () {
                    if (controller.isActiveProduct(bagProductId: item.id!)) {
                      controller.unActiveProduct(productBagId: item.id!);
                      // controller.unActiveProduct(productId: item.product!.id!);
                    } else {
                      controller.wearProduct(product: item);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        controller.isActiveProduct(bagProductId: item.id!)
                            ? Colors.red
                            : Colors.green,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        10,
                      ),
                    ),
                  ),
                  child: FittedBox(
                    child: Text(
                      controller.isActiveProduct(bagProductId: item.id!)
                          ? 'un active'.tr
                          : 'wear it'.tr,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
              ),
              item.canSend == 1
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          margin: EdgeInsets.symmetric(
                              horizontal: Utils.iphoneSize(10, height: false)),
                          width: MediaQuery.of(Get.context!).size.width / 6,
                          child: ElevatedButton(
                            onPressed: () {
                              showModalBottomSheet(
                                shape: const RoundedRectangleBorder(
                                    borderRadius: BorderRadius.vertical(
                                        top: Radius.circular(25.0))),
                                isScrollControlled: true,
                                context: Get.context!,
                                builder: (context) {
                                  return Padding(
                                    padding: MediaQuery.of(context).viewInsets,
                                    child: SendProductFromBag(
                                      product: item,
                                    ),
                                  );
                                },
                              );
                              // controller.sendProduct(
                              //     item.oID!, );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                                  const Color.fromRGBO(209, 55, 129, 1),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                  10,
                                ),
                              ),
                            ),
                            child: FittedBox(
                              child: Text(
                                'send'.tr,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                        ),
                      ],
                    )
                  : const SizedBox()
            ],
          ),
        ],
      ),
    );
  }

  _getUsedFrame(BuildContext context) {
    final appCont = Get.find<AppController>();
    UserSetting? frame = appCont.user?.settings
        ?.firstWhereOrNull((element) => element.key == 'frame');

    if (frame?.expireAt == null) {
      for (int i = 0; i < controller.products.length; i++) {
        frame?.expireAt = controller.products[i]?.expireAt;
      }
    }
    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.bottomCenter,
      children: [
        Container(
          height: Utils.iphoneSize(190, height: true),
          color: Colors.transparent,
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: Container(
            width: Utils.iphoneSize(400, height: false),
            height: Utils.iphoneSize(174, height: true),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  Color.fromRGBO(12, 10, 82, 1),
                  Color.fromRGBO(106, 27, 155, 1),
                ],
                end: Alignment.topCenter,
                begin: Alignment.bottomCenter,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Directionality(
              textDirection: TextDirection.rtl,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Transform.scale(
                    scale: 1.3,
                    child: ProfileImageWithGifFrame(
                      user: appCont.user,
                      ifEdited: false,
                    ),
                  ),
                  frame != null
                      ? Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              height: Utils.iphoneSize(15, height: true),
                            ),
                            // RichText(
                            //   text: TextSpan(
                            //     children: [
                            //       TextSpan(
                            //         text: 'frame name: '.tr,
                            //         style: const TextStyle(
                            //           color: Color.fromRGBO(254, 245, 0, 1),
                            //           fontSize: 13,
                            //           fontWeight: FontWeight.bold,
                            //         ),
                            //       ),
                            //       TextSpan(
                            //         text: 'الملك الذهبي'.tr,
                            //         style: const TextStyle(
                            //           color: Colors.white,
                            //           fontSize: 13,
                            //           fontWeight: FontWeight.bold,
                            //         ),
                            //       )
                            //     ],
                            //   ),
                            // ),
                            RichText(
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: 'duration'.tr,
                                    style: const TextStyle(
                                      color: Color.fromRGBO(254, 245, 0, 1),
                                      fontSize: 13,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  TextSpan(
                                    text: Utils.durationsInDays(
                                        date: frame.expireAt),
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 13,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  TextSpan(
                                    text: ' ${'day'.tr}',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 13,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    controller.unActiveProduct(
                                        productBagId: frame.bagId!);
                                  },
                                  child: Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal:
                                          Utils.iphoneSize(5, height: false),
                                    ),
                                    width: Utils.iphoneSize(101, height: false),
                                    height: Utils.iphoneSize(28, height: true),
                                    decoration: BoxDecoration(
                                      color:
                                          const Color.fromRGBO(226, 17, 17, 1),
                                      borderRadius: BorderRadius.circular(9),
                                    ),
                                    child: Center(
                                      child: FittedBox(
                                        child: Text(
                                          'remove frame'.tr,
                                          textAlign: TextAlign.center,
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 11,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(
                                  width: 7,
                                ),
                              ],
                            ),
                            SizedBox(
                              height: Utils.iphoneSize(7, height: true),
                            ),
                          ],
                        )
                      : Center(
                          child: FittedBox(
                            child: Text(
                              'my active frame'.tr,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                ],
              ),
            ),
          ),
        ),
        Positioned(
          top: 0,
          right: 40,
          left: 40,
          child: Container(
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  Color(0xff65379B),
                  Color(0xff886AEA),
                  Color(0xff6457C6),
                ],
              ),
              borderRadius: BorderRadius.circular(11),
            ),
            width: Utils.iphoneSize(349, height: false),
            height: Utils.iphoneSize(40, height: true),
            child: Center(
              child: Text(
                'used frame'.tr,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
