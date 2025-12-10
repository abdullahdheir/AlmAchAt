import 'package:alma_chat/Repository/charge_system_repository.dart';
import 'package:alma_chat/Repository/user_repository.dart';
import 'package:alma_chat/Repository/payment_repository.dart';
import 'package:alma_chat/Service/Debug/print.dart';
import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/app_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import '../../../Model/charging_amount.dart';
import '../../../Repository/agency_repository.dart';
import '../../../injections.dart';
import '../../host_management/controllers/main_host_controller.dart';
import '../widgets/exchange_confirm.dart';

class WalletController extends GetxController {
  final PaymentRepository repository;
  final InAppPurchase inAppPurchase;
  WalletController(this.inAppPurchase, this.repository);
  AppController appController = Get.find<AppController>();
  AgencyRepository agencyRepository = sl<AgencyRepository>();
  final RxBool _storeAvailable = false.obs;
  final RxBool showDetails = false.obs;
  String? days = "0";
  String? hours = "0";
  String? dailySupports = "0";
  String? numOfDonitores = "0";
  final RxBool _loading = true.obs;
  final Set<String> kids = <String>{
    '500',
    '2500',
    '5000',
    '25000',
    '50000',
    '101000'
  };
  final RxList<ProductDetails> products = <ProductDetails>[].obs;
  // Rx<User> user = User().obs;
  TextEditingController diamondsAmountTextController = TextEditingController();
  RxInt diamondsToCharge = 0.obs;

  // final RxBool isLoading = true.obs;
  final RxList<ChargingAmount?> chargingAmounts = <ChargingAmount?>[].obs;
  bool get loading => _loading.value;
  @override
  void onInit() {
    _checkStoreAbailablity();
    _initPurchaseListener();
    super.onInit();
  }

  _initPurchaseListener() {
    final Stream<List<PurchaseDetails>> purchaseUpdates =
        inAppPurchase.purchaseStream;
    purchaseUpdates.listen(_purchaseListener);
  }

  getHostingDetails() async {
    final response =
        await agencyRepository.getHostParticipation(appController.user!.id!);
    response.fold((l) {
       print(l);
      dailySupports = l!.dailyDoniation;
      hours = l.hours;
      days = l.days;
      numOfDonitores = l.numOfDonitores;
    }, (r) {
     print(r.message);
    });
  }

  _purchaseListener(List<PurchaseDetails> details) async {
    for (var element in details) {
      if (element.status == PurchaseStatus.purchased) {
        _submitPurchaseToServer(element);
      }
    }
  }

  _submitPurchaseToServer(PurchaseDetails details) async {
    log('sending payment to server');
    final response =
        await repository.create(details.productID, details.purchaseID!);
    response.fold(
        (l) => Utils.showToast(
            'purchase success, please wait for admin to approve your request'
                .tr),
        (r) => Utils.showToast(r.message!));
  }

  purchaseItem(BuildContext context, ProductDetails item) async {
    final PurchaseParam param = PurchaseParam(productDetails: item);
    inAppPurchase.buyConsumable(purchaseParam: param, autoConsume: true);
  }

  _checkStoreAbailablity() async {
    _loading.value = true;
    _storeAvailable.value = await inAppPurchase.isAvailable();
    if (_storeAvailable.value) {
      await _loadProducts();
    }
    log('store availablity ${_storeAvailable.value}');
    _loading.value = false;
  }

  _loadProducts() async {
    final ProductDetailsResponse response =
        await inAppPurchase.queryProductDetails(kids);
    if (response.notFoundIDs.isNotEmpty) {
      for (var element in response.notFoundIDs) {
        log('item not found $element');
      }
    }
    products.value = response.productDetails;
  }

  getChargingAmounts() async {
    _loading.value = true;
    final result = await ChargeSystemRepository().getChargingAmount();
    result.fold((l) {
      // TODO: apply kids
    }, (r) {
      Utils.showToast(r.message.toString());
    });
    _loading.value = false;
  }

  bool chkDiamondsCount() {
    if (diamondsAmountTextController.text.isNotEmpty) {
      double temp = double.tryParse(diamondsAmountTextController.text) ?? -1;
      if (temp == -1) {
        Utils.openSnackBar(title: 'enter diamonds count'.tr);
        return false;
      }
      int diamondsEntered = temp.round();
      if (diamondsEntered <= (appController.user!.diamonds ?? 0)) {
        Get.dialog(exchangeConfirm(
            exchangeDiamonds: exchangeDiamonds(diamonds: diamondsEntered)));
        return true;
      } else {
        Utils.openSnackBar(title: 'diamonds not enough'.tr);
        return false;
      }
    } else {
      Utils.openSnackBar(title: 'enter diamonds count first'.tr);
      return false;
    }
  }

  exchangeDiamonds({required int diamonds}) async {
    Utils.openLoadingDialog();
    final result = await UserRepository().exchangeCoinsByDiamonds(diamonds);
    Get.back();
    result.fold((l) {
      appController.user?.diamonds = l.diamonds;
      appController.user?.coins = l.coins;
      // user.value = appController.user!;
      // StorageController().user = user.value.userToString;
      appController.updateUser(newUser: appController.user);
      refresh();
      Utils.openSnackBar(title: 'exchange success'.tr);
    }, (r) {
      Utils.openSnackBar(
          title: r.type.toString(), message: r.message.toString());
    });
  }
}
