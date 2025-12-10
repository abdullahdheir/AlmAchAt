import 'package:alma_chat/Repository/user_repository.dart';
import 'package:alma_chat/Service/faileur.dart';
import 'package:alma_chat/injections.dart';
import 'package:alma_chat/screen/home/controller/home_controller.dart';
import 'package:alma_chat/screen/home/screens/party/widgets/password_dialog.dart';
import 'package:alma_chat/screen/search/controller/search_controller.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../../Model/adds_banner.dart';
import '../../../../../Model/country.dart';
import '../../../../../Model/room.dart';
import '../../../../../Model/room_type.dart';
import '../../../../../Repository/room_repo.dart';
import '../../../../../Service/Debug/print.dart';
import '../../../../../Service/Router/routes.dart';
import '../../../../../Service/util.dart';
import '../../../../../app_controller.dart';
import '../../../../../widgets/enter_number_dialog.dart';
import '../../../../room/controller/room_chat_controller.dart';
import '../../../../room/screens/chat_view.dart';

class PartyController extends GetxController {
  final Rx<RoomType?> selectedRoomType = RoomType().obs;
  final roomRepository = sl<RoomRepository>();
  Rx<int> selectedRoomTypeId = 0.obs;

  RxList allRoomTypes = <RoomType?>[].obs;
  RxDouble gridHight = 0.0.obs;
  RxDouble followingListViewHight = 0.0.obs;
  RxBool isLive = true.obs;
  Rx<Country?> selectedCountryVal = Country().obs;

  final Rx<int> selectedCountryId = 0.obs;
  final passContoller = TextEditingController();
  final AppController appController = Get.find<AppController>();
  final HomeController homeController = Get.find<HomeController>();

  late RxList<Room?> liveRooms = <Room?>[
//  Room(id: 123,activeCount: 5,coins: 300,name: "الغرفة الرسمية",mics: 20,welcomeMessage: "اهلا و سهلا بكم",
//  image: "assets/images/13_1200x630_bg.jpg",bgImage: "assets/images/home_card_back.png"),
//  Room(id: 123,activeCount: 12,coins: 7000,name: "مصطفى عويضه",mics: 20,welcomeMessage: "اهلا و سهلا بكم",
//  image: "assets/images/13_1200x630_bg.jpg",bgImage: "assets/images/home_card_back.png"),
//  Room(id: 123,activeCount: 12,coins: 7000,name: "مصطفى عويضه",mics: 20,welcomeMessage: "اهلا و سهلا بكم",
//  image: "assets/images/13_1200x630_bg.jpg",bgImage: "assets/images/home_card_back.png"),
//   Room(id: 123,activeCount: 12,coins: 7000,name: "مصطفى عويضه",mics: 20,welcomeMessage: "اهلا و سهلا بكم",
//  image: "assets/images/13_1200x630_bg.jpg",bgImage: "assets/images/home_card_back.png"),
//   Room(id: 123,activeCount: 12,coins: 7000,name: "مصطفى عويضه",mics: 20,welcomeMessage: "اهلا و سهلا بكم",
//  image: "assets/images/13_1200x630_bg.jpg",bgImage: "assets/images/home_card_back.png"),
  ].obs;
  late RxList<Room?> countryRooms = <Room?>[].obs;
  late Rx<CountryStatistics> countryStatistics = CountryStatistics().obs;

  late RxList<Room?> followingRooms = <Room?>[].obs;

  final RxString _errorMessage = ''.obs;

  final RxBool _isLoadingLiveRooms = true.obs;

  bool get isLoadingLiveRoom => _isLoadingLiveRooms.value;

  set isLoadingLiveRooms(value) => _isLoadingLiveRooms.value = value;
  final RxBool _isLoadingCountryRooms = true.obs;

  final RxBool _isLoadingFollowingRooms = true.obs;

  bool get isLoadingFollowingRooms => _isLoadingFollowingRooms.value;

  String get errorMessage => _errorMessage.value;

  bool get isLoadingCountryRooms => _isLoadingCountryRooms.value;

  RxList<Country?> countries = <Country?>[].obs;

  final searchController = TextEditingController();

  late Rx<Room?> selectedRoom = Room().obs;
  late Rx<Room?> adminRoom = Room().obs;
  RxInt adminRoomIndex = (-1).obs;
  RxList<int?> myFollowedRoomsId = <int?>[].obs;

