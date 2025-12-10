import 'package:alma_chat/Model/store_product.dart';
import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/screen/store/controllers/store_controller.dart';
import 'package:alma_chat/screen/store/widgets/button.dart';
import 'package:alma_chat/screen/store/widgets/confirm_buy.dart';
import 'package:alma_chat/widgets/my_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../widgets/app_bar.dart';
import '../widgets/send_product.dart';

class ProductScreen extends GetView<StoreController> {
  const ProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(50, 34, 100, 1),
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(200),
        child: AppBarWidget(),
      ),
      body: Column(
        children: [
          _getTopSection(context),
          const SizedBox(height: 15),
          Expanded(
            child: SizedBox(
              height: Utils.iphoneSize(540, height: true),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    _categories(context),
                    const SizedBox(
                      height: 15,
                    ),
                    _getProductSection(context, controller.selectedCategryType),
                    const SizedBox(
                      height: 15,
                    ),
                    _products(context)
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  _categories(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      height: Utils.iphoneSize(
        50,
        height: true,
      ),
      child: Row(
        children: [
          const SizedBox(
            width: 5,
          ),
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
              itemCount: controller.categoryType.length,
              itemBuilder: (context, i) {
                return GestureDetector(
                  onTap: () {
                    controller.selectedCategryType.value =
                        controller.categoryType[i];
                    controller.fetchProductsByType();
                  },
                  child: Obx(() => Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: Utils.iphoneSize(
                            20,
                            height: false,
                          ),
                          //vertical: Utils.iphoneSize(10, height: true,),
                        ),
                        margin: const EdgeInsets.symmetric(
                          horizontal: 5,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(
                            12,
                          ),
                          color: controller.selectedCategryType.value ==
                                  controller.categoryType[i]
                              ? const Color.fromRGBO(139, 68, 230, 1)
                              : Colors.white,
                        ),
                        child: Center(
                          child: Text(
                            controller.categoryType[i].tr,
                            style: TextStyle(
                              color: controller.selectedCategryType.value ==
                                      controller.categoryType[i]
                                  ? const Color(0xFFFFFFFF)
                                  : const Color.fromRGBO(
                                      120,
                                      120,
                                      120,
                                      1,
                                    ),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      )),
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
      height: Utils.iphoneSize(
        246,
        height: true,
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(
            28,
          ),
          bottomRight: Radius.circular(
            28,
          ),
        ),
        child: Image.asset(
          'assets/images/store_banner.png',
          fit: BoxFit.cover,
          alignment: Alignment.bottomCenter,
        ),
      ),
    );
  }

  _products(BuildContext context) {
    return Obx(() {
      return controller.loadingProducts
          ? SizedBox(
              height: MediaQuery.of(context).size.height / 3,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.max,
                children: const [
                  Center(
                    child: CircularProgressIndicator(),
                  ),
                ],
              ),
            )
          : SizedBox(
              width: MediaQuery.of(context).size.width,
              child: controller.products.isEmpty
                  ? SizedBox(
                      height: MediaQuery.of(context).size.height / 3,
                      child: Center(
                        child: Text(
                          'no products available'.tr,
                          style: const TextStyle(
                            color: Colors.white,
                          ),
                        ),
                      ),
                    )
                  : Directionality(
                      textDirection: TextDirection.rtl,
                      child: GridView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        scrollDirection: Axis.vertical,
                        shrinkWrap: true,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisExtent: 250,
                        ),
                        itemCount: controller.products.length,
                        itemBuilder: (context, index) {
                          StoreProduct? item = controller.products[index];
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
                                  width: MediaQuery.of(context).size.width / 3,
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
                                        ar: item!.nameAr, en: item.nameEn),
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  )),
                                ),
                                Row(
                                  children: [
                                    Flexible(
                                      flex: 2,
                                      child: FittedBox(
                                        child: RichText(
                                          text: TextSpan(
                                            children: [
                                              TextSpan(
                                                text: 'duration'.tr,
                                                style: const TextStyle(
                                                  color: Color.fromRGBO(
                                                      97, 109, 212, 1),
                                                ),
                                              ),
                                              TextSpan(
                                                text: '${item.period!} ',
                                                style: const TextStyle(
                                                  color: Color.fromRGBO(
                                                      97, 109, 212, 1),
                                                ),
                                              ),
                                              TextSpan(
                                                text: 'days'.tr,
                                                style: const TextStyle(
                                                  color: Color.fromRGBO(
                                                      97, 109, 212, 1),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                    const Spacer(),
                                    Flexible(
                                      flex: 2,
                                      child: FittedBox(
                                        child: Row(
                                          children: [
                                            Text(
                                              '${item.price}',
                                              style: const TextStyle(
                                                color: Color.fromRGBO(
                                                    97, 109, 212, 1),
                                              ),
                                            ),
                                            Image.asset(
                                              'assets/homecats/coins-charge-sys.png',
                                              width: 12,
                                              height: 12,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                Container(
                                  height: 100,
                                  width: 100,
                                  decoration: BoxDecoration(
                                    image: DecorationImage(
                                      image: MyImage(path: item.icon)
                                          .myImageProvider(),
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                ),
                                Row(
                                  children: [
                                    SizedBox(
                                      width:
                                          MediaQuery.of(context).size.width / 6,
                                      child: StoreButton(
                                        text: 'buy'.tr,
                                        onPressed: () {
                                          Get.dialog(
                                            ConfirmBuy(
                                              product:
                                                  controller.products[index],
                                              controller: controller,
                                            ),
                                            useSafeArea: false,
                                          );
                                        },
                                        buy: true,
                                      ),
                                    ),
                                    const Spacer(),
                                    SingleChildScrollView(
                                      child: StoreButton(
                                        text: 'send'.tr,
                                        onPressed: () {
                                          showModalBottomSheet(
                                            isScrollControlled: true,
                                            context: context,
                                            builder: (context) {
                                              return Padding(
                                                padding: MediaQuery.of(context)
                                                    .viewInsets,
                                                child: SendProduct(
                                                  product: controller
                                                      .products[index],
                                                ),
                                              );
                                            },
                                          );
                                        },
                                        buy: false,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
            );
    });
  }

  _getProductSection(context, RxString category) {
    return Container(
      width: Utils.iphoneSize(
        373,
        height: false,
      ),
      height: Utils.iphoneSize(
        45,
        height: true,
      ),
      decoration: BoxDecoration(
        color: const Color.fromRGBO(233, 233, 233, 1),
        borderRadius: BorderRadius.circular(
          11,
        ),
      ),
      child: Center(
        child: Obx(() => Text(
              category.value.tr,
              style: const TextStyle(
                color: Color.fromRGBO(32, 11, 75, 1),
                fontWeight: FontWeight.bold,
                fontSize: 16,
                letterSpacing: 1.3,
              ),
            )),
      ),
    );
  }
}
