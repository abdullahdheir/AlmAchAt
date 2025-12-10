import 'package:alma_chat/Service/Config/urls.dart';

import 'base_datasource.dart';

class PaymentDataSource extends BaseDataSource {
  PaymentDataSource({required super.dio, super.headers});

  Future<Map> create(String amount, String purchaseId) async {
    return await post(
        createPaymentUrl, {'amount': amount, 'payment_id': purchaseId});
  }
}
