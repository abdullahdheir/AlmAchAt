import 'dart:convert';


import 'package:alma_chat/Model/frequent_gifts.dart';
import 'package:alma_chat/Model/friends.dart';
import 'package:alma_chat/Repository/agency_repository.dart';
import 'package:alma_chat/Repository/user_repository.dart';
import 'package:alma_chat/Service/Debug/print.dart';
import 'package:alma_chat/Service/util.dart';

import 'package:alma_chat/screen/user_profile/styles.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import '../../../../Model/country.dart';
import '../../../../Model/full_profile.dart';
import '../../../../Model/user.dart';
import '../../../../Service/date_picker.dart';
import '../../../../Service/storage_controller.dart';
import '../../../../app_controller.dart';
import '../../../../injections.dart';
import '../screens/first_profile_page.dart';
import '../screens/friends_details.dart';

class ProfileController extends GetxController {
  // final AppController appController = Get.find<AppController>();
  final UserRepository repository = sl<UserRepository>();
  final AgencyRepository agencyRepository = sl<AgencyRepository>();
  final AppController appController = Get.find<AppController>();
  
    // final MainHostController mainHostController = Get.find<MainHostController>();
  RxInt filterFriends = 0.obs;
  RxInt friendsIndexer = 0.obs;
  RxInt hostsCount = 0.obs;
  final Rx<User> user = User().obs;

  final RxBool _agreedEdit = false.obs;

  final RxBool editedProfileImage = false.obs;
  final RxBool editedBackgroundImage = false.obs;

  final RxBool editBio = false.obs;
  final RxBool editNickName = false.obs;
  final RxBool editFirstName = false.obs;
  final RxBool editLastName = false.obs;
final RxBool editPhone = false.obs;
  final RxList<Country?> countries = <Country?>[].obs;
  final Rx<Country?> selectedCountry = Country().obs;
  Rx<int> selectedCountryId = 1.obs;
  Rx<String?> image = 'assets/images/charctars/Group_1321317292.png'.obs;
  Rx<String?> bgImage = 'assets/images/home_card_back.png'.obs;
  final nicknameFieldController = TextEditingController();
  final firstnameFieldController = TextEditingController();
  final lastnameFieldController = TextEditingController();
  final phoneController = TextEditingController();
  final bioFieldController = TextEditingController();
  final Rx<DatePicker> datePicker = DatePicker().obs;
  RxBool isLoading = true.obs;

  bool get agreedEdit => _agreedEdit.value;

  set agreedEdit(bool value) => _agreedEdit.value = value;
  final RxList<Friends?> followers = <Friends?>[].obs;
  final RxList<Friends?> follows = <Friends?>[].obs;
  final RxList<Friends?> friends = <Friends?>[].obs;
  final RxList<Friends?> visitors = <Friends?>[].obs;

  final RxList<User?> newestUserList = <User?>[].obs;

  RxList<List<Friends?>> allLists = <List<Friends?>>[].obs;

  late List<Widget> pagesFriendsList;

  Rx<RefreshController> refreshController = RefreshController().obs;
  late Rx<FullProfile?> fullUser;
 getAgencyDetails()async{

if(appController.user!.hasAgency??false){
  final response =
        await agencyRepository.getMyAgencyDetails();
    response.fold(
        (l) {
         
        hostsCount.value=l!.hostsCount??0;
        },
        (r) {
           print(r);
        });

}}
  @override
  Future<void> onInit() async {
    await _initVariables();
    await getFollowers();
    await getFollows();
    await getVisitors();
    getFriends();
    _initPages();
    isLoading.value = false;
    super.onInit();
  }

  @override
  Future<void> onReady() async {
    final AppController appController = Get.find<AppController>();
    await getUserById(userId: (appController.user?.id)!);
    frequentGifts.value = await getMostRoomGifts((appController.user?.id)!);
  }

  // autoRefresh() async {
  //   if (bottomBarController.selectedIndex.value == 4) {
  //     refreshProfile();
  //   }
  // }

