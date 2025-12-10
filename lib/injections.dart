import 'package:alma_chat/Repository/agency_repository.dart';
import 'package:alma_chat/Repository/auth_repository.dart';
import 'package:alma_chat/Repository/chat_repository.dart';
import 'package:alma_chat/Repository/music_library_repository.dart';
import 'package:alma_chat/Repository/payment_repository.dart';
import 'package:alma_chat/Repository/room_gift_repository.dart';
import 'package:alma_chat/Repository/room_repo.dart';
import 'package:alma_chat/Repository/support_chat_repository.dart';
import 'package:alma_chat/Repository/telegram_repository.dart';
import 'package:alma_chat/Repository/user_repository.dart';
import 'package:alma_chat/Repository/vip_repository.dart';
import 'package:alma_chat/Service/storage_controller.dart';
import 'package:alma_chat/app_controller.dart';
import 'package:alma_chat/data/local_data_sources/room_gift_datasource.dart';
import 'package:alma_chat/data/local_data_sources/user_datasource.dart';
import 'package:alma_chat/data/remote_data_sources/base_datasource.dart';
import 'package:alma_chat/data/remote_data_sources/chat_datasource.dart';
import 'package:alma_chat/data/remote_data_sources/payment_datasource.dart';
import 'package:alma_chat/data/remote_data_sources/room_datasource.dart';
import 'package:alma_chat/data/remote_data_sources/room_gift_datasource.dart';
import 'package:alma_chat/data/remote_data_sources/support_chat_datasource.dart';
import 'package:alma_chat/data/remote_data_sources/telegram_datasource.dart';
import 'package:alma_chat/data/remote_data_sources/user_datasource.dart';
import 'package:alma_chat/data/remote_data_sources/vip_datasource.dart';
import 'package:alma_chat/data/remote_data_sources/music_datasource.dart';
import 'package:alma_chat/screen/room/controller/vip_controller.dart';
import 'package:alma_chat/screen/security/controller/security_controller.dart';
import 'package:alma_chat/screen/wallet/controllers/wallet_controller.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

import 'Repository/room_requests_repositry.dart';
import 'app_version.dart';

final sl = GetIt.instance;

initInjections() async {
  final inAppPurchase = InAppPurchase.instance;
  final String token = StorageController().accessToken;
  final Map<String, String> headers = {
    'Accept': 'application/json',
    'Authorization': 'Bearer $token',
    'x-localization': Get.locale == const Locale('ar') ? 'ar' : 'en',
    'x-version':AppVersion.appVersion
  };
  final Dio dio = Dio();
  dio.options = BaseOptions(headers: headers);
  sl.registerFactory<StorageController>(() => StorageController());
  sl.registerSingleton<InAppPurchase>(inAppPurchase);
  // register data sources
  sl.registerLazySingleton<BaseDataSource>(
      () => BaseDataSource(headers: headers, dio: dio));
  sl.registerSingleton<UserDataSource>(
      UserDataSource(storageController: sl<StorageController>(), dio: dio));
  sl.registerSingleton<ChatDataSource>(
      ChatDataSource(headers: headers, dio: dio));
  sl.registerSingleton<VipDatasource>(
      VipDatasource(headers: headers, dio: dio));
  sl.registerSingleton<RoomDataSource>(
      RoomDataSource(headers: headers, dio: dio));
  sl.registerSingleton<RoomGiftDataSource>(
      RoomGiftDataSource(dio: dio, headers: headers));
  sl.registerSingleton<LocalRoomGiftDataSource>(LocalRoomGiftDataSource());
  sl.registerSingleton<SupportChatDatasource>(
      SupportChatDatasource(dio: dio, headers: headers));
  sl.registerSingleton<TelegramDataSource>(TelegramDataSource(dio: dio));
  sl.registerSingleton<PaymentDataSource>(
      PaymentDataSource(dio: dio, headers: headers));
  sl.registerSingleton<MusicDatasource>(MusicDatasource(dio: dio));

  // local datasources
  sl.registerSingleton<LocalUserDataSource>(
      LocalUserDataSource(storageController: sl<StorageController>()));
  // register repositories
  sl.registerSingleton<UserRepository>(
      UserRepository(datasource: sl<UserDataSource>()));
  sl.registerSingleton<ChatRepository>(
      ChatRepository(source: sl<ChatDataSource>()));
  sl.registerSingleton<VipRepository>(
      VipRepository(remoteSource: sl<VipDatasource>()));
  sl.registerSingleton<AuthRepository>(AuthRepository(
      source: sl<UserDataSource>(), localSource: sl<LocalUserDataSource>()));
  sl.registerSingleton<RoomRepository>(
      RoomRepository(source: sl<RoomDataSource>()));
  sl.registerSingleton(RoomGiftRepository(
      localSource: sl<LocalRoomGiftDataSource>(),
      remoteSource: sl<RoomGiftDataSource>()));
      
  sl.registerSingleton<SupportChatRepository>(
      SupportChatRepository(source: sl<SupportChatDatasource>()));
  sl.registerSingleton<TelegramRepository>(
      TelegramRepository(source: sl<TelegramDataSource>()));
  sl.registerSingleton<PaymentRepository>(
      PaymentRepository(source: sl<PaymentDataSource>()));
      sl.registerSingleton<RoomMicsRequestsRepository>(
      RoomMicsRequestsRepository());
  sl.registerSingleton<MusicLibraryRepository>(
      MusicLibraryRepository(remoteSource: sl<MusicDatasource>()));
  sl.registerSingleton<AgencyRepository>(AgencyRepository());
//controllers
  Get.put(
      AppController(
          roomRepository: sl<RoomRepository>(),
          storageController: sl<StorageController>()),
      permanent: true);
  Get.put(VipController(), permanent: true);
  Get.put(SecurityController(), permanent: true);
  Get.put(WalletController(sl<InAppPurchase>(), sl<PaymentRepository>()),
      permanent: true);
  // Get.lazyPut(() => MusicLibraryController(sl<MusicLibraryRepository>()));
}
