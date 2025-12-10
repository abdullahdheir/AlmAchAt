import 'package:alma_chat/Model/room_gifts.dart';
import 'package:alma_chat/Model/user.dart';
import 'package:alma_chat/Repository/room_repo.dart';
import 'package:alma_chat/app_controller.dart';
import 'package:alma_chat/injections.dart';
import 'package:alma_chat/screen/room/controller/room_chat_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:svgaplayer_flutter/svgaplayer_flutter.dart';

import '../../../Model/room_gift_category.dart';
import '../../../Service/Debug/print.dart';
import '../../../Service/util.dart';
import '../widgets/no_enough_coins.dart';

class GiftsRoomController extends GetxController
    with GetTickerProviderStateMixin {
  final RoomRepository repository;

  final RxInt giftsCounter = 1.obs;
  AppController appController = Get.find<AppController>();
  RoomChatController? roomController;
  final bool isPostsGifts;
  final RxList<RoomGiftCategory?> giftsCategories = <RoomGiftCategory?>[].obs;
  final RxInt selectedCategory = 0.obs;
  final RxList<RoomGifts?> allGifts = <RoomGifts?>[].obs;
  final RxBool isLoading = true.obs;
  final RxBool giftsLoading = true.obs;
  final Rx<RoomGifts?> selectedGift = RoomGifts().obs;
  final RxList<int?> selectedUsersUid = <int>[].obs;
  final Rx<int> allPrice = 0.obs;
  RxList<String> gifQueue = <String>[].obs;
  RxString activeGift = ''.obs;
  late SVGAAnimationController animationController;
  RxBool disabledGifs = false.obs;

  GiftsRoomController(this.repository, {this.isPostsGifts = false});

  @override
  void onInit() {
    roomController = isPostsGifts ? null : Get.find<RoomChatController>();
    _initGifAnimationController();
    _initListeners();
    getRoomGiftsCategories();
    super.onInit();
  }

  _initGifAnimationController() {
    animationController = SVGAAnimationController(vsync: this);
    animationController.addStatusListener(_animationControllerStatusListener);
    log('gift animation controller has been initialized');
  }

  _animationControllerStatusListener(AnimationStatus status) {
    if (status == AnimationStatus.completed) {
      animationController.reset();
      _loadGiftAnimation();
    }
  }

  _initListeners() {
    appController.client.on('room_gift', _onSendRoomGiftHandler);
  }

  _sendRoomGift(
      {required int roomUid,
      required List<int?> acceptorsUid,
      required int giftId,
      required int quantity}) {
    appController.client.emit('room_gift', {
      'room_uid': roomUid,
      'acceptor_uid': acceptorsUid,
      'gift_id': giftId,
      'quantity': quantity,
    });
  }

  _onSendRoomGiftHandler(data) async {
    roomController = Get.find<RoomChatController>();
    User? donor = User.fromJson(data['donor']);
    User? acceptor = User.fromJson(data['acceptor']);
    RoomGifts? gift = RoomGifts.fromJson(data['gift']);
    int quantity = data['quantity'];

    double total =
        (gift.price! * quantity) + (roomController!.room.value?.coins ?? 0);
    roomController!.room.value?.coins = total;
    log('new room coins $total');
    roomController!.addSystemMessage(
        msg:
            '${donor.firstName ?? ''} ${donor.lastName ?? ''} ${"send gift".tr} '
            '${Utils.crossLang(ar: gift.nameAr, en: gift.nameEn)}'
            ', X$quantity '
            '${"to".tr} '
            '${acceptor.firstName} ${acceptor.lastName} ');

    if (gift.gif != null) {
      addGifToQueue(gift.gif!);
    }
    refresh();
  }

  addGifToQueue(String url) {
    if (disabledGifs.value) return;
    if (activeGift.value.isEmpty) {
      log('xxx $url');
      activeGift.value = url;
      _loadGiftAnimation();
    } else {
      gifQueue.add(url);
      gifQueue.refresh();
    }
    refresh();
  }

  _loadGiftAnimation() async {
    try {
      if (activeGift.value.isEmpty) {
        animationController.videoItem = null;
        animationController.reset();
        refresh();
        return;
      }
      final vedioItem = await SVGAParser.shared
          .decodeFromURL(activeGift.value)
          .onError((error, stackTrace) => getNextGiftGif());
      log('gif animation loaded');
      animationController.videoItem = vedioItem;

      animationController.forward().whenComplete(getNextGiftGif);
    } catch (e) {
      log('failed to load animation $e');
    }
  }

  sendGift() {
    if (checkIfCanShowSend() && checkIfCanSend()) {
      _sendRoomGift(
          roomUid: (roomController!.room.value?.uID)!,
          acceptorsUid: selectedUsersUid,
          giftId: (selectedGift.value?.id)!,
          quantity: giftsCounter.value);
    } else {
      log("can't send gifts".tr);
    }
    if (Get.isDialogOpen!) Get.back();
    selectedUsersUid.clear();
  }

  checkIfCanShowSend() {
    if (selectedUsersUid.isEmpty || selectedGift.value?.id == null) {
      return false;
    }
    return true;
  }

  checkIfCanSend() {
    if (giftsCounter.value == 0) {
      return false;
    }
    if ((appController.user?.coins ?? 0) < allPrice.value) {
      Get.back();
      Get.dialog(
        NoEnoughCoin(),
        barrierDismissible: false,
      );
      return false;
    }
    return true;
  }

  updateSelectedGift({required RoomGifts gift}) {
    if (selectedGift.value?.id == gift.id) {
      selectedGift.value = RoomGifts();
    } else {
      selectedGift.value = RoomGifts().deepCopy(roomGift: gift);
    }
    updateAllPrice();
  }

  updateSelectedUser({required int? userUid}) {
    if (selectedUsersUid.contains(userUid)) {
      selectedUsersUid.remove(userUid);
    } else {
      selectedUsersUid.add(userUid);
    }
    selectedUsersUid.toSet().toList();
    updateAllPrice();
  }

  selectAllUsers() {
    for (int i = 0; i < roomController!.onMicUsers.length; i++) {
      int? uid = Utils.parse(roomController!.onMicUsers[i].uID);
      if (uid != null) {
        selectedUsersUid.add(uid);
      }
    }
    selectedUsersUid.toSet().toList();
    updateAllPrice();
  }

  unSelectAllUsers() {
    selectedUsersUid.clear();
    updateAllPrice();
  }

  increaseCounter() {
    giftsCounter.value++;
    updateAllPrice();
  }

  decreaseCounter() {
    if (giftsCounter.value > 1) {
      giftsCounter.value--;
    }
    updateAllPrice();
  }

  updateAllPrice() {
    allPrice.value = giftsCounter.value *
        selectedUsersUid.length *
        (selectedGift.value?.price ?? 0);
  }

  getRoomGiftsCategories() async {
    isLoading.value = true;
    log('loading started');
    final result = await repository.getRoomGiftsCategories();
    result.fold((l) async {
      giftsCategories.value = l;
      if (giftsCategories.isNotEmpty) {
        await getRoomGifts(idx: 0);
      }
    }, (r) {
      Utils.openSnackBar(message: r.message.toString());
    });
    isLoading.value = false;
    log('loading finished');
    refresh();
  }

  getRoomGifts({required int idx}) async {
    giftsLoading.value = true;
    refresh();
    final result =
        await repository.getRoomGifts(id: (giftsCategories[idx]?.id)!);
    result.fold((l) {
      allGifts.value = l;
    }, (r) {
      Utils.showToast(r.message.toString());
    });
    giftsLoading.value = false;
    refresh();
  }

  getNextGiftGif() async {
    animationController.videoItem = null;
    activeGift.value = '';
    refresh();
    if (disabledGifs.value) {
      animationController.reset();
      gifQueue.clear();
      gifQueue.refresh();
      refresh();
      return;
    }
    if (gifQueue.isEmpty) {
      animationController.videoItem = null;
      animationController.reset();
      return;
    }
    activeGift.value = gifQueue[0];
    log('next active gift is ${activeGift.value}');
    log(gifQueue.length);
    gifQueue.removeAt(0);
    gifQueue.refresh();
    _loadGiftAnimation();
    refresh();
  }

  @override
  void onClose() {
    try {
      animationController.dispose();
      log('animation controller disposed');
    } catch (e) {}
    super.onClose();
  }

  updateUser()async {

    final AppController appController = Get.find<AppController>();
   await appController.updateUserFromDataBase();
  }
}
