import 'dart:async';
import 'dart:convert';
import 'package:alma_chat/Model/country.dart';
import 'package:alma_chat/Model/room_type.dart';
import 'package:alma_chat/Model/user.dart';
import 'package:alma_chat/Service/Config/server.dart';
import 'package:alma_chat/Service/Debug/print.dart';
import 'package:alma_chat/Service/storage_controller.dart';
import 'package:alma_chat/screen/direct_support/controllers/direct_support_controller.dart';
import 'package:alma_chat/screen/home/controller/bottom_bar_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:socket_io_client/socket_io_client.dart' as io;
import 'Model/room.dart';
import 'Model/support_chat_message.dart';
import 'Repository/room_repo.dart';
import 'Repository/user_repository.dart';
import 'Service/Router/routes.dart';
import 'Service/SystemMessage.dart';
import 'Service/util.dart';
import 'widgets/in_app_notification.dart';

class AppController extends GetxController {
  final RoomRepository roomRepository;
  final StorageController storageController;
  AppController(
      {required this.roomRepository, required this.storageController});
  final Rx<User?> _user = User().obs;
  final messageController = TextEditingController();

  set setUser(User? value) {
    _user.value = value;
    _user.refresh();
  }

  late io.Socket client;

  // final _storage = GetStorage();
  final RxString token = ''.obs;
  final RxInt userId = 0.obs;
  final RxString _sessionId = ''.obs;
  Room? room;

  RxString title = ''.obs;

  User? get user => _user.value;

  String get sessionId => _sessionId.value;

  final RxBool _activeRoom = false.obs;

  bool get activeRoom => _activeRoom.value;

  set activeRoom(bool value) => _activeRoom.value = value;

  RxList<Country?> allCountries = <Country?>[].obs;
  RxList<RoomType?> allRoomTypes = <RoomType?>[].obs;

  FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  @override
  Future<void> onInit() async {
    super.onInit();
    initInternetConnectionListener();
    _requestPermissions();
    await fetchCountries();
    try {
      _user.value = User.fromJson(jsonDecode(StorageController().user));
    } catch (e) {
      log('empty user:$e');
    }
    await connect();
  }

  var connectionStatus = 0.obs;
  late StreamSubscription<InternetConnectionStatus> _listener;

  onSystemMessage(data) {
    final message = data['message'];
    final action = data['action'];
    final callback = SystemMessage.getActionCallback(action);
    showInAppNotification(message: message, action: callback);
  }

  unreadMessagesCountEmitter(data) {
    print("Unread messages count: ");
    if (data == null) return;
    Utils.printAll(data.toString());
    if (data['unreadMessagesCount'] != null) {
      final bottomController = Get.find<BottomController>();
      if (bottomController.initialized) {
        bottomController.unreadMessagesCount.value =
            data['unreadMessagesCount'];
        log("This is unread messages count: ${bottomController.unreadMessagesCount.value}");
        bottomController.update();
      }
    }
  }

  void initInternetConnectionListener() {
    _listener = InternetConnectionChecker()
        .onStatusChange
        .listen((InternetConnectionStatus status) {
      switch (status) {
        case InternetConnectionStatus.connected:
          connectionStatus.value = 1;
          connectionStatus.refresh();
          break;
        case InternetConnectionStatus.disconnected:
          connectionStatus.value = 0;
          connectionStatus.refresh();
          break;
      }
    });
  }

  @override
  void onClose() {
    _listener.cancel();
  }

  updateUser({User? newUser}) {
    _user.value = User().deepCopy(newUser: newUser);
    StorageController().user = _user.value?.userToString;
  }

  _requestPermissions() async {
    if (!await Permission.microphone.status.isGranted) {
      await Permission.microphone.request();
    }
  }

  closeConnection() {
    client.disconnect();
    client.dispose();
    client.clearListeners();
    log('disconnected');
  }

  connect() {
    token.value = StorageController().accessToken;
    client = io.io(
      // "https://socket.alma-chat.com/",
        "http://$host:$port",
        io.OptionBuilder()
            .setTransports(['websocket'])
            .setQuery({'token': storageController.accessToken})
            .enableForceNew()
            .enableForceNewConnection()
            .build());

    client.onConnect((data) {
      log('connected to server');

      client.emit('update_session', {'token': token.value});

      ///reConnectToRoom
      try {
        log('rejoining the room');
        log(room?.name);

        if (room == null) return;

        client.emit('rejoin', {'room_uid': room!.uID});
        if (Get.currentRoute != AppRoute.ROOM_CHAT) {
          Get.toNamed(AppRoute.ROOM_CHAT);
        }
        log('reJoin Room');
      } catch (e) {
        log('no room to join $e');
      }

      // TODO: add emit to uodate_session
    });

    client.onConnectError((data) => log('connection failed $data'));

    client.on('connect_success', (data) {
      log(data);
    });

    client.on('update_session', (data) {
      log("This is a new session");
      log(data);
    });
    // log('when connect user token:\n${token.value}');

    client.on('system_message', onSystemMessage);
    client.on('support_chat', onSupportChatMessage);

    // add a listener to the unread messages count
    client.on('unread_messages_count', unreadMessagesCountEmitter);
  }

