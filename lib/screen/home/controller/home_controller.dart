import 'package:alma_chat/Model/bag_product.dart';
import 'package:alma_chat/Model/store_product.dart';
import 'package:alma_chat/Repository/user_repository.dart';
import 'package:alma_chat/Service/Debug/print.dart';
import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/app_controller.dart';
import 'package:alma_chat/injections.dart';
import 'package:alma_chat/screen/auth/auth_controller.dart';
import 'package:alma_chat/screen/home/controller/bottom_bar_controller.dart';
import 'package:alma_chat/screen/home/screens/follow.dart';
import 'package:alma_chat/screen/home/screens/party/screen/party.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../Model/room.dart';
import '../../../Repository/room_repo.dart';
import '../../posts/controller/posts_controller.dart';
import '../screens/party/controller/party_controller.dart';
import '../widgets/daily_attendance_dialog.dart';

class HomeController extends GetxController
    with GetSingleTickerProviderStateMixin, GetTickerProviderStateMixin {
  RxInt selectedTab = 1.obs;
  final appController = Get.find<AppController>();
  final postsController = Get.find<PostsController>();
  final authController = Get.find<AuthController>();
 
 RxBool isPostsView = false.obs;
 bool isCoins = true;
 bool isDailyCheckDone = false;
 String days = "0";
 RxInt roomType = 1.obs;
  RxBool check = false.obs;
  RxBool prizeLoading = false.obs;
  String imgPath =  "assets/images/daily_coin.png";
  String prizeTitle = "0";
  String prizeCategory= "0";
  final roomRepository = sl<RoomRepository>();
  final userRepository = sl<UserRepository>();
  late TabController tabController;
  int j = 0;
  List<Color> btnColors = [const Color(0xcd7a05f8), const Color(0xcda357f5)];

  // final Rx<InternetConnectionStatus> connectionStatus =
  //     (InternetConnectionStatus.connected).obs;
  List<Widget> tabPages = [
    // const Countries(),
    const Party(),
    const Follow(),
    // const PartyByCountry()
  ];

  updateSelectedTab(val) {
    //selectedTab.value = val;
  }
  btnColorSelect(int i) {
    if (i == 0) {
      j = 0;
      btnColors[0] = const Color(0xcd7a05f8);
      btnColors[1] = const Color(0xcda357f5);
      update();
    } else {
      j = 1;
      btnColors[1] = const Color(0xcd7a05f8);
      btnColors[0] = const Color(0xcda357f5);
      update();
    }
  }

  @override
  void onInit() {
    tabController = TabController(length: 2, vsync: this);
    getMyRoom();
    getDailyCheck().then((value) {
        print("xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx");
         print("wwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwww");
         print(isDailyCheckDone);
if(!isDailyCheckDone){
   _showDailyComing();
 }

    });





    getUnreadMessagesCount();
    super.onInit();
  }

  final Rx<Room?> myRoom = Room().obs;
  RxBool isLoading = false.obs;
  RxBool hasRoom = false.obs;

  getUnreadMessagesCount() async {
    final response = await userRepository.getUnreadMessagesCount();

    response.fold((l) {
      if (l != null) {
        final bottomController = Get.find<BottomController>();
        bottomController.unreadMessagesCount.value = l;
        bottomController.update();
      }
      log(l);
    }, (r) => {});
  }

  getMyRoom() async {
 
    isLoading.value = true;
    final response = await roomRepository.getMyRoom();
    response.fold(
      (l)  {
       
      
        myRoom.value = l;
        hasRoom.value = true;
        isLoading.value = false;
      },
      (r)  {
        // myRoom.value = null,
        hasRoom.value = false;
        isLoading.value = false;
      },
    );
  }

 Future getDailyCheck()async{
 
  

    final response = await userRepository.getdailyCheck();
    response.fold(
      (l)  {

     

     days = l["daily_user_login_day"].toString();
     isDailyCheckDone = l["is_daily_check_done"];

      },
      (r)  {
      Utils.showUpperSnackBar(r.message??"server Error");
       
      },
    );

  }
  getdailyPrize() async {
   
    prizeLoading .value=true;
    final response = await userRepository.getdailyPrize();
    response.fold(
      (l)  {
       if(l is num){
        isCoins = true;
        prizeTitle = "${l.toString()} كوينز";
       }else if (l is StoreProduct){
        imgPath = l.image!;
        
        prizeTitle = l.nameAr!;
         isCoins = false;
         prizeCategory=l.categoryName!;
       }
       check.value =true;
         prizeLoading .value=false;
      },
      (r)  {
      Utils.showUpperSnackBar(r.message??"server Error");
       prizeLoading .value=false;
      },
    );

  }
  _showDailyComing(){
    Get.dialog(DailyAttendanceDialog());
  }
}