  ScrollController partyController = ScrollController();
  ScrollController followingController = ScrollController();
  RxList<AddsBanner?> allAddsBanner = <AddsBanner?>[].obs;

  @override
  Future<void> onInit() async {
    super.onInit();
    countries.value = appController.allCountries;
    if (appController.allRoomTypes.isEmpty) {
      await appController.fetchRoomTypes().then((va) {
        allRoomTypes = appController.allRoomTypes;
      });
    } else {
      allRoomTypes.value = appController.allRoomTypes;
    }
    print("xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx");
     print("xxxxxxwwwweeeeeeeeeeeeeettg");
     print(allRoomTypes);
    selectRoomType(selectedRoomTypeId.value.toString());
    fetchAddsBanner();
    getLiveRoomPagination();
    fetchFollowingRooms();
  }

  RxInt pageNumber = 1.obs;
  String roomPassword = "";
  Room? lockedRoom;
  Rx<RefreshController> refreshController = RefreshController().obs;

  fetchAddsBanner() async {
    Either<List<AddsBanner?>, Failure> res;
    res = await UserRepository().fetchAddsBanner();
    res.fold((l) {
      allAddsBanner.value = l;
    }, (r) {
      Utils.showToast(
        _errorMessage.value,
      );
    });
  }

  bannerActions({required AddsBanner? banner}) async {
    if (banner?.type == 'room') {
      log('click room banner');
      SearchPageController searchController = SearchPageController();
      await searchController.searchRoomById(banner!.data.toString());
    } else {
      log('click on url');
      final Uri url = Uri.parse(banner!.data!);
      if (await canLaunchUrl(url)) {
        await launchUrl(url);
      }
    }
  }

  joinToRoom({required Room? room}) async {
    AppController appCont = Get.find<AppController>();
    appCont.room = room;
    if (selectedRoom.value?.uID == room?.uID && appCont.activeRoom) {
      if (Get.currentRoute != AppRoute.ROOM_CHAT) {
        Get.to(
          () => const RoomChatView(),
        );
      }
    } else {
      if (room!.password == null) {
        _joinRoom(room);
      } else {
        if (appController.user!.id == room.ownerId) {
          _joinRoom(room);
        } else {
          roomPassword = room.password!;
          lockedRoom = room;
          Get.dialog(EnterNumberDialog(
            title: "room enter".tr,
            isPasswordDialog: true,
            subTitle: "roomPassHint".tr,
            textEditingController: passContoller,
            hintText: "****",
            onPressed: () {
              checkPassword();
            },
          ));
        }
      }
    }
  }

  checkPassword() {
    if (passContoller.text == roomPassword) {
      Get.back();
      _joinRoom(lockedRoom);
    } else {
      Utils.showToast("wrongPass".tr);
    }
  }

  _joinRoom(room) async {
    if (selectedRoom.value?.uID != null) {
      try {
        log('join to new room');
        RoomChatController oldRoomCont = Get.find<RoomChatController>();
        await oldRoomCont.leave();
      } catch (e) {
        log('no old room $e');
      }
    }
    selectedRoom.value = room;
    if (Get.currentRoute != AppRoute.ROOM_CHAT) {
      Get.toNamed(AppRoute.ROOM_CHAT);
    } else {
      Get.offNamed(AppRoute.ROOM_CHAT);
    }
  }

  getLiveRoomPagination() async {
    
    final res = await roomRepository.getLiveRooms(
        pageIdx: pageNumber.value,
        roomTypeId:
            selectedRoomTypeId.value != 0 ? selectedRoomTypeId.value : null);

    res.fold(
      (l) {
        if (l.isEmpty) {
          refreshController.value.loadNoData();
        } else {
          if (pageNumber.value == 1) {
            liveRooms.clear();
          }

          liveRooms.addAll(l);
          // adminRoom.value = liveRooms.firstWhere((item) => item!.uID == 111, orElse: () => -1);

          adminRoomIndex.value =
              liveRooms.indexWhere((item) => item!.uID == 111);
          adminRoom.value =
              liveRooms.firstWhere((element) => element!.uID == 111);

          liveRooms.removeWhere((element) => element!.uID == 111);

          gridHight.value = ((liveRooms.length / 2).round() * 150);
          pageNumber.value++;
          refreshController.value.loadComplete();
           refreshController.value.refreshCompleted();
        }
      },
      (r) {
        refreshController.value.loadNoData();
        if (r.type != FailureType.noData) {
          refreshController.value.loadFailed();
        }
      },
    );
    _isLoadingLiveRooms.value = false;
  }

