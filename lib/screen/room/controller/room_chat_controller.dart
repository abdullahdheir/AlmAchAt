import 'dart:async';
import 'dart:io';

import 'package:alma_chat/Model/message_text.dart';
import 'package:alma_chat/Model/mic_request.dart';
import 'package:alma_chat/Model/user.dart';
import 'package:alma_chat/Model/user_settings.dart';
import 'package:alma_chat/Repository/room_repo.dart';
import 'package:alma_chat/Service/Config/urls.dart';
import 'package:alma_chat/Service/Debug/print.dart';
import 'package:alma_chat/app_controller.dart';
import 'package:alma_chat/injections.dart';
import 'package:alma_chat/screen/boom_game/controller/game_controller.dart';
import 'package:alma_chat/screen/home/screens/party/controller/party_controller.dart';
import 'package:alma_chat/screen/room/controller/gifts_room_controller.dart';
import 'package:alma_chat/screen/room/controller/music_controller.dart';
import 'package:alma_chat/screen/room/controller/music_library_controller.dart';
import 'package:alma_chat/screen/room/controller/room_transaction_controller.dart';
import 'package:alma_chat/screen/room/controller/room_user_operations.dart';
import 'package:alma_chat/screen/room/controller/user_list_controller.dart';
import 'package:alma_chat/screen/user_profile/create%20room/controller/create_room_controller.dart';
import 'package:alma_chat/widgets/loading_dialog.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart' hide SearchController;
import 'package:flutter/services.dart';
import 'package:flutter_mentions/flutter_mentions.dart';
import 'package:flutter_overlay_window/flutter_overlay_window.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:image_picker/image_picker.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:livekit_client/livekit_client.dart' as lk;
import 'package:livekit_client/livekit_client.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:wakelock/wakelock.dart';

import '../../../Model/public_gift.dart';
import '../../../Model/room.dart' as m;
import '../../../Model/room.dart';
import '../../../Repository/room_gift_repository.dart';
import '../../../Repository/room_requests_repositry.dart';
import '../../../Repository/telegram_repository.dart';
// import '../../../Service/Router/routes.dart';
import '../../../Repository/user_repository.dart';
import '../../../Service/Router/routes.dart';
import '../../../Service/util.dart';
import '../../search/controller/search_controller.dart';
import '../widgets/accpet_invite.dart';
import '../widgets/profile_room_card.dart';
import '../widgets/custom_dialog.dart';
import 'mixin/room_mixin.dart';

class RoomChatController extends GetxController
    with GetTickerProviderStateMixin, RoomMixin {
  double lastScrollPostion = 0.0;

  Rx<bool> hideComments = false.obs;

  final appController = Get.find<AppController>();
  // final boomGameController = Get.find<BoomGameController>();
  MusicLibraryController? _musicLibraryController;
  final telegramRepository = sl<TelegramRepository>();
  final storage = GetStorage();
  late Rx<m.Room?> room = Get.find<PartyController>().selectedRoom;
   final partyController = Get.find<PartyController>();
  final roomGiftRepository = sl<RoomGiftRepository>();
  final roomMicsRequestsRepository = sl<RoomMicsRequestsRepository>();
  late TabController tabController;
  final player = AudioPlayer();
  final RxBool _permissionsGranted = false.obs;
  final RxString _sessionId = ''.obs;
  final RxBool _onMic = false.obs;
  final RxBool showEmoji = false.obs;
  final RxBool _loading = true.obs;
  int? currentMicIndex;
  late Timer timer;
  final RxList<Uint8List> musicData = <Uint8List>[].obs;
  final RxList<Map<String, dynamic>> mentions = <Map<String, dynamic>>[].obs;
  final RxBool _showEditBox = false.obs;
  final RxBool textRtl = false.obs;
  RxList<PublicGift> bannerQueue = <PublicGift>[].obs;
  ScrollController? scrollController;

  Rx<PublicGift?> activeBanner = Rxn<PublicGift>();
  final RxString _token = ''.obs;
  List<String> emojiImgs = Utils.emojiImgs;
  final RxString selectedEmoji = ''.obs;
  final RxBool showingJoins = false.obs;
  final RxBool disabledGifs = false.obs;
  final RxBool muteAllSound = false.obs;
  final RxBool emojiset = false.obs;
  final RxInt emojisenderId = 0.obs;
  final RxString emoji = "".obs;
  final RxBool micMuted = false.obs;
  final RxBool showMembers = false.obs;
  final RxList<User> onMicUsers = <User>[].obs;
  final RxMap emojiSenders = {}.obs;
  User? emojiSender;
  final RxBool _showLevelUp = false.obs;
  final _uriCtrl = livekit_server;
  // final RxBool _playing = false.obs;
  Rx<Offset> tapDownPosition = (TapDownDetails().globalPosition).obs;
  final mentionKey = GlobalKey<FlutterMentionsState>();
  final RxBool _loadingGif = false.obs;
  final RxBool isMicRequestSend = false.obs;
  final bool _simulcast = true;
  bool isMicRequestsGet = false;
  final bool _adaptiveStream = true;

  final bool _dynacast = true;
  // final bool _busy = false;
  final bool _fastConnect = false;

  // This is for comments animations
  bool isCommentsVisible = true;

  // This is for music gif visibility
  final RxBool _isMusicGifVisible = false.obs;
  bool get isMusicGifVisible => _isMusicGifVisible.value;
  set isMusicGifVisible(value) => value;

  bool allMacTap = true;

  bool get loadingGif => _loadingGif.value;

  bool get showLevelUp => _showLevelUp.value;

  bool get loading => _loading.value;

  bool get onMic => _onMic.value;

  bool get showEditBox => _showEditBox.value;

  String get token => _token.value;

  MusicLibraryController get musicLibraryController {
    if (_musicLibraryController == null ||
        (_musicLibraryController?.initialized ?? true)) {
      _musicLibraryController = Get.find<MusicLibraryController>();
      _musicLibraryController?.roomChatController = this;
    }
    return _musicLibraryController!;
  }

  set showEditBox(bool value) => _showEditBox.value = value;
  RxList<Mic> mics = <Mic>[
    ///owner Mics
    Mic(index: 0),

    ///user Mics
    Mic(index: 1),
    Mic(index: 2),
    Mic(index: 3),
    Mic(index: 4),
    Mic(index: 5),
    Mic(index: 6),
    Mic(index: 7),
    Mic(index: 8),
    Mic(index: 9),
    Mic(index: 10),
    Mic(index: 11),
    Mic(index: 12),
    Mic(index: 13),
    Mic(index: 14),
  ].obs;

  final RxList<MessageText?> messages = <MessageText?>[].obs;
  final RxList<MicRequest?> MicRequests = <MicRequest?>[].obs;
  // late RxBool ownerOnMic;

  final RxBool _openComments = true.obs;

  RxBool get openComments => _openComments;
  late StreamSubscription<InternetConnectionStatus> internetCheaker;
  bool isPlaying = false;
  RxBool giftGifVisible = false.obs;
  RxBool isoptionsContainerVisable = false.obs;
  RxInt currentGifIndex = 0.obs;
  final kitRoom = lk.Room();
  EventsListener<RoomEvent>? kitListener;
  RxBool entranceVisible = false.obs;
  RxList<String> entranceGifs = <String>[].obs;
  RxList<User?> joiningMembers = <User?>[].obs;
  RxBool isBlocked = false.obs;
  final Rx<User?> _activeJoin = Rxn<User>();
  User? get activeJoin => _activeJoin.value;

  showOptionsContainer() {
    isoptionsContainerVisable.value = !isoptionsContainerVisable.value;
  }

  pickImage() async {
    XFile? pickedFile = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      maxWidth: 1800,
      maxHeight: 1800,
    );
    if (pickedFile != null) {
      String tempPathImg = pickedFile.path;
      Utils.openLoadingDialog();
      var res = await RoomRepository().imageServerPath(filePath: tempPathImg);
      Get.back();
      res.fold((l) {
        l.trim();
        sendMessage(message: l, type: 'img');
      }, (r) {
        Utils.showToast(r.message.toString());
      });
    }
  }

  // replaceWithEmojiSeat() {
  //   emojiset.value = true;
  //   Get.back();
  //   Future.delayed(Duration(seconds: 7)).then((value) {
  //     emojiset.value = false;
  //   });
  // }

