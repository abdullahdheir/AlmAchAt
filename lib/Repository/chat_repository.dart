import 'package:alma_chat/Model/outer_private_chat.dart';
import 'package:alma_chat/Model/private_message.dart';
import 'package:alma_chat/Repository/base_repository.dart';
import 'package:alma_chat/Service/exceptions/exception_handler.dart';
import 'package:alma_chat/Service/util.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../data/remote_data_sources/chat_datasource.dart';
import '../Service/Config/urls.dart';
import '../Service/Debug/print.dart';
import '../Service/faileur.dart';
import '../Service/request.dart';

class ChatRepository extends BaseRepository {
  ChatDataSource? source;
  ChatRepository({this.source});
  Future<Either<List<OuterPrivateChat?>, Failure>> getOuterPrivateChatPaginate(
      {int? pageIdx}) async {
         print("response");
    Failure failure = Failure();
    final Response? response;

    if (pageIdx != null) {
      
      response = await ApiRequest.get('$getPrivateChatApi?page=$pageIdx',
          withAuth: true);
      print(response);
    } else {
      response = await ApiRequest.get(getPrivateChatApi, withAuth: true);
    }
    // log('get chats:');
    // Utils.printAll(response.toString());

    if (response == null) {
      failure = Failure(message: 'network error', type: FailureType.network);
      return Right(failure);
    }
    if (response.data['data']['current_page'] >
        response.data['data']['last_page']) {
      failure = Failure(message: 'no more data', type: FailureType.noData);
      return Right(failure);
    }
    if (response.data['status'] == 'success') {
      List<OuterPrivateChat?> list = [];
      for (var item in response.data['data']['data']) {
        OuterPrivateChat? outerPrivateChat = OuterPrivateChat.fromJson(item);
        list.add(outerPrivateChat);
      }
      return Left(list);
    }
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] ?? 'server error');
    return Right(failure);
  }

  Future<Either<List<PrivateMessage>, Failure>> initPrivateChat(
      {required int chatId, int? page = 1}) async {
    try {
      final result = await source!.getChatMessages(chatId: chatId, page: page);
      List<PrivateMessage> list = [];
      if (result['data']['data'] != null) {
        for (final item in result['data']['data']) {
          final message = PrivateMessage.fromJson(item);
          list.add(message);
        }
      }
      return Left(list);
    } catch (e, stacktrace) {
      return Right(ExceptionHandler.handle(e, stacktrace));
    }
    // Failure failure = Failure();
    // final Response? response;
    // response =
    //     await ApiRequest.get('$getPrivateChatApi/$chatId', withAuth: true);

    // if (response == null) {
    //   failure = Failure(message: 'network error', type: FailureType.network);
    //   return Right(failure);
    // }

    // if (response.data['status'] == 'success') {
    //   int? res = Utils.parse(response.data['data']['last_page']);
    //   return Left(res);
    // }

    // failure = Failure(
    //     type: FailureType.response,
    //     message: response.data['message'] ?? 'server error');
    // return Right(failure);
  }

  Future<Either<List<PrivateMessage?>, Failure>> getPrivateMessagePaginate(
      {required int pageIdx, required int chatId}) async {
    Failure failure = Failure();
    final Response? response;

    response = await ApiRequest.get('$getPrivateChatApi/$chatId?page=$pageIdx',
        withAuth: true);
    if (response == null) {
      failure = Failure(message: 'network error', type: FailureType.network);
      return Right(failure);
    }

    if (response.data['status'] == 'success') {
      List<PrivateMessage?> list = [];
      for (var item in response.data['data']['data']) {
        PrivateMessage? privateMessage = PrivateMessage.fromJson(item);
        list.add(privateMessage);
      }
      return Left(list);
    }
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] ?? 'server error');
    return Right(failure);
  }

  Future<Either<bool, Failure>> markAllAsRead(int chatId) async {
    try {
      log('chat id $chatId');
      final result = await source!.markAllAsRead(chatId);
      return const Left(true);
    } catch (e, stacktrace) {
      return Right(ExceptionHandler.handle(e, stacktrace));
    }
  }

  Future<Either<bool, Failure>> deleteChat(int chatId) async {
    try {
      final result = await source!.deleteChat(chatId);
      return Left(result);
    } catch (e, stacktrace) {
      return Right(ExceptionHandler.handle(e, stacktrace));
    }
  }
}