  Future<void> fetchCountryRooms() async {
    RoomRepository roomRepository = RoomRepository();
    Either<List<Room?>, Failure> res;
    if (selectedCountryId.value == 0) {
      res = await roomRepository.getLiveRooms();
    } else {
      res =
          await roomRepository.getRoomsByCountryId(id: selectedCountryId.value);
    }
    res.fold(
      (l) {
        countryRooms.value = l;
      },
      (r) {
        Utils.showToast(
          r.message ?? '',
        );
      },
    );
    _isLoadingCountryRooms.value = false;
  }

  Future<void> fetchCountryStatistics() async {
    RoomRepository roomRepository = RoomRepository();
    Either<CountryStatistics?, Failure> res;
    res = await roomRepository.getCountryStatistics(selectedCountryId.value);
    res.fold(
      (l) {
        countryStatistics.value = l ?? CountryStatistics();
      },
      (r) {
        Utils.showToast(
          r.message ?? "",
        );
      },
    );
  }

  void getSearchedCountries() {
    countries.value = [];
    var search = searchController.text.toLowerCase();
    for (var item in appController.allCountries) {
      if (item!.nameAr!.contains(search) ||
          item.nameEn!.toLowerCase().contains(search)) {
        countries.add(item);
      }
    }
  }

  Future<void> fetchFollowingRooms() async {
    RoomRepository roomRepository = RoomRepository();
    Either<List<Room?>, Failure> res;
    if (selectedRoomTypeId.value == 0) {
      res = await roomRepository.getFollowingRooms();
    } else {
      res =
          await roomRepository.getFollowingRooms(id: selectedRoomTypeId.value);
    }
    res.fold((l) {
      followingRooms.value = l;

      followingListViewHight.value = ((followingRooms.length) * 150);
    }, (r) {
      _errorMessage.value = r.message!;
      Utils.showToast(
        _errorMessage.value,
      );
    });
    _isLoadingFollowingRooms.value = false;
  }

  selectRoomType(value) {
    for (var item in allRoomTypes) {
      if (item!.id! == int.parse(value)) {
        selectedRoomTypeId.value = item.id;
        selectedRoomType.value = item;
      }
    }
  }

  Country selectedCountry() {
    for (var item in countries) {
      if (item!.id! == selectedCountryId.value) {
        selectedCountryVal.value = item;
      }
    }
    fetchCountryStatistics();
    return selectedCountryVal.value ?? Country();
  }

  bool isFollowedRoom(int? id) {
    for (var item in followingRooms) {
      if (item?.id == id) {
        return true;
      }
    }
    return false;
  }

  getRoomTypeNameById(int typeId) {
    for (var item in appController.allRoomTypes) {
      String? res;
      if (item?.id == typeId) {
        Get.locale == const Locale('ar')
            ? res = item?.nameAr
            : res = item?.nameEn;
        return res;
      }
    }
  }

  getFlagFromOwnerCountryId(int? idx) {
    String res = '';
    for (var element in countries) {
      if (element?.id == idx) {
        res = element!.flag!;
      }
    }
    return res;
  }

  addFollowerIfNotExist(Room? room) {
    for (var item in followingRooms) {
      if (item?.id == room?.id) {
        return;
      }
    }
    followingRooms.add(room);
  }

  followRoom(int? id) async {
    Utils.openLoadingDialog();
    var res = await RoomRepository().followRoom(id);
    Get.back();
    res.fold((l) async {
      addFollowerIfNotExist(getRoomById(liveRooms, id));
      followingRooms.refresh();
      Utils.showToast(l);
    }, (r) {
      Utils.showToast(r.message.toString());
    });
  }

  unFollowRoom(int? id) async {
    Utils.openLoadingDialog();
    var res = await RoomRepository().unFollowRoom(id);
    Get.back();
    res.fold((l) async {
      deleteRoomById(followingRooms, id);
      followingRooms.refresh();
      Utils.showToast(l);
    }, (r) {
      Utils.showToast(r.message.toString());
    });
  }

  Room? getRoomById(List<Room?> list, int? id) {
    for (var item in list) {
      if (item?.id == id) {
        return item;
      }
    }
    return null;
  }

  deleteRoomById(List<Room?> list, int? id) {
    int idx = -1;
    for (var item in list) {
      if (item?.id == id) {
        idx = list.indexOf(item);
        break;
      }
    }
    if (idx != -1) {
      list.removeAt(idx);
    }
  }
}