//ارسال الايموجي عبر الشات تم اضافتها
  sendEmoji() async {
    final imagname = selectedEmoji.value;

    sendMessage(message: "emoji|${imagname}", type: 'text');
    Get.back();
    // final oldfile =  File('${tempDir.path}/$imagname');

    // if (oldfile.path.isEmpty) {
    //   final data = await rootBundle.load(selectedEmoji.value);

    //   final bytes = data.buffer.asUint8List();

    //   file = await File('${tempDir.path}/$imagname').writeAsBytes(bytes);
    // } else {
    //   file = oldfile;
    // }

    // Get.back();
  }

  addSystemMessage({required String msg, User? userToShow, Function? onTap}) {
    MessageText? systemMessage = MessageText(
      id: 1,
      text: msg,
      systemMessage: true,
      sender: userToShow ?? User(uID: -1, firstName: '', lastName: ''),
      onTap: onTap,
    );
    messages.add(systemMessage);
  }

  clearComments() {
    messages.clear();
    update();
  }

  openHideComment() {
    _openComments.toggle();
    refresh();
  }

  bool chkFreeMic(index) {
    if (index < 0) {
      return true;
    }
    final user = room.value?.members?.firstWhereOrNull(
        (element) => element.uID.toString() == mics[index].userUid);
    if (mics[index].userUid != null && user != null) {
      return false;
    }
    return true;
  }

  minimizeRoom() async {
    final status = await FlutterOverlayWindow.isPermissionGranted();
    if (status) {
      if (await FlutterOverlayWindow.isActive()) {
        keepInBackGround();
        Utils.back();
        return;
      }

      keepInBackGround();
      Utils.back();
    } else {
      await FlutterOverlayWindow.requestPermission();
    }
  }

  listener(data) {
    MessageText? newMessage = MessageText.fromJson(data);
    if (newMessage.sender == null) return;
    final user = room.value?.members
        ?.firstWhereOrNull((element) => element.id == newMessage.sender?.id);
    if (user == null) return;
    newMessage.sender = user;
    if ((newMessage.type == MessageType.dice ||
            newMessage.type == MessageType.roshambo ||
            newMessage.type == MessageType.lucknum) &&
        newMessage.payload != null) {
      if (data['data']['status'] == 'finished') {
        int index = -1;
        for (int i = 0; i < messages.length; i++) {
          if (messages[i]!.payload != null) {
            if (messages[i]!.payload['id'] == data['data']['id']) {
              index = i;
              break;
            }
          }
        }

        if (index != -1) {
          final message = messages[index];
          if (message == null) return;
          messages[index]?.payload = data['data'];
          // messages.removeAt(index);
          // message.payload = data['data'];
          // messages.insert(index, message);
          messages.refresh();
        }
      } else {
        messages.add(newMessage);
        messages.refresh();
      }
    } else {
      bool onmicSender = false;
      onMicUsers.forEach((element) {
        if (element.id == newMessage.sender!.id) {
          onmicSender = true;
        }
      });
      if (newMessage.text!.contains("emoji") && onmicSender) {
        //   print("helloxxxxxxxxxxxxxxxxx");//{newMessage.sender!.id!:newMessage.text!.split("|").last ,"setemoji":true}
        if (emojiSenders[newMessage.sender!.id] == null) {
          emojiSenders.putIfAbsent(
              newMessage.sender!.id,
              () =>
                  {"img": newMessage.text!.split("|").last, "setemoji": true});
        } else {
          emojiSenders
              .removeWhere((key, value) => key == newMessage.sender!.id);
          emojiSenders.putIfAbsent(
              newMessage.sender!.id,
              () =>
                  {"img": newMessage.text!.split("|").last, "setemoji": true});
        }

        print(emojiSenders[newMessage.sender!.id]);
        // emojiSender = newMessage.sender!;
        // log(newMessage.text);
        final emojisender = newMessage.sender!.id;
        selectedEmoji.value = newMessage.text!.split("|").last;
        // emojiset.value = true;
        Future.delayed(const Duration(seconds: 7)).then((value) {
          print(emojiSenders[emojisender]);
          emojiSenders.removeWhere((key, value) => key == emojisender);

          print(emojiSenders[emojisender]);
          // emojiset.value = false;
        });
      } else {
        messages.add(newMessage);
        messages.refresh();
      }
    }
  }

  joinKitRoom() async {
   
    try {
       await kitRoom
          .connect(
        _uriCtrl,
        token,
        roomOptions: RoomOptions(
          adaptiveStream: _adaptiveStream,
          dynacast: _dynacast,
          defaultVideoPublishOptions: VideoPublishOptions(
            simulcast: _simulcast,
          ),
          defaultScreenShareCaptureOptions: const ScreenShareCaptureOptions(
              useiOSBroadcastExtension: true, captureScreenAudio: true),
          defaultAudioCaptureOptions: const AudioCaptureOptions(
            noiseSuppression: true,
            echoCancellation: true,
            autoGainControl: false,
            highPassFilter: true,
            typingNoiseDetection: true,
          ),
          defaultAudioPublishOptions: const AudioPublishOptions(
            dtx: true,
            stopMicTrackOnMute: true,
          ),
        ),
        fastConnectOptions: _fastConnect
            ? FastConnectOptions(
                microphone: const TrackOption(enabled: true),
                camera: const TrackOption(enabled: false),
              )
            : null,);
      // ) .onError(
      //   (error, stackTrace) async {
      //     log('join room error $error');
      //     try {
      //       await leave();
      //       //  Get.back();
      //       // Get.delete<RoomChatController>();
      //     } catch (e) {
      //       log(e.toString());
      //     }
      //   },
      // );
    } catch (e) {
      log('join $e');
    }
  }

  internitLestiner() {
    internetCheaker = InternetConnectionChecker.createInstance()
        .onStatusChange
        .listen((event) async {
      if (event == InternetConnectionStatus.disconnected) {
        if(Get.currentRoute==AppRoute.ROOM_CHAT){
await leave();
        await kitRoom.disconnect();
        kitRoom.dispose();
        }
        
      } else if (event == InternetConnectionStatus.connected) {}
    });
  }

  keepInBackGround() {
    appController.activeRoom = true;
  }

  _initKitRoom() {
    kitListener = kitRoom.createListener(synchronized: true);
    kitRoom.addListener(_initParitcipants);
    kitListener?.on<RoomDisconnectedEvent>((p0) => joinKitRoom());
  }

  @override
  void onInit() {
    _initKitRoom();
    _showOverlay();
    internitLestiner();

    tabController = TabController(length: 3, vsync: this);
    Wakelock.enable();
    if (Get.arguments != null) {
      room.value = Get.arguments;
    }
    join();
    addSystemMessage(
        msg: room.value?.welcomeMessage ?? 'welcome in alma chat'.tr);
    initMusicController();
    log("Cover ${room.value?.cover}");
    super.onInit();
  }

  void toggleCommentsVisibility() {
    isCommentsVisible = !isCommentsVisible;
    // update();
  }

  String? getRoomCover() {
    log("Get room cover ${room.value?.cover}");
    return room.value?.cover;
  }

  initMusicController() async {
    Future.delayed(const Duration(milliseconds: 200), () {
      _musicLibraryController = Get.find<MusicLibraryController>();
    }).then((value) {
      _isMusicGifVisible.value = true;
    });
    // Future.delayed(const Duration(milliseconds: 700), () {
    //   _isMusicGifVisible.value = true;
    // });
  }

  _showOverlay() async {
    final status = await FlutterOverlayWindow.isPermissionGranted();
    if (!status) await FlutterOverlayWindow.requestPermission();
    FlutterOverlayWindow.showOverlay(
      enableDrag: true,
      height: 1,
      width: 1,
      overlayTitle: room.value?.name ?? '',
      flag: OverlayFlag.clickThrough,
      alignment: OverlayAlignment.centerLeft,
      visibility: NotificationVisibility.visibilitySecret,
      positionGravity: PositionGravity.right,
    );
  }

  void _onSpeakingChange() {
    // for (var participant in kitRoom.participants.values) {
    //   final micIndex =
    //       mics.indexWhere((element) => element.userUid == participant.identity);

    //   log("_onSpeakingChange $micIndex");

    //   if (micIndex != -1) {
    //     mics[micIndex].speaking = participant.isSpeaking;
    //     mics[micIndex].muted = participant.isMuted;

    //     if (mics[micIndex].muted!) {
    //       mics[micIndex].speaking = false;
    //     } else {
    //       mics[micIndex].speaking = participant.isSpeaking;
    //     }

    //     mics.refresh();
    //     refresh();
    //   }
    // }
  }

  _speakingListeners() {
    for (var participant in kitRoom.participants.values) {
      for (var t in participant.audioTracks) {
        if (muteAllSound.value) {
          t.unsubscribe();
        }
        final micIndex = mics
            .indexWhere((element) => element.userUid == t.participant.identity);
        if (micIndex != -1) {
          mics[micIndex].speaking = t.participant.isSpeaking;
          mics[micIndex].muted = t.participant.isMuted;
          mics[micIndex].isLockedFromOwner = t.participant.isDisposed;
          log("_speakingListeners {t.participant} ${t.participant} isSpeaking ${t.participant.isSpeaking} isMuted ${t.participant.isMuted}");
          if (mics[micIndex].muted == true) {
            mics[micIndex].speaking = false;
          } else {
            mics[micIndex].speaking = t.participant.isSpeaking;
          }
          mics.refresh();
          refresh();
        }
        t.participant.removeListener(_onSpeakingChange);
        t.participant.addListener(_onSpeakingChange);
      }
    }
  }

  _initParitcipants() {
    _speakingListeners();
  }

  Future<void> closeConnection() async {
    try {
      await kitListener?.dispose();
      kitRoom.removeListener(_initParitcipants);
      _token.value = '';
      await kitRoom.dispose();
    } catch (e) {
      sendTelegramMessage(e.toString());
      log('cant close connection\n$e');
    }
  }

  disposeRoom() {
    // musicLibraryController.deleteAllMusic();
   

    removeListeners();
    FlutterOverlayWindow.closeOverlay()
        .then((value) => log('STOPPED overlay: $value'));
    Get.delete<RoomChatController>(force: true);
    Get.delete<MusicController>(force: true);
    Get.delete<GiftsRoomController>(force: true);
    Get.delete<MusicLibraryController>(force: true);
    Get.delete<RoomUserOperationsController>(force: true);
    Get.delete<UserListController>(force: true);
    Get.delete<RoomTransactionController>(force: true);
    Get.delete<BoomGameController>(force: true);
    Get.delete<CreateRoomController>(force: true);
  }

  // refreshValues() {
  //   _permissionsGranted.value = false;
  //   _sessionId.value = '';
  //   _onMic.value = false;
  //   showEmoji.value = false;
  //   _loading.value = true;
  //   musicData.value = <Uint8List>[];
  //   mentions.value = <Map<String, dynamic>>[];
  //   _showEditBox.value = false;

  //   bannerQueue = <PublicGift>[].obs;

  //   activeBanner = Rxn<PublicGift>();

  //   selectedEmoji.value = '';
  //   showingJoins.value = false;
  //   disabledGifs.value = false;
  //   muteAllSound.value = false;
  //   emojiset.value = false;
  //   emojisenderId.value = 0;
  //   emoji.value = "";
  //   micMuted.value = false;
  //   showMembers.value = false;
  //   onMicUsers.value = <User>[];
  //   emojiSender = null;
  //   _showLevelUp.value = false;

  //   _playing.value = false;

  //   _loadingGif.value = false;

  //   // This is for comments animations
  //   isCommentsVisible = true;

  //   // This is for music gif visibility
  //   _isMusicGifVisible.value = false;
  //   timer.cancel();
  //   player.stop();
  //   player.dispose();
  // }

  Future<bool> leave() async {
   Wakelock.disable();
    showLoadingDialog(message: 'جار مغادرة الروم');
    await player.dispose();

    appController.room = null;
    await closeConnection();
    appController.leaveRoom(room.value!.uID);

    appController.activeRoom = false;
    Get.back();
    if (Get.currentRoute == AppRoute.ROOM_CHAT) {
      Get.back();
    }
    disposeRoom();
    if (Get.isDialogOpen!) {
      Get.back();
    }

    final partyContrller = Get.find<PartyController>();
    partyContrller.pageNumber.value = 1;
    partyContrller.isLoadingLiveRooms = true;
   
    partyContrller.getLiveRoomPagination();
    partyContrller.update();
    return true;
  }

  _onLeaveMic(data) async {
    int? micIndex = Utils.parse(data['mic']);
    final user = User.fromJson(data['user']);
    await _removeAfterChangeMic(micIndex: micIndex!, userUid: user.uID!);
  }

  leaveMic() async {
    _removeUserFromMic(
        userUid: appController.user!.uID!.toString(), sendEvent: true);
    mics.refresh();
    refresh();
    try {
      muteMic();
    } catch (e) {
      sendTelegramMessage(e.toString());
      log('mute mice exception');
      log(e);
    }
  }

  leaveMicAfterKick({required String userUid}) async {
    _removeUserFromMic(userUid: userUid, sendEvent: true);
    mics.refresh();
    refresh();
    if (appController.user!.uID!.toString() == userUid) {
      muteMic();
    }
  }

  _removeAfterChangeMic({required int userUid, int? micIndex}) async {
    if (micIndex != null) {
      if (mics[micIndex].userUid == userUid.toString()) {
        onMicUsers.removeWhere((element) =>
            element.uID.toString() == mics[micIndex].userUid.toString());
        mics[micIndex].userUid = null;
        mics[micIndex].muted = false;

        onMicUsers.refresh();
        mics.refresh();
        refresh();
      }
    } else {
      _removeUserFromMic(userUid: userUid.toString(), sendEvent: false);
    }
  }

  _removeUserFromMic({required String userUid, required bool sendEvent}) {
    final micIndex = mics.indexWhere((element) => element.userUid == userUid);
    if (micIndex != -1) {
      mics[micIndex].userUid = null;
      mics[micIndex].muted = false;
      if (userUid == _sessionId.value && sendEvent) {
        appController.leaveMic(mics[micIndex].index, room.value!.uID);
        _onMic.value = false;
      }
      mics.refresh();
    }
    onMicUsers.removeWhere((element) => element.uID.toString() == userUid);
    onMicUsers.refresh();
    refresh();
  }

  jumpOnMic({required int micIndex}) async {
    if (_loading.value) return;
    if (!_permissionsGranted.value) {
      if (await Permission.microphone.status.isGranted) {
        _permissionsGranted.value = true;
      } else if (await Permission.microphone.request().isGranted) {
        _permissionsGranted.value = true;
      }
    }
    if (_permissionsGranted.value) {
      appController.jumpOnMic(micIndex, room.value!.uID);
    } else {
      log('permissions not granted');
    }
  }

  isAdmin() {
    final member = room.value?.members
        ?.firstWhereOrNull((element) => element.id == appController.user?.id);

    if (member?.role == 'admin' || member?.role == 'owner') return true;
    return false;
  }

  sendMicRequest({
    required int micIndex,
    /*required int roomUid*/
  }) async {
    currentMicIndex = micIndex;
    if (isAdmin()) {
      jumpOnMic(micIndex: micIndex);
    } else {
      if (onMic) {
          Utils.showToast("غادر المايك الحالي اولا");
     
      } else {
        if (!isMicRequestSend.value) {
          Utils.openLoadingDialog();
          appController.requestMic(micIndex, room.value!.uID);
          isMicRequestSend.value = true;
          if (Get.isDialogOpen!) {
            Get.back();
          }
//  Get.dialog(InfoDialog(text: "requestsent".tr,));
        } else {
          Utils.showToast("تم ارسال طلب مسبقا ");
        }
      }
    }
  }

  isMember() {
    final member = room.value?.members
        ?.firstWhereOrNull((element) => element.id == appController.user?.id);

    if (member?.role != 'admin' && member?.role != 'owner') return true;
    return false;
  }

  micRequestsListener(data) {
    if (data["type"] == "new") {
      MicRequest? newRequest =
          MicRequest.fromJson(data["room_mic_request"], data["user"]);
      User user = User.fromJson(data["user"]);
      newRequest.copyWith(user: user);
      MicRequests.add(newRequest);
//   if(isAdmin()){
// Get.dialog( InfoDialog(text: "newrequest".tr,));
//   }
    } else if (data["type"] == "success") {
      if (data["user_id"] == appController.user!.id! && isMember()) {
        jumpOnMic(micIndex: data["mic_index"]);

// Get.dialog( InfoDialog(text: "requestaccepted".tr,));
        isMicRequestSend.value = false;
      }
      MicRequests.removeWhere((element) => element!.userId == data["user_id"]);
    } else if (data["type"] == "remove") {
      MicRequests.removeWhere(
          (element) => element!.id == data["room_mic_request_id"]);
      if (data["user_id"] == appController.user!.id! && isMember()) {
        isMicRequestSend.value = false;
        Get.dialog(InfoDialog(
          text: "requestrefuesed".tr,
        ));
      }
    }
  }

  Future getMicRequests() async {
    print(room.value!.id);
    if (!isMicRequestsGet) {
      Utils.openLoadingDialog();
      final response = await roomMicsRequestsRepository.getMicRequests(
          roomId: room.value!.id!);
      response.fold((l) {
        MicRequests.value = l;
        if (Get.isDialogOpen!) {
          Get.back();
        }
        isMicRequestsGet = true;
      }, (r) {
        print("object");
        print(r.message);
        MicRequests.value = [];
        if (Get.isDialogOpen!) {
          Get.back();
        }
        Get.dialog(const InfoDialog(
          text: "خطأ ما ، الرجاء المحاولة لاحقا",
        ));
      });
    }
  }

  approveOrDenyRequest({required MicRequest micRequest, required String type}) {
    print("hello");
    final micRequestId = micRequest.id;
    final roomUid = room.value!.uID;
    appController.approveOrDenyRequest(micRequestId, roomUid, type);
  }

  checkSelfJumpOnMicsView({required int micIndex}) async {
    User? tempUser = room.value?.members?.firstWhereOrNull(
        (element) => element.uID.toString() == mics[micIndex].userUid);
    if (tempUser?.uID != null) {
      displayProfileBottom(tempUser!);
    }
    refresh();
  }

  // handling jump on mic event
  _proccessJumpMic(data) async {
    if (data['status'] == 'error') {
    } else {
      switch (data['message']) {
        case 'full':
          break;
        case 'reserverd':
          break;
        case 'success_move':
          log('successfully moved from the mic: $data}');
          micMuted.value = micMuted.value;
         
          update();
          break;
        case 'success':
          try {
            _onMic.value = true;
            unMute();           
          } catch (e) {
            sendTelegramMessage(e.toString());
            log('um mute my mic error:$e');
          }
          break;
        default:
      }
    }
  }

  join() async {
    log('joining room');
    appController.client.on('join', joinListener);
    appController.client.on('message', listener);
    appController.client.on('jumpOnMic', _proccessJumpMic);
    appController.client.on('self_join', selfJoinListener);
    appController.client.on('jumpMic', _userJumpedOnMic);
    appController.client.on('updateRoom', _updateRoomEmitter);
    appController.client.on('leave', _onLeaveRoomHandler);
    appController.client.on('leave_mic', _onLeaveMic);
    appController.client.on('members', _initMembers);
    appController.client.on('join_error', _onErrorJoin);
    appController.client
        .on('room_gift_response', _onSendRoomGiftResponseHandler);
    appController.client.on('kick_mic', _onKickMicResponse);
    appController.client.on('blockOrKick', _onBlockOrKickUserResponse);
    appController.client.on('give_admin', _onGiveUserAdminResponse);
    appController.client.on('lock_mic', _onLockMicResponse);
    appController.client.on('invite_mic', _onInviteMicResponse);
    appController.client.on('accept_invite', _onAcceptInviteMicResponse);
    appController.client.on('level_up', _onLevelUp);
    appController.client.on('public_gift', _onPublicGif);
    appController.client.on('update_mic_request', micRequestsListener);
    appController.joinRoom(room.value!.uID);
  }

  removeListeners() {
    internetCheaker.cancel();
    
    appController.client.off('join');
    appController.client.off('message');
    appController.client.off('jumpOnMic');
    appController.client.off('self_join');
    appController.client.off('jumpMic');
    appController.client.off('leave');
    appController.client.off('updateRoom');
    appController.client.off('leave_mic');
    appController.client.off('members');
    appController.client.off('join_error');
    appController.client.off('room_gift_response');
    appController.client.off('kick_mic');
    appController.client.off('blockOrKick');
    appController.client.off('give_admin');
    appController.client.off('lock_mic');
    appController.client.off('invite_mic');
    appController.client.off('accept_invite');
    appController.client.off('level_up');
    appController.client.off('public_gift');
    appController.client.off('update_mic_request');
  }

  onMuteResponse(data) {
    int? micIndex = Utils.parse(data['index']);
    String? status = data['status'];
    if (micIndex != null) {
      if ((status ?? '') == 'mute') {
        mics[micIndex].muted = true;
        mics[micIndex].speaking = false;
      } else if ((status ?? '') == 'unMute') {
        mics[micIndex].muted = false;
      }
      mics.refresh();
      refresh();
    }
  }

  buildMentionItem(User user) {
    final data = user.toJson();
    data['id'] = user.uID?.toString();
    data['display'] = '${user.firstName} ${user.lastName}';
    return data;
  }

  _onLeaveRoomHandler(data) async {
    log("Leave room $data");
    String userUId = data['user']['UID'].toString();
    await _removeUserFromMic(userUid: userUId, sendEvent: true);
    mentions.removeWhere((element) => element['id'] == userUId);
    mentions.refresh();
    int lastMessageIndex = messages.length - 1;
    if ((messages[lastMessageIndex]?.systemMessage ?? false) &&
        messages[lastMessageIndex]?.text?.compareTo(
                ('${data['user']['first_name']} ${data['user']['last_name']} ') +
                    'left the room'.tr) ==
            0) {
      return;
    }
    addSystemMessage(
      msg: ('${data['user']['first_name']} ${data['user']['last_name']} ') +
          'left the room'.tr,
    );
    refresh();
    _changeLiveOnLeave(userUId);
  }

  _changeLiveOnLeave(uid) {
    onMicUsers
        .removeWhere((element) => element.uID.toString() == uid.toString());
    room.value?.members!
        .removeWhere((element) => element.uID.toString() == uid.toString());
  }

  muteMic() {
     kitRoom.localParticipant?.setMicrophoneEnabled(false);
    final index = mics.indexWhere(
        (element) => element.userUid == appController.user?.uID.toString());
    if (index != -1) {
      mics[index].muted = true;
      micMuted.value = true;
      mics.refresh();
      refresh();
    }
  }

  muteUserMic() {
       kitRoom.localParticipant?.setMicrophoneEnabled(false);
    final index = mics.indexWhere(
        (element) => element.userUid == appController.user?.uID.toString());
    if (index != -1) {
      mics[index].muted = true;
      micMuted.value = true;
      mics.refresh();
      refresh();
    }
  }

  unMute() async {
     await Future.delayed(const Duration(milliseconds: 100));
    final index = mics.indexWhere(
        (element) => element.userUid == appController.user?.uID.toString());
    if (index != -1) {
      mics[index].muted = false;
      micMuted.value = false;
      if (!kitRoom.localParticipant!.isMicrophoneEnabled()) {
        kitRoom.localParticipant?.setMicrophoneEnabled(true);
      }
      mics.refresh();
      refresh();
    }
  }

  muteOrUnMuteAllSound({required bool muteBool}) async {
    if (muteBool) {
      kitRoom.participants.forEach((key, value) {
        for (var element in value.audioTracks) {
          element.unsubscribe();
        }
      });
      musicLibraryController.isMusicMute = true;
      musicLibraryController.player.setVolume(0);
      muteAllSound.value = true;

      // for (var element in mics) {
      //   if ((element.userUid != appController.user?.uID.toString())) {
      //     element.muted = true;
      //   }
      // }
      // mics.refresh();

      refresh();
    } else {
      musicLibraryController.isMusicMute=false;
      musicLibraryController.player.setVolume(0.5);
   
      kitRoom.participants.forEach((key, value) {
        for (var element in value.audioTracks) {
          element.subscribe();
        }
      });
      muteAllSound.value = false;
      // for (var element in mics) {
      //   if ((element.userUid != appController.user?.uID.toString())) {
      //     element.muted = false;
      //   }
      // }
      // mics.refresh();
      refresh();
    }
  }

  User? getUserByUid({String? uid}) {
    final user = room.value?.members!
        .firstWhereOrNull((element) => element.uID.toString() == uid);
    return user;
  }

  String getFullNameByUid(uid) {
    String res = '';
    room.value?.members?.forEach((element) {
      if (element.uID.toString() == uid) {
        res = '${element.firstName} ${element.lastName}';
      }
    });
    return res;
  }

  _userJumpedOnMic(data) async {
    final micIndex = mics.indexWhere((element) => element.index == data['mic']);
    if (micIndex != -1) {
      log("_userJumpedOnMic $micIndex");
      log("_userJumpedOnMic $data");
      if (mics[micIndex].userUid == null) {
        for (var mic in mics) {
          if (mic.userUid == data['user']['UID'].toString()) {
            mic.userUid = null;
            mic.isLockedFromOwner = null;
            mic.muted = null;
            mic.speaking = null;
            kickUserFromMic(
                userUid: data['user']['UID'].toString(), index: mic.index!);
          }
        }
        mics[micIndex].userUid = data['user']['UID'].toString();
        mics[micIndex].muted = micMuted.value;

        if (micMuted.value) {
          mics[micIndex].speaking = !micMuted.value;
        }
        _speakingListeners();
        resetEmptyMics();

        final User? user = getUserByUid(uid: mics[micIndex].userUid);

        if (user != null &&
            (onMicUsers.indexWhere((element) => element.uID == user.uID) ==
                -1)) {
          onMicUsers.add(user);
        }
      }
    }

    if (muteAllSound.value) {
      muteOrUnMuteAllSound(muteBool: true);
    }
    onMicUsers.refresh();
    mics.refresh();
    refresh();
  }

  _updateRoomEmitter(data) async {
    log(".xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx");
    final roomEmitter = m.Room.fromJson(data['room']);

    if (roomEmitter.mics != room.value?.mics) {
      leaveMic();
    }

    log("Update room emitter $roomEmitter");
    room.value = room.value?.copyWith(
      name: roomEmitter.name,
      image: roomEmitter.image,
      status: roomEmitter.status,
      type: roomEmitter.type,
      mics: roomEmitter.mics,
      members: roomEmitter.members,
      welcomeMessage: roomEmitter.welcomeMessage,
      pinnedMessage: roomEmitter.pinnedMessage,
      // cover: roomEmitter.cover,
    );
    emptyMics();
    // updateRoomMics(3);
    room.refresh();
    mics.refresh();
  }

  resetEmptyMics() {
    for (var mic in mics) {
      if (mic.userUid == null) {
        mic.muted = null;
        mic.speaking = null;
        // mic.isLockedFromOwner = null;
      }
    }
  }

  emptyMics() {
    for (var mic in mics) {
      mic.userUid == null;
      mic.muted = null;
      mic.speaking = null;
      mic.isLockedFromOwner = null;
    }
  }

  _initMembers(data) {
    if (!loading) return;
    room.value!.members = [];
    mentions.value = [];
    for (var item in data['data']['members']) {
      User user = User.fromJson(item);
      user.role = item['role'] != null ? item['role']['guard_name'] : null;
      room.value!.members!.add(user);
      final data = buildMentionItem(user);
      mentions.add(data);
    }

    room.refresh();
    List<Mic?> micList = <Mic?>[];

    for (var item in data['data']['mic_list']) {
      Mic? micItem = Mic.fromJson(item);
      micList.add(micItem);
      for (var mic in mics) {
        if (mic.index == micItem.index) {
          mic.deepCopy(micItem);
          if (micItem.userUid != null) {
            final User? user = getUserByUid(uid: micItem.userUid);
            final check = onMicUsers.firstWhereOrNull(
                (element) => element.uID.toString() == micItem.userUid);
            if (check == null && user != null) {
              onMicUsers.add(user);
            }

            mic.userUid = micItem.userUid;
          }
        }
      }
    }
    for (var setting in data['data']['locked_mics']) {
      int? micLocked = Utils.parse(setting['mic_index']);
      for (int i = 0; i < mics.length; i++) {
        if (mics[i].index == micLocked) {
          mics[i].isLockedFromOwner = true;
        }
      }
    }
    onMicUsers.refresh();
    mics.refresh();
    refresh();

    _onMic.value = false;
    _loading.value = false;
    refresh();
  }

  selfJoinListener(data) async {
    if (!loading) return;
    if (data['settings'] != null && data['settings'].isNotEmpty) {
      room.value?.owner?.settings = [];
      for (var item in data['settings']) {
        room.value?.owner?.settings?.add(UserSetting.fromJson(item));
      }
    }
    updateBGRoom();
    appController.room = room.value;
    if (loading) {
      if (data['sid'] != null) {
        _sessionId.value = data['sid'];
      }
      if (data['token'] != null) {
        _token.value = data['token'];
        await joinKitRoom();
      }
    }
    refresh();
  }

  sendTelegramMessage(message) {
    telegramRepository.sendMessage(user: appController.user!, message: message);
  }

  joinListener(data) async {
    _addMemberIfNotExist(data['data'], int.tryParse(data['sid']),
        withMessage: true);
  }

  myUpdateRole() {
    for (int i = 0; i < (room.value?.members?.length)!; i++) {
      if (room.value?.members?[i].uID.toString() ==
          appController.user?.uID.toString()) {
        appController.user?.role = room.value?.members?[i].role;
      }
    }
  }

  updateBGRoom() {
    UserSetting? tempUserSettings = room.value?.owner?.settings
        ?.firstWhereOrNull((element) => element.key == 'background');
    room.value?.cover = tempUserSettings?.value;
  }

  _addEntranceToGifQueue(String value) {
    try {
      final gifController = Get.find<GiftsRoomController>();
      gifController.addGifToQueue(value);
    } catch (e) {}
  }

  _addMemberIfNotExist(userMap, sid, {bool withMessage = false}) async {
    User user = User.fromJson(userMap);
    print(userMap);
    user.role = userMap['role'] != null ? userMap['role']['guard_name'] : null;
    final index = room.value?.members?.indexWhere(
        (element) => element.uID.toString() == userMap['UID'].toString());
    if (index != -1) {
      room.value?.members?.removeAt(index!);
    }
    if (userMap == null || sid == null) return;
    if (user.isEmpty()) {
      return;
    }
    if (user.uID == room.value?.owner?.uID) {
      //update background for exist members
      room.value?.owner = user;
      updateBGRoom();
    }

    UserSetting? userEntrance = user.settings
        ?.firstWhereOrNull((element) => element.key == 'enterance');
    if (userEntrance != null && withMessage) {
      _addEntranceToGifQueue(userEntrance.value!);
    }
    user.sid = sid!;
    user.live = 1;
    room.value!.members!.add(user);
    mentions.insert(0, buildMentionItem(user));
    mentions.refresh();
    room.refresh();

    myUpdateRole();

    sendPlayToJoinedMember(user);
    if (withMessage) {
      addSystemMessage(
          msg: '${Utils.fullName(user: user)} ${"joined the room".tr}',
          onTap: () {
            displayProfileBottom(user);
          });
      // joiningMembers.add(user);
      // if (!showingJoins.value) {
      //   initJoiningTimer();
      //   showingJoins.value = true;
      // }
    }
    refresh();
    musicLibraryController.sendPlayForNewMember(user);
  }

  displayProfileBottom(User user) {
    showModalBottomSheet(
        backgroundColor: Colors.transparent,
        context: Get.context!,
        builder: (context) {
          return ProfileRoomCard(
            member: (user),
            micIndex: -1,
          );
        });
  }

  sendMessage(
      {BuildContext? context,
      String? message,
      Map? data,
      String? type,
      bool clearMessage = true}) {
    final textController = mentionKey.currentState?.controller;
    String? msg = message ?? textController?.text;

    if (msg != null && (msg != '' || data != null)) {
      appController.sendMessage(
        message: msg,
        roomId: room.value!.uID!,
        data: data,
        type: type,
      );
      if (clearMessage) textController?.clear();
      if (scrollController != null) {
        if (scrollController!.hasClients) {
          Utils.maxScrollController(scrollController!);
        }
      }
    }
  }

  _onErrorJoin(data) {
    if (data['status'] == 'blocked') {
      Utils.showToast("انت محظور من هذه الغرفة");
      isBlocked.value = true;
      leave();
      return;
    } else {
      //TODO handle another types of error in join (locked)
    }
  }

  _onSendRoomGiftResponseHandler(data) {
    if (data['status'] == 'success') {
      appController.user?.coins = Utils.parse(data['coins']);
      appController.updateUser(newUser: appController.user);
    }
  }

  _onKickMicResponse(data) async {
    User? kickedUser = User.fromJson(data['kicked_user']);
    User? admin = User.fromJson(data['admin']);
    int micIndex = data['mic_index'];
    await leaveMicAfterKick(userUid: kickedUser.uID.toString());
    addSystemMessage(
        msg: '${admin.firstName ?? ''} ${admin.lastName ?? ''} ${"kicked".tr} '
            '${kickedUser.firstName ?? ''} ${kickedUser.lastName ?? ''} '
            '${"from mic".tr} $micIndex');
  }

  kickUserFromMic({required String userUid, required int index}) async {
    appController.client
        .emit('kick_mic', {'mic_index': index, 'room_uid': room.value!.uID});
    // await _removeUserFromMic(userUid: userUid, sendEvent: true);
    // _changeLiveOnLeave(userUid);
  }

  updateRoomMics(int newMicsCount) {
    // Map<int, String> activeUserUids = {};

    for (int i = 0; i < 9; i++) {
      appController.client
          .emit('kick_mic', {'mic_index': i, 'room_uid': room.value?.uID});
    }

    // activeUserUids.forEach((key, value) {
    //   appController.client
    //       .emit('kick_mic', {'mic_index': key, 'room_uid': room.value?.uID});
    // });

    // for (var activeUser in activeUserUids) {}

    // TODO: Fix the following function

    // Emit message to kick other mics
    // for (var mic in mics) {
    //   if (mic.userUid != null &&
    //       !activeUserUids.contains(mic.userUid) &&
    //       mic.index != null) {
    //     appController.client.emit(
    //         'kick_mic', {'mic_index': mic.index, 'room_uid': room.value!.uID});
    //   }
    // }
  }

  _onBlockOrKickUserResponse(data) async {
    User? kickedUser = User.fromJson(data['user']);
    String userUid = (kickedUser.uID)!.toString();
    if (data['type'] == 'kick') {
      addSystemMessage(
          msg: '${"user".tr}: ${kickedUser.firstName ?? ''} '
              '${kickedUser.lastName ?? ''} ${"kicked".tr}');
    } else {
      //
      if (data['type'] == 'un_block') {
        addSystemMessage(
            msg: '${"user".tr}: ${kickedUser.firstName ?? ''} '
                '${kickedUser.lastName ?? ''} ${"unblocked successfully".tr}');
      } else {
        addSystemMessage(
            msg: '${"user".tr}: ${kickedUser.firstName ?? ''} '
                '${kickedUser.lastName ?? ''} ${"blocked".tr}');
      }
    }

    if (appController.user?.uID.toString() == userUid) {
      leaveMic();
      leave();
      Utils.back();
      if (data['type'] == 'kick') {
        Get.snackbar(
          'Kicked:',
          'you have been kicked from this room',
          snackPosition: SnackPosition.BOTTOM,
          duration: const Duration(seconds: 2),
        );
      } else {
        Get.snackbar(
          'Blocked:',
          'you have been Blocked from this room',
          snackPosition: SnackPosition.BOTTOM,
          duration: const Duration(seconds: 2),
        );
      }
    }
  }

  _onGiveUserAdminResponse(data) {
    User? tempUser = User.fromJson(data['user']);
    String userUid = tempUser.uID.toString();
    UserListController userListController = Get.find<UserListController>();

    if (data['type'] == 'give') {
      if (userUid == appController.user?.uID.toString()) {
        appController.user?.role = 'admin';
      }
      addSystemMessage(
          msg: '${"user".tr}: ${tempUser.firstName ?? ''} '
              '${tempUser.lastName ?? ''} ${"promoted to admin".tr}');
    } else {
      if (userUid == appController.user?.uID.toString()) {
        appController.user?.role = null;
      }
      addSystemMessage(
          msg: '${"user".tr}: ${tempUser.firstName ?? ''} '
              '${tempUser.lastName ?? ''} ${"demoted to user".tr}');
    }

    for (int i = 0; i < (room.value?.members?.length)!; i++) {
      if (room.value?.members?[i].uID.toString() == userUid) {
        if (data['type'] == 'give') {
          room.value?.members?[i].role = 'admin';
          userListController.adminsList.add(room.value?.members?[i]);
        } else {
          room.value?.members?[i].role = null;
          userListController.adminsList.removeWhere(
              (element) => element?.uID == room.value?.members?[i].uID);
        }
      }
    }
    userListController.adminsList.refresh();
  }

  _onLockMicResponse(data) {
    int micIndex = data['mic'];
    final mic = mics.firstWhereOrNull((element) => element.index == micIndex);
    if (mic != null) {
      if (data['type'] == 'lock') {
        mic.isLockedFromOwner = true;
      } else {
        mic.isLockedFromOwner = false;
      }
      mics.refresh();
      refresh();
    }
  }

  _onInviteMicResponse(data) {
    int micIndex = data['mic'];
    User? invitedUser = User.fromJson(data['invited_user']);
    if (invitedUser.uID == appController.user?.uID) {
      if (!(Get.isDialogOpen ?? false)) {
        Get.dialog(acceptInviteToMic(micIndex: micIndex, room: (room.value)!));
      }
    }
  }

  _onAcceptInviteMicResponse(data) {
    log('on accept invite: $data');
  }

  _onLevelUp(data) async {
    _showLevelUp.value = true;
    refresh();
    Future.delayed(const Duration(seconds: 3), () {
      _showLevelUp.value = false;
      refresh();
    });
  }

  goToRoomFromPublicGift({String? roomUid}) async {
    if (room.value?.uID.toString() != roomUid && roomUid != null) {
      leave();
      SearchPageController searchController = SearchPageController();
      await searchController.searchRoomById(roomUid);
    }
  }

  _onPublicGif(data) {
    final gift = PublicGift.fromJson(data);
    if (activeBanner.value == null) {
      activeBanner.value = gift;
    } else {
      bannerQueue.add(gift);
      bannerQueue.refresh();
    }
    getNextBanner();
  }

  Future<void> getNextBanner() async {
    if (disabledGifs.value) {
      bannerQueue.clear();
      bannerQueue.refresh();
      activeBanner = Rxn(PublicGift());
      refresh();
      return;
    }
    await Future.delayed(const Duration(seconds: (6)), () async {
      activeBanner = Rxn<PublicGift>();
      refresh();
      await Future.delayed(const Duration(milliseconds: 200));
      if (bannerQueue.isEmpty) return;
      activeBanner.value = bannerQueue[0];
      bannerQueue.removeAt(0);
      bannerQueue.refresh();
      refresh();
      getNextBanner();
    });
  }

  showBottomBox() {
    _showEditBox.value = true;
    // refresh();
  }

  hideBottomBox(BuildContext context) {
    _showEditBox.value = false;
    FocusScope.of(context).unfocus();
    // refresh();
  }

  mentionSomeOne(String name) {
    mentionKey.currentState?.controller?.text = '@$name \n';

    refresh();
  }

  initJoiningTimer() async {
    if (joiningMembers.isNotEmpty) {
      _activeJoin.value = joiningMembers[0];
      joiningMembers.removeAt(0);
      await Future.delayed(const Duration(milliseconds: 1500));
      initJoiningTimer();
    } else {
      _activeJoin.value = null;
      showingJoins.value = false;
    }
    refresh();
  }

  updateCover(String img) {
    room.value!.cover = img;
  }

  Future getUserById() async {
    Utils.openLoadingDialog();
    final AppController appController = Get.find<AppController>();

    var res = await UserRepository().getUserByID(appController.user!.id);
    res.fold((l) {
      // log('User:${user.value.vip}');
      // log('new User:${fullUser.value?.user?.uID},${fullUser.value?.user?.firstName}');
      appController.updateUser(newUser: l.user);
      Get.back();
    }, (r) {
      Get.back();
      Utils.openSnackBar(title: '${r.type}', message: '${r.message}');
    });
  }
  // currentUserMic(){
  //  onMicUsers
  // }
}