  Future<List<Country?>> fetchCountries() async {
    allCountries.value = <Country?>[];
    final result = await roomRepository.allCountries();
    result.fold((l) {
      allCountries.addAll(l);
      return allCountries;
    }, (r) {
      Utils.showToast(r.message!);
      return allCountries;
    });
    return allCountries;
  }

  getFlagFromOwnerCountryId(int? idx) {
    String res = '';
    for (var element in allCountries) {
      if (element?.id == idx) {
        res = element!.flag!;
      }
    }
    return res;
  }

  Future<List<RoomType?>> fetchRoomTypes() async {
    final result = await roomRepository.getRoomTypes();
    result.fold((l) {
      allRoomTypes.add(RoomType(id: 0, nameAr: 'الكل', nameEn: 'All'));
      allRoomTypes.addAll(l);
    }, (r) {
      Utils.showToast(r.message!);
      return allRoomTypes;
    });
    return allRoomTypes;
  }

  joinRoom(roomUID) {
    client.emit('join', {'room_uid': roomUID});
  }

  leaveRoom(roomUid) {
    client.emit('leave', {'room_uid': roomUid});
  }

  muteMyMic({required int roomUid, required String status}) {
    // log('mute my mic APPCont');
    client.emit('mute_mic', {'room_uid': roomUid, 'status': status});
  }
    changeVolume({required int roomUid, required double vol}) {
    // log('mute my mic APPCont');
    client.emit('update_music_volume', {'room_uid': roomUid, 'volume': vol});
  }

  sendMessage(
      {required String message,
      required int roomId,
      String? type,
      Map? data,
      String? markups}) {
    client.emit('message', {
      'message': message,
      'room_uid': roomId,
      'data': data,
      'type': type,
    });
  }

  sendData(data, roomId, uid) {
    client.emit('data', {'room_uid': uid, 'data': data, 'uid': uid});
  }

  jumpOnMic(mic, roomId) {
    client.emit('jumpOnMic', {'room_uid': roomId, 'mic': mic});
  }
 requestMic(mic, roomUid ) {

    client.emit('request_mic', {'room_uid': roomUid, 'mic_index': mic,'user_id': user!.id,});
  }
  approveOrDenyRequest(micRequestId, roomUid ,type) {
    client.emit('update_room_mic_request', {'room_uid': roomUid, 'room_mic_request_id': micRequestId,'status': type,});
  }
  kickMic({
    required int roomUid,
    required int micIndex,
  }) {
    client.emit('kick_mic', {'room_uid': roomUid, 'mic_index': micIndex});
  }

  lockMic({
    required int roomUid,
    required int micIndex,
    required String type,
  }) {
    client
        .emit('lock_mic', {'room_uid': roomUid, 'mic': micIndex, 'type': type});
  }

  inviteMic({
    required int roomUid,
    required int userUid,
    required int micIndex,
  }) {
    log('invite_mic for user: $userUid in $roomUid on mic: $micIndex');
    client.emit('invite_mic',
        {'user_uid': userUid, 'room_uid': roomUid, 'mic': micIndex});
  }

  acceptInviteMic({
    required int roomUid,
    required int micIndex,
  }) {
    client.emit('accept_invite', {'room_uid': roomUid, 'mic_index': micIndex});
  }

  blockOrKickUser({
    required int roomUid,
    required int userUid,
    required String type,
  }) {
    client.emit('blockOrKick',
        {'room_uid': roomUid, 'user_uid': userUid, 'type': type});
  }

  leaveMic(index, roomId) {
    log('app controller leave mic');
    client.emit('leave_mic', {'room_uid': roomId, 'mic_index': index});
  }

  unSubscribeData() {
    client.off('data');
  }

  sendMusicBytes(roomId, bytes) {
    client.emit('music', {'room_uid': roomId, 'data': bytes});
  }

  final RxBool inLiveRoom = false.obs;

  @override
  Future<void> refresh() async {
    super.refresh();
    initInternetConnectionListener();
    _requestPermissions();
    await fetchCountries();
    try {
      _user.value = User.fromJson(jsonDecode(StorageController().user));
    } catch (e) {
      log('empty user:$e');
    }
    await connect();
  }

  onSupportChatMessage(data) {
    log('support chat message $data');
    try {
      final controller = Get.find<DirectSupportController>();
      SupportChatMessage message = SupportChatMessage.fromJson(data["data"]);
      print(message.senderId);
      controller.messages.insert(0,message);
      controller.messages.refresh();
      controller.maxScrollController();
    } catch (e) {
      showNotificationWithTitleAndMessage(
          title: 'Direct Support'.tr,
          message: data['message'],
          action: () {
            Get.toNamed(AppRoute.DIRECT_SUPPORT);
          });
    }
  }
  updateUserFromDataBase() async {
   

    var res = await UserRepository().getUserByID(user!.id);

    res.fold((l) {
     
      // log('User:${user.value.vip}');
      // log('new User:${fullUser.value?.user?.uID},${fullUser.value?.user?.firstName}');
      updateUser(newUser: l.user);
    }, (r) {
      print(r.message);
      Utils.openSnackBar(title: '${r.type}', message: '${r.message}');
    });
  }
}