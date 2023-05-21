import 'package:alma_chat/injections.dart';
import 'package:get/get.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import '../controllers/wallet_controller.dart';
import '../../../Repository/payment_repository.dart';

class WalletBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(WalletController(sl<InAppPurchase>(), sl<PaymentRepository>()));
  }
}
