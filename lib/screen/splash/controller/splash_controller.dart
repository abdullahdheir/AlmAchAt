import 'dart:async';
import 'package:alma_chat/Repository/auth_repository.dart';
import 'package:alma_chat/Service/Router/routes.dart';
import 'package:alma_chat/app_controller.dart';
import 'package:get/get.dart';
import '../../../Repository/bannar_repo.dart';
import '../../../Service/Config/urls.dart';
import '../../../Service/storage_controller.dart';
import '../../../Service/util.dart';
import '../../bannar/controller/bannar_controller.dart';


class SplashController extends GetxController {
  final StorageController storageController;
  final AuthRepository authRepository;
  SplashController(this.storageController, this.authRepository);
  final RxString run = ''.obs;
  final bannarRepo = BannarRepository();
  RxString imgPath = "".obs;
 
final AppController appController = Get.find<AppController>();
  @override
  void onInit() {
  getBannar().then((value) {
   if(imgPath.value==""){
 updateToken();
   }else{
    Future.delayed(const Duration(seconds: 5)).then((value) =>  updateToken());
   }
  });
    
    super.onInit();
  }

   

  Future getBannar() async {
   
    final result = await bannarRepo.getBannar();
    result.fold((l) {
  
    
        imgPath.value =l == ""?"": STORAGE_URL + l;
      
    }, (r) {
      Utils.showToast(r.message!);
    });
  }

 



  updateToken() async {
      String loginToken = storageController.accessToken;
    Timer(const Duration(milliseconds: 200), () async {

        if (loginToken != '') {
          authRepository.refreshToken();
          Get.offAllNamed(AppRoute.MAIN_HOME);
        
        } else {
          Get.offAllNamed(AppRoute.Auth);
        }
      
    });
  }
}
