import 'package:alma_chat/Model/store_category.dart';
import 'package:alma_chat/Repository/bag_repositry.dart';
import 'package:alma_chat/Repository/store_repository.dart';
import 'package:alma_chat/app_controller.dart';
import 'package:alma_chat/screen/room/controller/room_chat_controller.dart';
import 'package:alma_chat/screen/user_profile/profile/controller/profile_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../Model/bag_product.dart';
import '../../../Service/Debug/print.dart';
import '../../../Service/util.dart';

class BagController extends GetxController {
  final RxBool _loading = true.obs;

  final RxBool _loadingR = true.obs;
  final RxBool _loadingProducts = true.obs;
  final RxInt _selectedCategory = 0.obs;
  final RxList<BagProduct?> products = <BagProduct?>[].obs;
  final RxList categories = [].obs;

  final storeRepo = StoreRepository();
  final bagRepo = BagRepository();

  bool get loading => _loading.value;

  bool get loadingProducts => _loadingProducts.value;

  int get selectedCategory => _selectedCategory.value;

  set selectedCategory(value) {
    _selectedCategory.value = value;
    _selectedCategory.update((val) {
      value;
    });
  }

  String getNameCategory({required int catID}) {
    StoreCategory bagCategory =
        categories.firstWhere((element) => element.id == catID);
    return bagCategory.nameEn!;
  }

  final sendProductController = TextEditingController();
  final RxBool confirmBuy = false.obs;

  @override
  Future<void> onInit() async {
    await _fetchCategories();
    super.onInit();
  }

  _fetchCategories() async {
    categories.add(StoreCategory(0, 'دخوليات', 'enterance', '', ''));
    categories.add(StoreCategory(2, 'خلفيات', 'background', '', ''));
    categories.add(StoreCategory(1, 'اطارات', 'frame', '', ''));
    categories.add(StoreCategory(3, 'فقاعات', 'bubble', '', ''));
    categories
        .add(StoreCategory(4, 'إطار الملف الشخصي', 'profile_frame', '', ''));

    // final result = await storeRepo.fetchAll();
    // result.fold((l) {
    //   categories.value = l;
    //   categories.insert(0, StoreCategory(-1, 'Vip', 'Vip', '', ''));
    //
    //   if (l.isNotEmpty) {
    _selectedCategory.value = categories[0]!.id!;
    fetchProduct();
    //   } else {
    _selectedCategory.value = 0;
    _loadingProducts.value = false;
    // }
    // }, (r) {
    //   Utils.openSnackBar(title: 'error', message: r.message!);
    //   _loadingProducts.value = false;
    // });
    _loadingProducts.value = false;
    _loading.value = false;
  }

  fetchProduct() async {
    _loadingProducts.value = true;
    // final result = await storeRepo.fetchOrders(selectedCategory);
    final result = await bagRepo.fetchBagProducts(
        type: getNameCategory(catID: selectedCategory));
    result.fold((l) {
      products.value = l;
    }, (r) {
      Utils.openSnackBar(title: 'error', message: r.message!);
    });
    _loadingProducts.value = false;
  }

  getSelectedCategory(id) {
    for (var item in categories) {
      if (item.id == id) {
        return item;
      }
    }
    return null;
  }

  sendProduct(String productID, String receiverUId) async {
    _loadingR.value = true;
    Utils.openLoadingDialog();
    final result = await bagRepo.sendProductFromBag(productID, receiverUId);
    Get.back();
    result.fold((l) {
      Utils.openSnackBar(title: 'success', message: 'sent successfully'.tr);
      fetchProduct();
    }, (r) {
      Utils.openSnackBar(title: 'Error', message: r.message!);
    });
    _loadingR.value = false;
  }

  // Future<BagProduct?> getActiveFrame() async {
  //   final profileCont = Get.find<ProfileController>();
  //   List<UserSetting?> settings = profileCont.user.value.settings ?? [];
  //   List<BagProduct?> allOwnedFrames = [];
  //   if (allOwnedFrames.isEmpty) {
  //     final result = await bagRepo.fetchBagProducts(categoryId: 2);
  //     result.fold((l) {
  //       allOwnedFrames = l;
  //     }, (r) {
  //       Utils.openSnackBar(title: 'error', message: r.message!);
  //     });
  //   }
  //
  //   for (int i = 0; i < settings.length; i++) {
  //     if (settings[i]?.key == 'frame') {
  //       return allOwnedFrames
  //           .firstWhereOrNull((element) => element?.id == settings[i]?.bagId);
  //     }
  //   }
  //   return null;
  // }

  wearProduct({required BagProduct product}) async {

     log('product to wear id: ${product.id}');
    _loadingR.value = true;
    Utils.openLoadingDialog();
    final result =
        await StoreRepository().wearProductFromBag(product.id.toString());
    Get.back();
    result.fold((l) async {
      final profileCont = Get.find<ProfileController>();
      await profileCont.getUserById(userId: (profileCont.user.value.id)!);
      // if(getNameCategory(catID: selectedCategory)=="خلفيات"||getNameCategory(catID: selectedCategory)=="background"){
      //      final roomchatcontroller = Get.find<RoomChatController>();
      //      roomchatcontroller.updateCover(product.product!.image!);
      // }
     

      fetchProduct();
   //   Get.find<AppController>().refresh();
      Utils.openSnackBar(title: 'success'.tr, message: 'wore successfully'.tr);
    }, (r) {
      Utils.openSnackBar(title: 'error'.tr, message: r.message!);
    });
    _loadingR.value = false;
  }

  bool isActiveProduct({required int bagProductId}) {
    final appCont = Get.find<AppController>();
    int? res = appCont.user?.settings
        ?.indexWhere((element) => element.bagId == bagProductId);
    return res == -1 ? false : true;
  }

  unActiveProduct({required int productBagId}) async {
    log('product to wear id: $productBagId');
    _loadingR.value = true;
    Utils.openLoadingDialog();
    final result =
        await StoreRepository().unActiveProductFromBag(productBagId.toString());
    Get.back();
    result.fold((l) async {
      final profileCont = Get.find<ProfileController>();
      await profileCont.getUserById(userId: (profileCont.user.value.id)!);
      fetchProduct();
   //   Get.find<AppController>().refresh();
      Utils.openSnackBar(
          title: 'success'.tr, message: 'un active product successfully'.tr);
    }, (r) {
      Utils.openSnackBar(title: 'error'.tr, message: r.message!);
    });
    _loadingR.value = false;
  }

  @override
  void onClose() {
    confirmBuy.value = false;
    super.onClose();
  }
}
