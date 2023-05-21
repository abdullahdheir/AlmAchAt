import 'dart:async';

import 'package:alma_chat/Service/Debug/print.dart';
import 'package:alma_chat/injections.dart';
import 'package:get/get.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

class InAppPurchaseController extends GetxController {
  final InAppPurchase inAppPurchase;

  InAppPurchaseController(this.inAppPurchase);

  late final StreamSubscription _subscription;
  @override
  void onInit() {
    initListeners();
    super.onInit();
  }

  initListeners() {
    final Stream purchaseStream = inAppPurchase.purchaseStream;
    _subscription = purchaseStream.listen((event) {
      _listener(event);
    }, onDone: onDone, onError: onError);
  }

  _listener(List<PurchaseDetails> list) {}
  onDone() {
    log('payment completed');
  }

  onError(error) {
    log('purchase error $error');
  }

  @override
  void onClose() {
    _subscription.cancel();
    super.onClose();
  }
}
