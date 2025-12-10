import 'package:alma_chat/Model/store_product.dart';
import 'package:alma_chat/Repository/store_repository.dart';
import 'package:alma_chat/app_controller.dart';
import '../../../Model/notification.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../Repository/user_repository.dart';
import '../../../Service/util.dart';
import '../../user_profile/profile/controller/profile_controller.dart';
import '../widgets/congrats_buy.dart';

class StoreController extends GetxController {
  final RxBool _loading = true.obs;
  final RxBool _loadingProducts = true.obs;
  final RxList categories = [].obs;
  final RxList products = [].obs;
  // final RxInt _selectedCategory = 0.obs;
  final storeRepo = StoreRepository();
  final RxBool confirmBuy = false.obs;
  final sendProductController = TextEditingController();
  final appController = Get.find<AppController>();

  bool get loading => _loading.value;

  bool get loadingProducts => _loadingProducts.value;

  // int get selectedCategory => _selectedCategory.value;

  // set selectedCategory(value) {
  //   _selectedCategory.value = value;
  //   _selectedCategory.update((val) {
  //     value;
  //   });
  // }
  List<String> categoryType = [
    'frame',
    'profile_frame',
    'enterance',
    'background',
    'bubble',
  ];
  RxString selectedCategryType = 'frame'.obs;

  @override
  void onInit() {
    fetchProductsByType();
    super.onInit();
    // _fetchCategories();
  }

  // _fetchCategories() async {
  //   final result = await storeRepo.fetchAll();
  //   result.fold((l) {
  //     categories.value = l;
  //     if (l.isNotEmpty) {
  //       _selectedCategory.value = l[0]!.id!;
  //       fetchProduct();
  //     } else {
  //       _selectedCategory.value = 0;
  //       _loadingProducts.value = false;
  //     }
  //   }, (r) {
  //     Utils.openSnackBar(title: 'error'.tr, message: r.message!);
  //     _loadingProducts.value = false;
  //   });
  //   _loading.value = false;
  // }

  // fetchProduct() async {
  //   _loadingProducts.value = true;
  //   if (_selectedCategory.value != 0) {
  //     final result = await storeRepo.fetchProducts(selectedCategory);
  //     result.fold((l) {
  //       products.value = l;
  //     }, (r) {
  //       Utils.openSnackBar(title: 'error'.tr, message: r.message!);
  //     });
  //     _loadingProducts.value = false;
  //   }
  // }

  fetchProductsByType() async {
    _loadingProducts.value = true;
    final result = await storeRepo.fetchProductsByType(selectedCategryType);
    result.fold((l) {
      products.value = l;
    }, (r) {
      Utils.openSnackBar(title: 'error'.tr, message: r.message!);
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

  buy(StoreProduct storeProduct) async {
    Get.back();
    Utils.openLoadingDialog();
    final result = await storeRepo.buyProduct(storeProduct.id ?? -1);
    result.fold((l) async {
      // //update coins for user locally
      appController.user!.coins = (appController.user!.coins ?? 0) - (storeProduct.price ?? 0).round();
      ProfileController profileController = Get.find<ProfileController>();
      profileController.getUserById(userId: (appController.user?.id)!);
      appController.updateUser(newUser: profileController.user.value);
    
          final result = await UserRepository().sendNotification({
            "message" :"تم شراء المنتج بنجاح",
             "isRead":false,
             "userId":appController.user!.id,
           

          });
      Get.back();
      // Utils.openSnackBar(title: 'success'.tr);
      Get.dialog(CongratsBuy(
        product: storeProduct,
      ));
    }, (r) {
      Get.back();
      Utils.openSnackBar(title: 'error'.tr, message: r.message!);
    });
  }

  send(int id, int uid) async {
    Get.back();
    Utils.openLoadingDialog();
    final result = await storeRepo.sendProduct(id, uid);
    result.fold((l) {
      Get.back();
      Utils.openSnackBar(title: 'success'.tr);
    }, (r) {
      Get.back();
      Utils.openSnackBar(title: 'error'.tr, message: r.message!);
    });
  }

  @override
  void onClose() {
    confirmBuy.value = false;
    super.onClose();
  }
}
