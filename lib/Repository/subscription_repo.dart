import 'package:alma_chat/Model/support_chat_message.dart';
import 'package:alma_chat/Service/exceptions/exception_handler.dart';
import 'package:alma_chat/Service/faileur.dart';
import 'package:alma_chat/data/remote_data_sources/support_chat_datasource.dart';
import 'package:dartz/dartz.dart';

import '../Model/subscription.dart';
import '../Service/Config/urls.dart';
import '../Service/request.dart';

class SubscribtionRepository {
  Future<Either<List<Subscription>, Failure>> getSubscriptions() async {
    Failure failure = Failure();
    final response = await ApiRequest.get(getSubscriptionApi, withAuth: true);

    if (response == null) {
      failure = Failure(message: 'network error', type: FailureType.network);
      return Right(failure);
    }
    if (response.data['status'] == 'success') {
      List<Subscription> list = [];
      for (var item in response.data['data']) {
        Subscription subscription = Subscription.fromJson(item);
        list.add(subscription);
      }
      return Left(list);
    }
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] ?? 'server error');
    return Right(failure);
  }

  Future<String> subscribe(int id) async {
    try {
      final response = await ApiRequest.post(subscriptionApi, {'type_id': id},
    
        withAuth: true);

    if (response == null) {
      return 'network error';
    }
     if (response.data['status'] == 'success') {
    
      return  response.data['data'];
    }
    return response.data['message'];
  }

     catch (e) {
      print(e);
      return e.toString();
    }
}
}