  Future<void> refreshProfile() async {
    final AppController appController = Get.find<AppController>();
    await _initVariables();
    await getUserById(userId: (appController.user?.id)!);
    await getFollowers();
    await getFollows();
    await getVisitors();
    frequentGifts.value = await getMostRoomGifts((appController.user?.id)!);
    // log('most Gifts received');
    // log(frequentGifts.first?.nameAr);
    getFriends();
    _initPages();
    refreshController.value.refreshCompleted();
  }

  getUserById({required int userId}) async {
    final AppController appController = Get.find<AppController>();

    var res = await UserRepository().getUserByID(userId);
    res.fold((l) {
      user.value = (l.user)!;
      fullUser = l.obs;
      // log('User:${user.value.vip}');
      // log('new User:${fullUser.value?.user?.uID},${fullUser.value?.user?.firstName}');
      appController.updateUser(newUser: user.value);
    }, (r) {
      Utils.openSnackBar(title: '${r.type}', message: '${r.message}');
    });
  }

  _initVariables() async {
    final AppController appController = Get.find<AppController>();
    countries.value = appController.allCountries;
    user.value = User.fromJson(jsonDecode(StorageController().user));
  }

  getListUsersFromModels(List<Friends?> list) {
    List<User?> res = [];
    for (var item in list) {
      res.add(item?.user);
    }
    return res;
  }

  _initPages() {
    allLists.value = [follows, followers, visitors, friends];

    pagesFriendsList = [
      const FirstProfilePage(),
      FriendsDetails(
        name: 'followings'.tr,
        listUser: getListUsersFromModels(follows),
        gradient: filterFollowsButtonProfile,
        ifVisitors: false,
      ),
      FriendsDetails(
        name: 'Followers'.tr,
        listUser: getListUsersFromModels(followers),
        gradient: filterFollowersButtonProfile,
        ifVisitors: false,
      ),
      FriendsDetails(
        name: 'visitors'.tr,
        listUser: getListUsersFromModels(visitors),
        gradient: filterVisitorButtonProfile,
        ifVisitors: true,
      ),
      FriendsDetails(
        name: 'friends'.tr,
        listUser: getListUsersFromModels(friends),
        gradient: filterFriendButtonProfile,
        ifVisitors: false,
      ),
    ];
  }

  selectCountry(value) {
    user.value.countryId = int.parse(value);
    refresh();
  }

  getFollowers() async {
    var res = await UserRepository().getFollowersAndFollows(reqType: FriendType.follower);
    res.fold((l) {
      if (l.isNotEmpty) {
        followers.value = l;
      
      
      }
    }, (r) {
      Utils.showToast(
        '${r.message}',
      );
    });
  }

  getFollows() async {
    var res = await UserRepository().getFollowersAndFollows(reqType: FriendType.follow);
    res.fold((l) {
      if (l.isNotEmpty) {
        follows.value = l;
      }
    }, (r) {
      Utils.showToast(
        '${r.message}',
      );
    });
  }

  getVisitors() async {
    var res = await UserRepository().getFollowersAndFollows(reqType: FriendType.visitor);
    res.fold((l) {
      if (l.isNotEmpty) {
        visitors.value = l;
      }
    }, (r) {
      Utils.showToast(
        '${r.message}',
      );
    });
  }

  // getVisitors() async {
  //   var res = await UserRepository().getVisitors();
  //   res.fold((l) {
  //     if (l.isNotEmpty) {
  //       visitors.value = l;
  //       log('user visitor:${visitors.first?.user?.firstName}');
  //     }
  //   }, (r) {
  //     Utils.openSnackBar(
  //       title: '${r.type}',
  //       message: '${r.message}',
  //     );
  //   });
  // }

  getFriends() {
    friends.clear();
    for (var follower in followers) {
      for (var follow in follows) {
        if (follower?.user?.id == follow?.user?.id) {
          friends.add(follower!);
        }
      }
    }
  }

  _sortListByDate(List<Friends?> list) {
    list.sort((a, b) {
      var aDate = a!.updatedAt;
      var bDate = b!.updatedAt;
      return -(aDate?.compareTo(bDate!))!;
    });
  }

