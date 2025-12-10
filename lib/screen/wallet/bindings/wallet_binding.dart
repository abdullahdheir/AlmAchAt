import 'package:alma_chat/Repository/agency_repository.dart';
import 'package:alma_chat/injections.dart';
import 'package:alma_chat/screen/host_management/controllers/main_host_controller.dart';
import 'package:get/get.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import '../../host_management/screens/main_host_screen.dart';
import '../controllers/wallet_controller.dart';
import '../../../Repository/payment_repository.dart';

class WalletBinding extends Bindings {
  @override
  void dependencies() {
    
    Get.put(WalletController(sl<InAppPurchase>(), sl<PaymentRepository>()));
    
  }
}
