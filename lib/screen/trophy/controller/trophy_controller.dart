import 'package:alma_chat/Model/room_cup.dart';
import 'package:alma_chat/Repository/cup_repository.dart';
import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/screen/trophy/screens/trophy_details.dart';
import 'package:get/get.dart';

import '../../../Model/user_cup.dart';
import '../../../Service/Debug/print.dart';

class TrophyController extends GetxController {
  final RxInt selectedTab = 0.obs;
  final RxInt selectedFilter = 0.obs;

  RxList selectedList = [].obs;
  final RxList<UserCup?> beauty = <UserCup?>[].obs;
  final RxList<UserCup?> heroes = <UserCup?>[].obs;
  final RxList<RoomCup?> rooms = <RoomCup?>[].obs;

  late List pagesList;

  final RxBool loadingPage = true.obs;

  // AppController appCount = Get.find<AppController>();

  updateSelectedTab(val) async {
    selectedTab.value = val;
    selectedTab.refresh();
    await updateData();
  }

  updateData() async {
    if (selectedTab.value == 0) {
      await getHeroesAndBeauties(
          ifHeroes: false, filterIndex: selectedFilter.value);
    } else if (selectedTab.value == 1) {
      await getHeroesAndBeauties(
          ifHeroes: true, filterIndex: selectedFilter.value);
    } else if (selectedTab.value == 2) {
      await getTopRooms(filterIndex: selectedFilter.value);
    }
    log("TC beauty: ${beauty.length}");
    log("TC heroes: ${heroes.length}");
    log("TC rooms: ${rooms.length}");
  }

  updateFilterSelected(val) async {
    selectedFilter.value = val;
    selectedFilter.refresh();
    await updateData();
  }

  _initPages() {
    pagesList = [
      TrophyDetails(list: beauty, idx: 0),
      TrophyDetails(list: heroes, idx: 1),
      TrophyDetails(list: rooms, idx: 2),
    ];
  }

  getHeroesAndBeauties(
      {required bool ifHeroes, required int filterIndex}) async {
    if (!loadingPage.value) {
      Utils.openLoadingDialog();
    }
    final res = await CupRepository()
        .getTopUserCup(getHeroes: ifHeroes, filterIndex: filterIndex);
    if (!loadingPage.value) {
      Get.back();
    }
    res.fold((l) {
      if (ifHeroes) {
        heroes.value = l;
      } else {
        beauty.value = l;
      }
    }, (r) {
      Utils.openSnackBar(title: r.toString());
    });
  }

  getTopRooms({required int filterIndex}) async {
    if (!loadingPage.value) {
      Utils.openLoadingDialog();
    }
    final res = await CupRepository().getTopRoomsCup(filterIndex: filterIndex);
    if (!loadingPage.value) {
      Get.back();
    }
    res.fold((l) {
      rooms.value = l;
    }, (r) {
      Utils.openSnackBar(title: r.toString());
    });
  }

  @override
  Future<void> onInit() async {
    await getHeroesAndBeauties(
        ifHeroes: true, filterIndex: selectedFilter.value);

    await getHeroesAndBeauties(
        ifHeroes: false, filterIndex: selectedFilter.value);

    await getTopRooms(filterIndex: selectedFilter.value);

    loadingPage.value = false;

    _initPages();

    loadingPage.value = false;
    super.onInit();
  }
}