  getNewestUsers(List<Friends?> list, {required int size}) {
    _sortListByDate(list);
    List<Friends?> temp;
    if (size < list.length) {
      temp = list.sublist(0, size);
    } else {
      temp = list;
    }
    newestUserList.value = getListUsersFromModels(temp);
  }

  bool chkIfFollowedUser(int? id) {
    for (var item in follows) {
      if (item?.user?.id == id) {
        return true;
      }
    }
    return false;
  }

  _removeFromListById({required List<Friends?> list, required int userId}) {
    int index = -1;
    for (var item in list) {
      if (item?.user?.id == userId) {
        index = list.indexOf(item);
        break;
      }
    }
    log('removed user from follows:${list[index]?.user?.uID}');
    list.removeAt(index);
  }

  followUser(int id) async {
    Utils.openLoadingDialog();
    var res = await UserRepository().followUser(id);
    Get.back();
    res.fold((l) async {
      Utils.openSnackBar(title: l);
      await getFollows();
      getFriends();
      _initPages();
      refresh();
    }, (r) {
      Utils.openSnackBar(title: r.type.toString(), message: r.message.toString());
    });
  }

  unFollowUser(int id) async {
    Utils.openLoadingDialog();
    var res = await UserRepository().unFollowUser(id);
    Get.back();
    res.fold((l) async {
      Utils.openSnackBar(title: l);
      _removeFromListById(list: follows, userId: id);
      getFriends();
      _initPages();
      refresh();
    }, (r) {
      Utils.openSnackBar(title: r.type.toString(), message: r.message.toString());
    });
  }

  RxList<FrequentGifts?> frequentGifts = <FrequentGifts?>[].obs;

  Future<List<FrequentGifts?>> getMostRoomGifts(int id) async {
    var res = await UserRepository().getUserGifts(id);
    List<FrequentGifts?> tempFrequentGifts = [];
    res.fold((l) {
      tempFrequentGifts = l;
    }, (r) {
      Utils.openSnackBar(title: r.type.toString(), message: r.message.toString());
    });
    return tempFrequentGifts;
  }

  userUpdate() async {
    validate();
    if (!agreedEdit) {
      return;
    }
    if (editedProfileImage.value == true) {
      user.value.profileImage = image.value;
    }
    if (editedBackgroundImage.value == true) {
      user.value.coverImage = bgImage.value;
    }
    // if(datePicker.value.ifChanged)
    Utils.openLoadingDialog();
    var res = await repository.updateUser(user.value, editedProfileImage.value, editedBackgroundImage.value);
    Get.back();

    res.fold((l) {
      user.value = l!;
      StorageController().user = user.value.userToString;
      String successMessage = 'تم تعديل الملف الشخصي'.tr;
      Utils.showToast(successMessage);
    }, (r) {
      log(r.message.toString());
      Utils.showToast(r.message.toString());
    });

    user.value = User.fromJson(jsonDecode(StorageController().user));

    editBio.value = false;
    editNickName.value = false;
    agreedEdit = false;
    editedProfileImage.value = false;
    editedProfileImage.value = false;
    // _initVariables();
    update();
    refresh();
  }

  validate() {
    if (datePicker.value.ifChanged) {
      if (!datePicker.value.yearChanged || !datePicker.value.monthChanged || !datePicker.value.dayChanged) {
        Utils.openSnackBar(
          title: 'أكمل إدخال التاريخ'.tr,
        );
        agreedEdit = false;
      } else {
        user.value.birth = '${datePicker.value.day}'
            '-${datePicker.value.year}'
            '-${datePicker.value.month}';
      }
    }
    if (bioFieldController.text != '') {
      user.value.bio = bioFieldController.text;
    }
    if (nicknameFieldController.text != '') {
      user.value.nickname = nicknameFieldController.text;
    }
    if (lastnameFieldController.text != '') {
      user.value.lastName = lastnameFieldController.text;
    }
     if (phoneController.text != '') {
     
      user.value.phone = int.parse(phoneController.text);
    }
    if (firstnameFieldController.text != '') {
      user.value.firstName = firstnameFieldController.text;
    }
  }
}
